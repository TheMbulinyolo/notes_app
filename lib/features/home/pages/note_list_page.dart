import 'package:flutter/material.dart';
import 'package:notes_app/features/home/widgets/add_notes_button.dart';
import 'package:notes_app/features/home/widgets/note_tile.dart';
import 'package:notes_app/features/home/widgets/settings_button.dart';
import '../../../data/database_helper.dart';
import '../../../data/models/home/note.dart';

class NotesListPage extends StatefulWidget {
  @override
  _NotesListPageState createState() => _NotesListPageState();
}

class _NotesListPageState extends State<NotesListPage> {
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes = await DatabaseHelper.instance.getNotes();
    setState(() {});
  }

  void deleteNote(int id) async {
    await DatabaseHelper.instance.deleteNote(id);
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes notes"),
        actions: [
          SettingsButton(),
        ],
      ),
      floatingActionButton: AddNotesButton(notesLoader: loadNotes),
      body: notes.length > 0 ?
        ListView.builder(
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];
            return NoteTile(note: note, 
              notesLoader: loadNotes, 
              noteDeleter: deleteNote);
          },
        )
        :
        Center(
          child: Text(
            "AUCUNE NOTE APPUYEZ SUR +",
            style: theme.textTheme.labelLarge?.copyWith(
              letterSpacing: 1,
              fontSize: 20,
              color: Colors.black.withOpacity(0.40),
            ),
          ),
        )
    );
  }
}
