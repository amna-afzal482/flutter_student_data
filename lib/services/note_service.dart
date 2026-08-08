import 'package:hive/hive.dart';
import 'package:flutter_student_data/models/note_model.dart';

class NoteService {
  final Box<NoteModel> box = Hive.box<NoteModel>("notesBox");

  Future<void> addNote(NoteModel note) async {
    await box.add(note);
  }

  Future<void> updateNote(dynamic key, NoteModel note) async {
    await box.put(key, note);
  }

  Future<void> deleteNote(dynamic key) async {
    await box.delete(key);
  }

  List<NoteModel> getNotes() {
    return box.values.toList();
  }
}
