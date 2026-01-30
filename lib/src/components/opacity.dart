import 'package:flutter/widgets.dart';
import '../core/base.dart';
import '../config.dart';

/// A wrapper that applies an opacity/fade effect when pressed.
///
/// This widget reduces the opacity of its [child] when pressed, using the spring
/// configuration from [PresstoConfig] or optional overrides.
///
/// Example:
/// ```dart
/// PressableOpacity(
///   onPress: () => print('Hello'),
///   child: Text('Tap Me'),
/// )
/// ```
class PressableOpacity extends StatelessWidget {
  /// The widget below this widget in the tree.
  final Widget child;

  /// Callback when the user taps the button.
  final VoidCallback? onPress;

  /// Callback when the user long-presses the button.
  final VoidCallback? onLongPress;

  /// The target opacity when fully pressed (0.0 to 1.0).
  ///
  /// If null, uses [PresstoConfigData.activeOpacity].
  final double? activeOpacity;

  /// Optional configuration override.
  final PresstoConfigData? config;

  /// How the gesture detector should behave during hit testing.
  final HitTestBehavior behavior;

  const PressableOpacity({
    super.key,
    required this.child,
    this.onPress,
    this.onLongPress,
    this.activeOpacity,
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
        final opacityTarget = activeOpacity ?? currentConfig.activeOpacity;

        // interpolate from 1.0 down to opacityTarget
        final opacity = 1.0 - (animation.value * (1.0 - opacityTarget));

        return Opacity(opacity: opacity, child: child);
      },
    );
  }
}
