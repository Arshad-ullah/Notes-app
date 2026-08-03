import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:notes_app/src/features/notes/presentation/providers/note_provider.dart';

class ConnectivityService {
  ConnectivityService(this.ref);

  final Ref ref;

  final InternetConnection _connection = InternetConnection();

  Stream<bool> get onConnectivityChanged {
    return _connection.onStatusChange.map((status) {
      final offline = ref.read(offlineModeProvider);

      if (offline) return false;

      return status == InternetStatus.connected;
    });
  }

  Future<bool> get isConnected async {
    final offline = ref.read(offlineModeProvider);

    if (offline) return false;

    return _connection.hasInternetAccess;
  }
}
