import 'package:flutter/material.dart';

import 'presentation/juego_screen.dart';

void main() => runApp(const Nieves2048App());

class Nieves2048App extends StatelessWidget {
  final Widget home;
  const Nieves2048App({super.key, this.home = const JuegoScreen()});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nieves 2048',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.pink, useMaterial3: true),
      home: home,
    );
  }
}
