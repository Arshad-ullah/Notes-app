import 'package:notes_app/src/features/notes/domain/entities/note_entity.dart';

abstract class NoteRepository {
  Future<List<NoteEntity>> getNotes();
  Future<NoteEntity> saveNote(NoteEntity note);
  Future<void> deleteNote(String id);
  Future<void> syncWithRemote();
  Future<void> retrySync(String noteId);
}
