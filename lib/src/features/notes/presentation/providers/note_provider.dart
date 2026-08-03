import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app/src/core/di/di.dart';
import 'package:notes_app/src/features/notes/data/datasources/hive_local_datasource.dart';
import 'package:uuid/uuid.dart';

import '../../data/repositories/note_repository_impl.dart';
import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/note_repository.dart';

// failure provider
final failureRateProvider = StateProvider<double>((ref) => 0.3);

final offlineModeProvider = StateProvider<bool>((ref) => false);

// note provider
final noteRepositoryProvider = Provider<NoteRepository>((ref) {
  return NoteRepositoryImpl(
    localDataSource: HiveLocalDataSource(),
    remoteDataSource: ref.read(remoteDataSourceProvider),
    connectivityService: ref.read(connectivityProvider),
  );
});

final noteProvider = NotifierProvider<NoteNotifier, List<NoteEntity>>(
  NoteNotifier.new,
);

class NoteNotifier extends Notifier<List<NoteEntity>> {
  late final NoteRepository _repository;

  @override
  List<NoteEntity> build() {
    _repository = ref.read(noteRepositoryProvider);

    Future.microtask(loadNotes);

    return [];
  }

  // fetch all notes..
  Future<void> loadNotes() async {
    state = await _repository.getNotes();
  }

  // create new note
  Future<void> createNote(String title, String body) async {
    final note = NoteEntity(
      id: const Uuid().v4(),
      title: title,
      body: body,
      lastModified: DateTime.now().toUtc(),
    );

    final response = await _repository.saveNote(note);

    state = [response, ...state];
  }

  // update  note
  Future<void> updateNote(NoteEntity note) async {
    final updated = note.copyWith(lastModified: DateTime.now().toUtc());

    final response = await _repository.saveNote(updated);

    state = [response, ...state.where((item) => item.id != response.id)];
  }

  Future<void> saveNote({
    NoteEntity? existingNote,
    required String title,
    required String body,
  }) async {
    if (existingNote == null) {
      log('testing if part');
      await createNote(title, body);
    } else {
      log("Testing.. else part");
      await updateNote(existingNote.copyWith(title: title, body: body));
    }
  }

  Future<void> retrySync(String noteId) async {
    await _repository.retrySync(noteId);

    await loadNotes();
  }

  // delete note
  Future<void> deleteNote(String id) async {
    await _repository.deleteNote(id);

    state = state.where((e) => e.id != id).toList();
  }
}
