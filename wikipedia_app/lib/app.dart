import 'package:flutter/material.dart';
import 'screens/home/home.dart';

// A route is basically a screen.
class App extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Home(),
    );
  }
}

