import '../models/note_model.dart';

abstract class LocalDataSource {
  Future<List<NoteModel>> getAllNotes();

  Future<void> saveNote(NoteModel note);

  Future<void> markAsDeleted(String id);

  Future<List<NoteModel>> getPendingChanges();

  Future<void> updateSyncStatus(String id, String status);

  Future<NoteModel?> getNoteById(String id);
}
