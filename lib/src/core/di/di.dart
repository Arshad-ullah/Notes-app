import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app/src/core/network/connectivity_service.dart';
import 'package:notes_app/src/features/notes/data/datasources/fake_remote_datasource.dart';
import 'package:notes_app/src/features/notes/data/datasources/remote_datasource.dart';
import 'package:notes_app/src/features/notes/presentation/providers/note_provider.dart';

// remote data source
final remoteDataSourceProvider = Provider<RemoteDataSource>((ref) {
  final remote = FakeRemoteDataSource();

  ref.listen<double>(failureRateProvider, (_, next) {
    remote.failureRate = next;
  });

  remote.failureRate = ref.read(failureRateProvider);

  return remote;
});

// for internet service
final connectivityProvider = Provider((ref) => ConnectivityService(ref));
