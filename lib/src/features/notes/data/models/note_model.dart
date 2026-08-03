import 'package:hive/hive.dart';

import '../../domain/entities/note_entity.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String body;
  @HiveField(3)
  DateTime lastModified;
  @HiveField(4)
  bool isDeleted;
  @HiveField(5)
  String syncStatus;

  NoteModel({
    required this.id,
    required this.title,
    required this.body,
    required this.lastModified,
    this.isDeleted = false,
    this.syncStatus = 'synced',
  });

  factory NoteModel.fromEntity(NoteEntity entity) {
    return NoteModel(
      id: entity.id,
      title: entity.title,
      body: entity.body,
      lastModified: entity.lastModified,
      isDeleted: entity.isDeleted,
      syncStatus: entity.syncStatus,
    );
  }

  NoteEntity toEntity() {
    return NoteEntity(
      id: id,
      title: title,
      body: body,
      lastModified: lastModified,
      isDeleted: isDeleted,
      syncStatus: syncStatus,
    );
  }
}
