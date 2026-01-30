import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pressto/pressto.dart';

void main() {
  group('PressableScale', () {
    testWidgets('renders child and triggers onPress',
        (WidgetTester tester) async {
      bool pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: PressableScale(
            onPress: () => pressed = true,
            child: const Text('Tap Me'),
          ),
        ),
      );

      expect(find.text('Tap Me'), findsOneWidget);

      await tester.tap(find.text('Tap Me'));
      expect(pressed, true);
    });

    testWidgets('scales down when pressed', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: PressableScale(
            onPress: () {},
            targetScale: 0.8,
            child: const Text('Scale Me'),
          ),
        ),
      );

      // Initial state: Scale is 1.0
      Transform transform = tester.widget(find.byType(Transform));
      expect(transform.transform.storage[0], 1.0);

      // Press down
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Scale Me')));
      await tester.pump(); // Start animation
      await tester.pump(const Duration(milliseconds: 50)); // Advance partially

      // Check if it's scaling down (should be less than 1.0)
      transform = tester.widget(find.byType(Transform));
      expect(transform.transform.storage[0], lessThan(1.0));

      // Advance to full duration (approx)
      await tester.pump(const Duration(milliseconds: 200));
      transform = tester.widget(find.byType(Transform));
      // Should be close to target scale 0.8
      expect(transform.transform.storage[0], closeTo(0.8, 0.05));

      // Release
      await gesture.up();
      await tester.pump(); // Start reverse animation
      await tester.pump(const Duration(milliseconds: 200)); // Finish animation

      // Should be back to 1.0
      transform = tester.widget(find.byType(Transform));
      expect(transform.transform.storage[0], 1.0);
    });
  });

  group('PressableOpacity', () {
    testWidgets('fades out when pressed', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: PressableOpacity(
            onPress: () {},
            activeOpacity: 0.5,
            child: const Text('Fade Me'),
          ),
        ),
      );

      // Initial state: Opacity is 1.0 (Opacity widget might optimize 1.0 out or wrap it)
      // PresstoBase implementation wraps in Opacity always.
      Opacity opacityWidget = tester.widget(find.byType(Opacity));
      expect(opacityWidget.opacity, 1.0);

      // Press down
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Fade Me')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Should be at target opacity
      opacityWidget = tester.widget(find.byType(Opacity));
      expect(opacityWidget.opacity, closeTo(0.5, 0.05));

      // Release
      await gesture.up();
      await tester.pumpAndSettle();

      // Back to 1.0
      opacityWidget = tester.widget(find.byType(Opacity));
      expect(opacityWidget.opacity, closeTo(1.0, 0.001));
    });
  });

  group('PresstoConfig', () {
    testWidgets('provides configuration to descendants',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: PresstoConfig(
            data: const PresstoConfigData(
              targetScale: 0.5,
              activeOpacity: 0.2,
            ),
            child: Builder(
              builder: (context) {
                final config = PresstoConfig.of(context);
                return Text(
                  'Scale: ${config.targetScale}, Opacity: ${config.activeOpacity}',
                  textDirection: TextDirection.ltr,
                );
              },
            ),
          ),
        ),
      );

      expect(find.text('Scale: 0.5, Opacity: 0.2'), findsOneWidget);
    });

    testWidgets('PressableScale respects config', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: PresstoConfig(
            data: const PresstoConfigData(targetScale: 0.5),
            child: PressableScale(
              onPress: () {},
              child: const Text('Config Scale'),
            ),
          ),
        ),
      );

      // Press down
      final gesture = await tester
          .startGesture(tester.getCenter(find.text('Config Scale')));
      await tester.pump();
      await tester
          .pump(const Duration(milliseconds: 300)); // Wait for full spring

      Transform transform = tester.widget(find.byType(Transform));
      // Should target 0.5 from config
      expect(transform.transform.storage[0], closeTo(0.5, 0.05));

      await gesture.up();
    });
  });
}
