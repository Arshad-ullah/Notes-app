import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive_test/hive_test.dart';
import 'package:notes_app/src/features/notes/data/datasources/hive_local_datasource.dart';
import 'package:notes_app/src/features/notes/data/models/note_model.dart';

void main() {
  late HiveLocalDataSource localDataSource;

  setUp(() async {
    await setUpTestHive();

    if (!Hive.isAdapterRegistered(NoteModelAdapter().typeId)) {
      Hive.registerAdapter(NoteModelAdapter());
    }

    final box = await Hive.openBox<NoteModel>(HiveLocalDataSource.boxName);
    await box.clear();

    localDataSource = HiveLocalDataSource();
  });

  tearDown(() async {
    await Hive.box<NoteModel>(HiveLocalDataSource.boxName).close();
    await tearDownTestHive();
  });

  test('saveNote stores note locally', () async {
    final note = NoteModel(
      id: '1',
      title: 'Shopping',
      body: 'Buy milk',
      lastModified: DateTime.now(),
    );

    await localDataSource.saveNote(note);

    final notes = await localDataSource.getAllNotes();

    expect(notes.length, 1);
    expect(notes.first.id, '1');
    expect(notes.first.title, 'Shopping');
    expect(notes.first.body, 'Buy milk');
  });

  test('getNoteById returns correct note', () async {
    final note = NoteModel(
      id: '10',
      title: 'Flutter',
      body: 'Offline First',
      lastModified: DateTime.now(),
    );

    await localDataSource.saveNote(note);

    final result = await localDataSource.getNoteById('10');

    expect(result, isNotNull);
    expect(result!.title, 'Flutter');
  });
}
