import 'package:flutter/material.dart';
import 'package:notes_app/data/models/home/note.dart';
import 'package:notes_app/features/home/pages/note_edit_page.dart';

class NoteTile extends StatelessWidget {
  final Note note;
  final VoidCallback notesLoader;
  final Function(int) noteDeleter;

  const NoteTile({
    super.key,
    required this.note,
    required this.notesLoader,
    required this.noteDeleter,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(note.title),
        subtitle: Text(note.content),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Color(0xFF1E40AF)),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NoteEditPage(note: note),
                  ),
                );
                notesLoader();
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => noteDeleter(note.id!),
            ),
          ],
        ),
      ),
    );
  }
}
