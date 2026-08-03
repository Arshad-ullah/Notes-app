import 'dart:math';

import 'package:notes_app/src/core/exceptions/app_expcetion.dart';
import 'package:notes_app/src/features/notes/data/datasources/remote_datasource.dart';
import 'package:notes_app/src/features/notes/data/models/note_model.dart';

class FakeRemoteDataSource implements RemoteDataSource {
  FakeRemoteDataSource({this.failureRate = .3, Random? random})
    : _random = random ?? Random();

  double failureRate;

  final Random _random;

  @override
  Future<List<NoteModel>> fetchRemoteNotes() async {
    await Future.delayed(const Duration(milliseconds: 800));

    return [];
  }

  @override
  Future<void> pushNote(NoteModel note) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (_random.nextDouble() < failureRate) {
      throw const NetworkException();
    }
  }
}
