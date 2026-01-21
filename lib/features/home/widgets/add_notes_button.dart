import 'package:flutter/material.dart';
import 'package:notes_app/features/home/pages/note_edit_page.dart';

class AddNotesButton extends StatelessWidget {
  final VoidCallback notesLoader;
  const AddNotesButton({super.key, required this.notesLoader});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => NoteEditPage()),
        );
        notesLoader();
      },
      backgroundColor: const Color(0xFF1E40AF),
      foregroundColor: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      mini: false,  
      tooltip: 'Ajouter une note',
      child: const Icon(
        Icons.add,
        size: 32,    
      ),
    );
  }
}
