import 'package:flutter/material.dart';
import 'package:notes_app/src/core/constants/sync_status.dart';

import '../../../../core/network/connectivity_service.dart';
import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;
  final ConnectivityService connectivityService;

  NoteRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.connectivityService,
  });

  @override
  Future<List<NoteEntity>> getNotes() async {
    final models = await localDataSource.getAllNotes();

    return models.map((e) => e.toEntity()).toList()
      ..sort((a, b) => b.lastModified.compareTo(a.lastModified));
  }

  @override
  Future<NoteEntity> saveNote(NoteEntity note) async {
    final connected = await connectivityService.isConnected;

    final model = NoteModel.fromEntity(
      note.copyWith(
        syncStatus: connected ? SyncState.synced : SyncState.pending,
      ),
    );

    await localDataSource.saveNote(model);

    if (!connected) {
      return model.toEntity();
    }

    try {
      await remoteDataSource.pushNote(model);

      await localDataSource.updateSyncStatus(model.id, SyncState.synced);

      model.syncStatus = SyncState.synced;
    } catch (e) {
      await localDataSource.updateSyncStatus(model.id, SyncState.failed);

      model.syncStatus = SyncState.failed;
    }

    return model.toEntity();
  }

  @override
  Future<void> deleteNote(String id) async {
    await localDataSource.markAsDeleted(id);
  }

  @override
  Future<void> syncWithRemote() async {
    final connected = await connectivityService.isConnected;

    if (!connected) return;

    final pendingNotes = await localDataSource.getPendingChanges();

    for (final note in pendingNotes) {
      try {
        await remoteDataSource.pushNote(note);

        await localDataSource.updateSyncStatus(note.id, SyncState.synced);
      } catch (e) {
        await localDataSource.updateSyncStatus(note.id, SyncState.failed);

        debugPrint('Failed to sync ${note.id}: $e');
      }
    }
  }

  @override
  Future<void> retrySync(String noteId) async {
    final connected = await connectivityService.isConnected;

    if (!connected) return;

    final note = await localDataSource.getNoteById(noteId);

    if (note == null) return;

    try {
      await localDataSource.updateSyncStatus(noteId, SyncState.pending);

      await remoteDataSource.pushNote(note);

      await localDataSource.updateSyncStatus(noteId, SyncState.synced);
    } catch (_) {
      await localDataSource.updateSyncStatus(noteId, SyncState.failed);
    }
  }
}
