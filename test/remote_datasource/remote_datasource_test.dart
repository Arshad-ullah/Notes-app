import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/src/core/exceptions/app_expcetion.dart';
import 'package:notes_app/src/features/notes/data/datasources/fake_remote_datasource.dart';
import 'package:notes_app/src/features/notes/data/models/note_model.dart';

import 'fake_random.dart';

void main() {
  late NoteModel note;

  setUp(() {
    note = NoteModel(
      id: '1',
      title: 'Shopping',
      body: 'Buy milk',
      lastModified: DateTime.now().toUtc(),
    );
  });

  test('pushNote succeeds when random value is above failure rate', () async {
    final remote = FakeRemoteDataSource(
      failureRate: 0.3,
      random: SuccessRandom(),
    );

    await expectLater(remote.pushNote(note), completes);
  });

  test(
    'pushNote throws NetworkException when random value is below failure rate',
    () async {
      final remote = FakeRemoteDataSource(
        failureRate: 0.3,
        random: FailureRandom(),
      );

      expect(remote.pushNote(note), throwsA(isA<NetworkException>()));
    },
  );
}
