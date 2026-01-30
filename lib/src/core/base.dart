import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter/physics.dart';
import '../config.dart';

/// Signature for a builder that creates a widget based on the press animation state.
///
/// [animation] provides the current progress from 0.0 (idle) to 1.0 (pressed).
typedef AnimatedWidgetBuilder = Widget Function(
    BuildContext context, Animation<double> animation, Widget? child);

/// A base widget for creating custom animated pressables.
///
/// This widget handles the gesture detection (press down, up, cancel) and drives
/// an animation controller using spring physics defined in [PresstoConfig].
///
/// It does not apply any visual effects itself but provides the [animation]
/// value to its [builder].
class PresstoBase extends StatefulWidget {
  /// The child widget to be passed to the [builder].
  final Widget? child;

  /// A builder that constructs the widget tree using the animation value.
  final AnimatedWidgetBuilder builder;

  /// Callback when a tap is confirmed.
  final VoidCallback? onPress;

  /// Callback when a long press is confirmed.
  final VoidCallback? onLongPress;

  /// How the gesture detector should behave during hit testing.
  ///
  /// Defaults to [HitTestBehavior.opaque].
  final HitTestBehavior behavior;

  /// Optional configuration override.
  ///
  /// If null, it falls back to the nearest [PresstoConfig] or default values.
  final PresstoConfigData? config;

  const PresstoBase({
    super.key,
    required this.builder,
    this.child,
    this.onPress,
    this.onLongPress,
    this.behavior = HitTestBehavior.opaque,
    this.config,
  });

  @override
  State<PresstoBase> createState() => _PresstoBaseState();
}

class _PresstoBaseState extends State<PresstoBase>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isDown = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      upperBound: 1.0,
      lowerBound: 0.0,
      value: 0.0,
    );
    _animation = _controller;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPress == null && widget.onLongPress == null) return;

    setState(() {
      _isDown = true;
    });

    final config = widget.config ?? PresstoConfig.of(context);
    if (config.forceHaptics) {
      HapticFeedback.lightImpact();
    }

    _animateTo(1.0, config);
  }

  void _handleTapUp(TapUpDetails details) {
    if (!_isDown) return;

    setState(() {
      _isDown = false;
    });

    final config = widget.config ?? PresstoConfig.of(context);
    _animateTo(0.0, config);
  }

  void _handleTapCancel() {
    if (!_isDown) return;

    setState(() {
      _isDown = false;
    });

    final config = widget.config ?? PresstoConfig.of(context);
    _animateTo(0.0, config);
  }

  void _animateTo(double target, PresstoConfigData config) {
    // Spring physics simulation
    final simulation = SpringSimulation(
      config.springDescription,
      _controller.value,
      target,
      0.0, // velocity
    );

    _controller.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: widget.behavior,
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.onPress,
      onLongPress: widget.onLongPress,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) =>
            widget.builder(context, _animation, widget.child),
      ),
    );
  }
}
