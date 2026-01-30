import 'package:flutter/widgets.dart';

/// Configuration data for the [Pressto] package.
///
/// This class holds the global configuration for pressable interactions,
/// including spring animation physics and haptic feedback preferences.
class PresstoConfigData {
  /// The spring physics configuration for the press animation.
  ///
  /// Defaults to a spring with mass 1.0, stiffness 250.0, and damping 20.0,
  /// which provides a snappy but smooth "bouncy" feel.
  final SpringDescription springDescription;

  /// Whether to trigger haptic feedback when a press occurs.
  ///
  /// If true, [HapticFeedback.lightImpact] will be called on tap down.
  /// Defaults to false.
  final bool forceHaptics;

  /// The target opacity for [PressableOpacity] when pressed.
  ///
  /// Defaults to 0.5.
  final double activeOpacity;

  /// The target scale for [PressableScale] when pressed.
  ///
  /// Defaults to 0.96.
  final double targetScale;

  /// The duration of the animation if not using spring physics (fallback).
  ///
  /// Defaults to 150ms.
  final Duration animationDuration;

  /// Creates a [PresstoConfigData].
  const PresstoConfigData({
    this.springDescription =
        const SpringDescription(mass: 1.0, stiffness: 250.0, damping: 20.0),
    this.forceHaptics = false,
    this.activeOpacity = 0.5,
    this.targetScale = 0.96,
    this.animationDuration = const Duration(milliseconds: 150),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PresstoConfigData &&
        other.springDescription == springDescription &&
        other.forceHaptics == forceHaptics &&
        other.activeOpacity == activeOpacity &&
        other.targetScale == targetScale &&
        other.animationDuration == animationDuration;
  }

  @override
  int get hashCode => Object.hash(springDescription, forceHaptics,
      activeOpacity, targetScale, animationDuration);
}

/// A widget that provides [PresstoConfigData] to its descendants.
///
/// Use this to set global defaults for all [PressableScale] and [PressableOpacity]
/// widgets in the subtree.
///
/// Example:
/// ```dart
/// PresstoConfig(
///   data: const PresstoConfigData(forceHaptics: true),
///   child: MyApp(),
/// )
/// ```
class PresstoConfig extends InheritedWidget {
  /// The configuration data to provide.
  final PresstoConfigData data;

  const PresstoConfig({super.key, required this.data, required super.child});

  /// Retrieves the nearest [PresstoConfigData] from the context.
  ///
  /// Returns a default [PresstoConfigData] if no [PresstoConfig] is found.
  static PresstoConfigData of(BuildContext context) {
    final PresstoConfig? result =
        context.dependOnInheritedWidgetOfExactType<PresstoConfig>();
    return result?.data ?? const PresstoConfigData();
  }

  @override
  bool updateShouldNotify(PresstoConfig oldWidget) {
    return data != oldWidget.data;
  }
}
