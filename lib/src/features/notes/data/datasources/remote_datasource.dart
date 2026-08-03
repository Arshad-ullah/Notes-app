import '../models/note_model.dart';

abstract class RemoteDataSource {
  Future<List<NoteModel>> fetchRemoteNotes();

  Future<void> pushNote(NoteModel note);
}
