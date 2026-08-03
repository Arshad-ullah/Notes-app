import 'package:hive/hive.dart';
import 'package:notes_app/src/core/constants/sync_status.dart';
import 'package:notes_app/src/features/notes/data/datasources/local_datasource.dart';
import 'package:notes_app/src/features/notes/data/models/note_model.dart';

class HiveLocalDataSource implements LocalDataSource {
  static const String boxName = 'notes_box';

  Future<Box<NoteModel>> openBox() async {
    return Hive.openBox<NoteModel>(boxName);
  }

  @override
  Future<List<NoteModel>> getAllNotes() async {
    final box = await openBox();

    return box.values.where((e) => !e.isDeleted).toList();
  }

  @override
  Future<void> saveNote(NoteModel note) async {
    final box = await openBox();

    await box.put(note.id, note);
  }

  @override
  Future<void> markAsDeleted(String id) async {
    final box = await openBox();

    final note = box.get(id);

    if (note == null) return;

    note.isDeleted = true;
    note.lastModified = DateTime.now().toUtc();

    await note.save();
  }

  @override
  Future<List<NoteModel>> getPendingChanges() async {
    final box = await openBox();

    return box.values.where((e) => e.syncStatus != SyncState.synced).toList();
  }

  @override
  Future<void> updateSyncStatus(String id, String status) async {
    final box = await openBox();

    final note = box.get(id);

    if (note == null) return;

    note.syncStatus = status;

    await note.save();
  }

  @override
  Future<NoteModel?> getNoteById(String id) async {
    final box = await openBox();

    return box.get(id);
  }
}
