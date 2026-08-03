import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/src/core/constants/sync_status.dart';
import 'package:notes_app/src/core/routes/app_routes_path.dart';
import 'package:notes_app/src/features/notes/presentation/providers/note_provider.dart';
import 'package:notes_app/src/features/notes/presentation/widgets/note_app_bar.dart';
import 'package:notes_app/src/features/notes/presentation/widgets/note_card.dart';
import 'package:notes_app/src/features/notes/presentation/widgets/search_field.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NotesAppBar(),
      body: const Column(
        children: [
          SearchField(),
          Expanded(child: NotesList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppPathName.newNote()),
        backgroundColor: const Color(0xFFF59E0B),
        foregroundColor: Colors.white,
        elevation: 6,
        icon: const Icon(Icons.edit_note_rounded),
        label: const Text(
          "New Note",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class NotesList extends ConsumerWidget {
  const NotesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(noteProvider);
    final search = ref.watch(searchProvider);
    final textTheme = Theme.of(context).textTheme;

    final filtered = notes.where((e) {
      final q = search.toLowerCase();

      return e.title.toLowerCase().contains(q) ||
          e.body.toLowerCase().contains(q);
    }).toList();

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.note_alt_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 12),

            Text('No notes found', style: textTheme.titleLarge),
            SizedBox(height: 4),
            Text(
              'Create a note or try a different search.',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (_, i) {
        final note = filtered[i];

        return NoteCard(
          note: note,
          onTap: () => context.push(AppPathName.noteDetail(note.id)),
          onDelete: () {
            ref.read(noteProvider.notifier).deleteNote(note.id);
          },
          onRetry: note.syncStatus == SyncState.failed
              ? () => ref.read(noteProvider.notifier).retrySync(note.id)
              : null,
        );
      },
    );
  }
}
