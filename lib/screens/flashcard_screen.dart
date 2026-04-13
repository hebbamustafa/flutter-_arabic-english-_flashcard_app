import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../widgets/flashcard_widget.dart';

class FlashcardScreen extends StatefulWidget {
  final List<Flashcard> cards;

  const FlashcardScreen({super.key, required this.cards});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  int index = 0;

  void nextCard() {
    setState(() {
      index++;
    });
  }

  void shuffleCards() {
    setState(() {
      widget.cards.shuffle();
      index = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isFinished = index >= widget.cards.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: isFinished
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'You reached the end!',
                      style: TextStyle(fontSize: 24),
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: shuffleCards,
                      child: const Text('Shuffle'),
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          index = 0;
                        });
                      },
                      child: const Text('Repeat'),
                    ),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FlashcardWidget(
                      card: widget.cards[index],
                    ),

                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: nextCard,
                      child: const Text('Next'),
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: shuffleCards,
                      child: const Text('Shuffle'),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}