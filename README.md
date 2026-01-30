# Pressto

A Flutter package for creating high-performance, animated pressable components with spring physics.

## Features

- **Spring Physics**: Smooth, natural-feeling animations powered by spring simulations.
- **PressableScale**: Scales down your widget when pressed.
- **PressableOpacity**: Fades your widget when pressed.
- **Global Configuration**: Configure physics, haptics, and default values globally using `PresstoConfig`.
- **Haptic Feedback**: Optional built-in haptic feedback support.

## Installation

Add dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  pressto: ^1.0.0
```

## Usage

### Basic Usage

Import the package:

```dart
import 'package:pressto/pressto.dart';
```

#### PressableScale

Wrap any widget with `PressableScale` to add a scaling effect on press:

```dart
PressableScale(
  onPress: () => print('Pressed!'),
  child: Container(
    padding: EdgeInsets.all(16),
    color: Colors.blue,
    child: Text('Tap Me'),
  ),
)
```

#### PressableOpacity

Use `PressableOpacity` for a fade effect:

```dart
PressableOpacity(
  onPress: () => print('Pressed!'),
  child: Text('Fade Me'),
)
```

### Global Configuration

You can set global defaults for your app by wrapping it in `PresstoConfig`. This allows you to define the spring physics, haptics, and default animation values once.

```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PresstoConfig(
      data: PresstoConfigData(
        forceHaptics: true, // Enable haptics globally
        targetScale: 0.9,   // Set default scale target
        springDescription: SpringDescription(
          mass: 1.0,
          stiffness: 200.0,
          damping: 15.0,
        ),
      ),
      child: MaterialApp(
        home: MyHomePage(),
      ),
    );
  }
}
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
