import 'package:flutter/material.dart';
import 'package:notes_app/features/home/widgets/content_field.dart';
import 'package:notes_app/features/home/widgets/save_button.dart';
import 'package:notes_app/features/home/widgets/title_field.dart';
import '../../../data/models/home/note.dart';
import '../../../data/database_helper.dart';

class NoteEditPage extends StatefulWidget {
  final Note? note;

  NoteEditPage({this.note});

  @override
  _NoteEditPageState createState() => _NoteEditPageState();
}

class _NoteEditPageState extends State<NoteEditPage> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      titleController.text = widget.note!.title;
      contentController.text = widget.note!.content;
    }
  }

  void saveNote() async {
    final note = Note(
      id: widget.note?.id,
      title: titleController.text,
      content: contentController.text,
    );

    if (widget.note == null) {
      await DatabaseHelper.instance.insertNote(note);
    } else {
      await DatabaseHelper.instance.updateNote(note);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Nouvelle note" : "Modifier la note"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TitleField(controller: titleController),
            SizedBox(height: 12),
            ContentField(controller: contentController),
            SizedBox(height: 20),
            SaveButton(onPressed: saveNote),
          ],
        ),
      ),
    );
  }
}
