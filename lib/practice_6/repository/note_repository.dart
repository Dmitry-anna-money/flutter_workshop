import 'dart:math';

import 'package:flutter_workshop/practice_6/model/note.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NoteRepository {
  final List<Note> notes = [];

  Future<List<Note>> getAll() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Simulate error
    if (Random().nextBool()) throw Exception('Random error');
    return notes;
  }

  Future<Note> getById(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Simulate error
    if (Random().nextBool()) throw Exception('Random error');
    return notes.firstWhere((note) => note.id == id);
  }

  Future create(String text) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Simulate error
    if (Random().nextBool()) throw Exception('Random error');
    final id = DateTime.now().toIso8601String();
    final note = Note(id, text);
    notes.add(note);
  }

  Future update(String id, String text) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Simulate error
    if (Random().nextBool()) throw Exception('Random error');
    final index = notes.indexWhere((note) => note.id == id);
    notes[index] = Note(id, text);
  }
}
