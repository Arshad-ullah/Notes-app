class AppPathName {
  static const allNotes = '/';
  static const debugSetting = '/debugSetting';
  static const note = '/note/:id';

  static String noteDetail(String id) => '/note/$id';

  static String newNote() => '/note/new';
}
