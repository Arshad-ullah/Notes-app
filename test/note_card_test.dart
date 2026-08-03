// test/features/notes/presentation/widgets/note_card_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/src/core/constants/sync_status.dart';
import 'package:notes_app/src/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app/src/features/notes/presentation/widgets/note_card.dart';

void main() {
  final baseNote = NoteEntity(
    id: '1',
    title: 'Shopping List',
    body: 'Buy milk, eggs, and bread',
    lastModified: DateTime(2026, 1, 1, 10, 30),
    syncStatus: SyncState.synced,
  );

  Widget wrapWithApp(Widget child) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => MaterialApp(home: Scaffold(body: child)),
    );
  }

  group('NoteCard - delete button', () {
    testWidgets('delete chip is visible', (tester) async {
      await tester.pumpWidget(
        wrapWithApp(NoteCard(note: baseNote, onTap: () {}, onDelete: () {})),
      );
      await tester.pumpAndSettle();

      expect(find.widgetWithText(ActionChip, 'Delete'), findsOneWidget);
    });

    testWidgets('tapping delete triggers onDelete callback', (tester) async {
      var deleteCalled = false;

      await tester.pumpWidget(
        wrapWithApp(
          NoteCard(
            note: baseNote,
            onTap: () {},
            onDelete: () => deleteCalled = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ActionChip, 'Delete'));
      await tester.pump();

      expect(deleteCalled, isTrue);
    });

    testWidgets('tapping delete does not also trigger onTap', (tester) async {
      var tapCalled = false;
      var deleteCalled = false;

      await tester.pumpWidget(
        wrapWithApp(
          NoteCard(
            note: baseNote,
            onTap: () => tapCalled = true,
            onDelete: () => deleteCalled = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ActionChip, 'Delete'));
      await tester.pump();

      expect(deleteCalled, isTrue);
      expect(tapCalled, isFalse);
    });
  });
}
