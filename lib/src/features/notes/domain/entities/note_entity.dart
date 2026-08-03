class NoteEntity {
  final String id;
  final String title;
  final String body;
  final DateTime lastModified;
  final bool isDeleted;
  final String syncStatus;

  NoteEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.lastModified,
    this.isDeleted = false,
    this.syncStatus = 'synced',
  });

  NoteEntity copyWith({
    String? id,
    String? title,
    String? body,
    DateTime? lastModified,
    bool? isDeleted,
    String? syncStatus,
  }) {
    return NoteEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      lastModified: lastModified ?? this.lastModified,
      isDeleted: isDeleted ?? this.isDeleted,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
