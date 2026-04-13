import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class TestScreen extends StatefulWidget {
  final List<Flashcard> cards;

  const TestScreen({super.key, required this.cards});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  bool isFinished = false;
  List<Flashcard> remaining = [];
  List<Flashcard> wrong = [];

  int index = 0;
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  String feedback = '';

  @override
  void initState() {
    super.initState();
    remaining = List.from(widget.cards)..shuffle();

    // auto focus
    Future.delayed(Duration.zero, () {
      focusNode.requestFocus();
    });
  }

  void checkAnswer() {
    final current = remaining[index];
    final user = controller.text.trim().toLowerCase();

    if (user == current.english.toLowerCase()) {
      feedback = 'Correct';
    } else {
      feedback = 'Wrong: ${current.english}';
      wrong.add(current);
    }

    controller.clear();

    if (index < remaining.length - 1) {
      setState(() {
        index++;
      });
    } else {
      if (wrong.isNotEmpty) {
        setState(() {
          remaining = List.from(wrong)..shuffle();
          wrong.clear();
          index = 0;
        });
      } else {
  setState(() {
    feedback = 'Test Complete!';
    isFinished = true;
  });
}
    }

    // keep focus active
    focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    if (remaining.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Test Mode')),
        body: const Center(child: Text('No cards available')),
      );
    }

    final card = remaining[index];

    return Scaffold(
      appBar: AppBar(title: const Text('Test Mode')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: isFinished
    ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Test Completed!',
              style: TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  remaining = List.from(widget.cards)..shuffle();
                  wrong.clear();
                  index = 0;
                  isFinished = false;
                  feedback = '';
                });
              },
              child: const Text('Retest'),
            ),
          ],
        ),
      )
    : Column(
        children: [
          Text(
            card.arabic,
            style: const TextStyle(fontSize: 32),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: controller,
            focusNode: focusNode,
            onSubmitted: (_) => checkAnswer(),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: checkAnswer,
            child: const Text('Submit'),
          ),

          const SizedBox(height: 10),
          Text(feedback),
        ],
      ),
      ),
    );
  }
}