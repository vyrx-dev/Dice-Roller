import 'package:flutter/material.dart';

import 'package:basics/gradient_container.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: GradientContainer(
          Color.fromARGB(60, 0, 127, 255), // Blue
          Color.fromARGB(255, 0, 136, 0), // Green
        ),
      ),
    );
  }
}
