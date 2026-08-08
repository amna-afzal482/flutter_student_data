import 'package:flutter/material.dart';

import 'package:flutter_student_data/custom_widgets/custom_button.dart';
import 'package:flutter_student_data/models/note_model.dart';
import 'package:flutter_student_data/notes_widgets/custom_note_textfield.dart';
import 'package:flutter_student_data/services/note_service.dart';

class AddEditNoteScreen extends StatefulWidget {
  final NoteModel? note;
  final dynamic noteKey;

  const AddEditNoteScreen({super.key, this.note, this.noteKey});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();

  final descriptionController = TextEditingController();

  final subjectController = TextEditingController();

  final NoteService noteService = NoteService();

  bool get isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      titleController.text = widget.note!.title;

      descriptionController.text = widget.note!.description;

      subjectController.text = widget.note!.subject;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    subjectController.dispose();

    super.dispose();
  }

  Future<void> saveNote() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final note = NoteModel(
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      subject: subjectController.text.trim(),
      date: widget.note?.date ?? DateTime.now().toString().split(" ").first,
    );

    if (isEditing) {
      await noteService.updateNote(widget.noteKey, note);
    } else {
      await noteService.addNote(note);
    }

    if (!mounted) return;

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing ? "Note updated successfully" : "Note added successfully",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Note" : "Add Note"),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                CustomNoteTextField(
                  controller: titleController,
                  labelText: "Title",
                  hintText: "Enter note title",
                  icon: Icons.title,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Title is required";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                CustomNoteTextField(
                  controller: subjectController,
                  labelText: "Subject",
                  hintText: "Enter subject",
                  icon: Icons.school_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Subject is required";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                CustomNoteTextField(
                  controller: descriptionController,
                  labelText: "Description",
                  hintText: "Write your note...",
                  icon: Icons.notes_outlined,
                  maxLines: 6,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Description is required";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 30),

                CustomButton(
                  title: isEditing ? "Save Changes" : "Add Note",
                  onPressed: saveNote,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
