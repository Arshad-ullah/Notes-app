import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'note_provider.dart';

final syncProvider = AsyncNotifierProvider<SyncNotifier, void>(() {
  return SyncNotifier();
});

class SyncNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    performSync();
  }

  Future<void> performSync() async {
    if (state.isLoading) return;

    state = const AsyncLoading();
    try {
      final repo = ref.read(noteRepositoryProvider);
      await repo.syncWithRemote();

      await ref.read(noteProvider.notifier).loadNotes();

      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
