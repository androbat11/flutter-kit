import 'package:flutter/material.dart';

import 'game.dart';

void main() {
  // runApp tasks a widget as argument.
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Align(
            alignment: Alignment.centerLeft,
            child: Text('Birdle'),
          ),
        ),
        body: Center(child: GamePage()),
      ),
    );
  }
}

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    // TODO: Replace the container with widgets
    return Container(
      width: 60,
      height: 60,
      // BoxDecoration allows to add any number
      // of decoration to a widget.
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        color: switch (hitType) {
          HitType.hit => Colors.green,
          HitType.partial => Colors.yellow,
          HitType.miss => Colors.grey,
          _ => Colors.white,
        },
        // TODO: Add children
        // TODO: add background color
      ),
      child: Center(
        child: Text(
          letter.toLowerCase(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

class GamePage extends StatelessWidget {
  GamePage({super.key});

  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    // TODO: Replace with screen contents
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          // Add children text
          // [..._game.guesses.map((guess) => Row(/* ... */))],
          for (final guess in _game.guesses)
            Row(
              spacing: 5.0,
              children: [
                  for (final letter in guess) Tile(letter.char, letter.type),
              ],
            )
        ],
      )
    );
  }
}


