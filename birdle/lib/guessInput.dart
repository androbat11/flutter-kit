import 'package:flutter/material.dart';

// https://docs.flutter.dev/learn/pathway/tutorial/user-input
class GuessInput extends StatelessWidget {
  GuessInput({super.key, required this.onSubmitGuess});

  final void Function(String) onSubmitGuess;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
