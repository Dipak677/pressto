import 'package:flutter/widgets.dart';
import '../core/base.dart';
import '../config.dart';

/// A wrapper that applies a scaling effect when pressed.
///
/// This widget shrinks its [child] when pressed, using the spring configuration
/// from [PresstoConfig] or optional overrides.
///
/// Example:
/// ```dart
/// PressableScale(
///   onPress: () => print('Hello'),
///   child: Container(color: Colors.blue, width: 100, height: 50),
/// )
/// ```
class PressableScale extends StatelessWidget {
  /// The widget below this widget in the tree.
  final Widget child;

  /// Callback when the user taps the button.
  final VoidCallback? onPress;

  /// Callback when the user long-presses the button.
  final VoidCallback? onLongPress;

  /// The target scale factor when fully pressed.
  ///
  /// If null, uses [PresstoConfigData.targetScale].
  final double? targetScale;

  /// Optional configuration override.
  final PresstoConfigData? config;

  /// How the gesture detector should behave during hit testing.
  final HitTestBehavior behavior;

  const PressableScale({
    super.key,
    required this.child,
    this.onPress,
    this.onLongPress,
    this.targetScale,
    this.config,
    this.behavior = HitTestBehavior.opaque,
  });

  @override
  Widget build(BuildContext context) {
    return PresstoBase(
      onPress: onPress,
      onLongPress: onLongPress,
      behavior: behavior,
      config: config,
      child: child,
      builder: (context, animation, child) {
        final currentConfig = config ?? PresstoConfig.of(context);
        final scaleTarget = targetScale ?? currentConfig.targetScale;

        // interpolate from 1.0 down to scaleTarget
        final scale = 1.0 - (animation.value * (1.0 - scaleTarget));

        return Transform.scale(
            scale: scale, alignment: Alignment.center, child: child);
      },
    );
  }
}
