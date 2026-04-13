import 'dart:math';
import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardWidget extends StatefulWidget {
  final Flashcard card;

  const FlashcardWidget({super.key, required this.card});

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
  }

  void flip() {
    if (isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    isFront = !isFront;
  }

  @override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: flip,
    child: AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final angle = _controller.value * pi;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.rotationY(angle),
          child: Container(
            height: 250,
            width: double.infinity,

            // ✅ THIS is the ACTUAL card
            decoration: BoxDecoration(
              color: const Color(0xFF9FCB98), // card color
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.black,
                width: 2,
              ),
            ),

            child: Center(
              child: angle <= pi / 2
                  ? Text(
                      widget.card.arabic,
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    )
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(pi),
                      child: Text(
                        widget.card.english,
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
            ),
          ),
        );
      },
    ),
  );
}

  Widget _backgroundCard({required double scale}) {
    return Transform.scale(
      scale: scale,
      child: Container(
        height: 380,
        width: double.infinity,
        decoration: BoxDecoration(
  color: const Color(0xFF9FCB98),
  borderRadius: BorderRadius.circular(20),
  border: Border.all(
    color: Colors.black,
    width: 2,
  ),
),
      ),
    );
  }
}