import 'package:flutter/material.dart';
import 'package:pressto/pressto.dart';

void main() {
  runApp(const PresstoDemoApp());
}

class PresstoDemoApp extends StatelessWidget {
  const PresstoDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return PresstoConfig(
      data: const PresstoConfigData(forceHaptics: true),
      child: MaterialApp(
        title: "Pressto Demo",
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        home: const PresstoDemoHome(),
      ),
    );
  }
}

class PresstoDemoHome extends StatelessWidget {
  const PresstoDemoHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pressto Flutter Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("PressableScale"),
            const SizedBox(height: 16),
            PressableScale(
              onPress: () => debugPrint("Scale Pressed"),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Scale",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text("PressableOpacity"),
            const SizedBox(height: 16),
            PressableOpacity(
              onPress: () => debugPrint("Opacity Pressed"),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Opacity",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
