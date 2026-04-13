import 'dart:io';
import 'package:csv/csv.dart';
import '../models/flashcard.dart';

class CsvService {
  static Future<List<Flashcard>> loadCsv(File file) async {
    final input = await file.readAsString();
    final rows = const CsvToListConverter().convert(input);

    return rows.map((row) {
      return Flashcard(
        arabic: row[0].toString(),
        english: row[1].toString(),
      );
    }).toList();
  }
}