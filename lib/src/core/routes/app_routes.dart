import 'package:go_router/go_router.dart';
import 'package:notes_app/src/core/routes/app_routes_path.dart';
import 'package:notes_app/src/features/notes/presentation/screens/notes_screen/debug_setting.dart';
import 'package:notes_app/src/features/notes/presentation/screens/notes_screen/notes_detail_screen.dart';
import 'package:notes_app/src/features/notes/presentation/screens/notes_screen/notes_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: AppPathName.allNotes,
      builder: (context, state) => const NotesScreen(),
    ),
    GoRoute(
      path: AppPathName.debugSetting,
      builder: (context, state) => const DebugSettingsScreen(),
    ),
    GoRoute(
      path: AppPathName.note,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        return NoteDetailScreen(noteId: id == 'new' ? null : id);
      },
    ),
  ],
);
