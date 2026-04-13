import 'dart:async';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/csv_service.dart';
import 'flashcard_screen.dart';
import 'test_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Flashcard> cards = [];
  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();

    // 🔷 Live time update every minute
    Timer.periodic(const Duration(minutes: 1), (_) {
      setState(() {
        now = DateTime.now();
      });
    });
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result != null) {
      final file = File(result.files.single.path!);
      final loadedCards = await CsvService.loadCsv(file);

      setState(() {
        cards = loadedCards;
      });
    }
  }

  String getFormattedDate() {
    return "${_weekday(now.weekday)}, ${_month(now.month)} ${now.day}";
  }

  String getFormattedTime(BuildContext context) {
    return TimeOfDay.fromDateTime(now).format(context);
  }

  String _weekday(int day) {
    const days = [
      "Monday", "Tuesday", "Wednesday", "Thursday",
      "Friday", "Saturday", "Sunday"
    ];
    return days[day - 1];
  }

  String _month(int month) {
    const months = [
      "Jan", "Feb", "March", "April", "May", "June",
      "July", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // 🔷 HEADER
              const Text(
                "Welcome",
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 4),
              const Text(
                "Sanabil",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // 🔷 DATE + TIME
              Center(
                child: Column(
                  children: [
                    Text(
                      getFormattedDate(),
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      getFormattedTime(context),
                      style: const TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // 🔷 CARDS
              _buildCard(
                icon: Icons.upload_file,
                title: "Import CSV",
                subtitle: "Load your flashcards file",
                enabled: true,
                onTap: pickFile,
              ),

              const SizedBox(height: 16),

              _buildCard(
                icon: Icons.menu_book,
                title: "View Flashcards",
                subtitle: "Browse your cards",
                enabled: cards.isNotEmpty,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FlashcardScreen(cards: cards),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              _buildCard(
                icon: Icons.quiz,
                title: "Start Test",
                subtitle: "Test your knowledge",
                enabled: cards.isNotEmpty,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TestScreen(cards: cards),
                    ),
                  );
                },
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  // 🔷 CARD WIDGET WITH ANIMATION
  Widget _buildCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled ? 1 : 0.4,
      child: Material(
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(width: 1),
            ),
            child: Row(
              children: [
                Icon(icon, size: 26),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),

                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}