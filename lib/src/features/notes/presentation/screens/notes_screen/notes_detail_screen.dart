import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/src/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app/src/features/notes/presentation/providers/note_provider.dart';
import 'package:notes_app/src/features/notes/presentation/widgets/note_textfield.dart';

final _isSavingProvider = StateProvider.autoDispose<bool>((ref) => false);

class NoteDetailScreen extends ConsumerStatefulWidget {
  final String? noteId;

  const NoteDetailScreen({super.key, required this.noteId});

  @override
  ConsumerState<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends ConsumerState<NoteDetailScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  NoteEntity? _existingNote;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _bodyController = TextEditingController();

    if (widget.noteId != null) {
      final allNotes = ref.read(noteProvider);
      try {
        _existingNote = allNotes.firstWhere((n) => n.id == widget.noteId);
        _titleController.text = _existingNote!.title;
        _bodyController.text = _existingNote!.body;
      } catch (_) {
        _existingNote = null;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isNew = _existingNote == null;

    return Scaffold(
      backgroundColor: colorScheme.surface,

      appBar: AppBar(
        title: Text(isNew ? 'New Note' : 'Edit Note'),
        actions: [
          Consumer(
            builder: (_, WidgetRef ref, _) {
              final isSaving = ref.watch(
                _isSavingProvider.select((value) => value),
              );

              return IconButton(
                onPressed: isSaving ? null : _saveNote,
                icon: isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.2),
                      )
                    : const Icon(
                        Icons.save,
                        color: Color(0xFFF59E0B),
                        key: ValueKey("save"),
                      ),
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: NoteTextField(
                controller: _titleController,
                hintText: 'Title',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                hintStyle: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                ),
                maxLines: null,
                textInputAction: TextInputAction.next,
              ),
            ),

            // Subtle divider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Divider(
                height: 1,
                thickness: 1,
                color: colorScheme.outlineVariant.withValues(alpha: 0.5),
              ),
            ),

            // Body
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: NoteTextField(
                  controller: _bodyController,
                  hintText: 'Start writing...',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 15.sp,
                    height: 1.55,
                  ),
                  hintStyle: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                    height: 1.55,
                  ),
                  keyboardType: TextInputType.multiline,
                  maxLines: null,
                  minLines: 10,
                  textAlignVertical: TextAlignVertical.top,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveNote() async {
    if (ref.read(_isSavingProvider)) return;

    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (title.isEmpty && body.isEmpty) {
      context.pop();
      return;
    }

    ref.read(_isSavingProvider.notifier).state = true;

    try {
      await ref
          .read(noteProvider.notifier)
          .saveNote(existingNote: _existingNote, title: title, body: body);

      if (mounted) context.pop();
    } catch (e) {
      // show snackbar
    } finally {
      if (mounted) {
        ref.read(_isSavingProvider.notifier).state = false;
      }
    }
  }
}
