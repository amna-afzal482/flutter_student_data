import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:flutter_student_data/models/note_model.dart';
import 'package:flutter_student_data/notes_widgets/custom_empty_note.dart';
import 'package:flutter_student_data/notes_widgets/custom_note_card.dart';
import 'package:flutter_student_data/notes_widgets/notes_header.dart';
import 'package:flutter_student_data/notes_widgets/notes_search_field.dart';
import 'package:flutter_student_data/screens/add_edit_note_screen.dart';
import 'package:flutter_student_data/services/note_service.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final TextEditingController searchController = TextEditingController();

  final NoteService noteService = NoteService();

  String searchQuery = "";

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void searchNotes(String value) {
    setState(() {
      searchQuery = value.toLowerCase().trim();
    });
  }

  Future<void> openAddNote() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditNoteScreen()),
    );
  }

  Future<void> openEditNote(NoteModel note, dynamic key) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditNoteScreen(note: note, noteKey: key),
      ),
    );
  }

  Future<void> deleteNote(dynamic key) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Note"),

          content: const Text("Are you sure you want to delete this note?"),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await noteService.deleteNote(key);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Note deleted successfully")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<NoteModel>("notesBox");

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NotesHeader(),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: NotesSearchField(
                            controller: searchController,
                            onChanged: searchNotes,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Container(
                          height: 55,
                          width: 55,
                          decoration: BoxDecoration(
                            color: Colors.deepPurple,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: IconButton(
                            onPressed: openAddNote,
                            icon: const Icon(Icons.add, color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Expanded(
                      child: ValueListenableBuilder<Box<NoteModel>>(
                        valueListenable: box.listenable(),

                        builder: (context, box, _) {
                          final allNotes = box.values.toList();

                          final allKeys = box.keys.toList();

                          final filteredIndexes = <int>[];

                          for (int i = 0; i < allNotes.length; i++) {
                            final note = allNotes[i];

                            final matches =
                                note.title.toLowerCase().contains(
                                  searchQuery,
                                ) ||
                                note.description.toLowerCase().contains(
                                  searchQuery,
                                ) ||
                                note.subject.toLowerCase().contains(
                                  searchQuery,
                                );

                            if (matches) {
                              filteredIndexes.add(i);
                            }
                          }

                          if (filteredIndexes.isEmpty) {
                            return const CustomEmptyNote();
                          }

                          return ListView.builder(
                            itemCount: filteredIndexes.length,

                            itemBuilder: (context, index) {
                              final realIndex = filteredIndexes[index];

                              final note = allNotes[realIndex];

                              final key = allKeys[realIndex];

                              return CustomNoteCard(
                                note: note,

                                onEdit: () {
                                  openEditNote(note, key);
                                },

                                onDelete: () {
                                  deleteNote(key);
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Optional FAB
      // Image mein + already top par hai,
      // isliye yahan FAB ki zarurat nahi.
    );
  }
}
