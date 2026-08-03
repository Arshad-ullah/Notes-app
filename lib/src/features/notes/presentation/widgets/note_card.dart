import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/src/core/constants/sync_status.dart';
import 'package:notes_app/src/core/utils/extensions/date_time.dart';

import '../../domain/entities/note_entity.dart';

class NoteCard extends StatelessWidget {
  final NoteEntity note;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback? onRetry;

  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Hero(
      tag: 'note-${note.id}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: .5),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        note.title.isEmpty ? 'Untitled Note' : note.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildSyncStatus(context),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  note.body.isEmpty ? 'No additional text' : note.body,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Text(
                      note.lastModified.formattedDateTime,
                      style: theme.textTheme.labelSmall,
                    ),
                    const Spacer(),
                    if (note.syncStatus == SyncState.failed)
                      TextButton.icon(
                        onPressed: onRetry,
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text('Retry'),
                      ),
                    ActionChip(
                      avatar: Icon(
                        Icons.delete_outline_rounded,
                        size: 18,
                        color: theme.colorScheme.error,
                      ),
                      label: Text(
                        'Delete',
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      backgroundColor: theme.colorScheme.errorContainer,
                      side: BorderSide.none,
                      onPressed: onDelete,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSyncStatus(BuildContext context) {
    final theme = Theme.of(context);

    final (icon, color, label, tappable) = switch (note.syncStatus) {
      SyncState.synced => (
        Icons.cloud_done_rounded,
        Colors.green.shade600,
        'Synced',
        false,
      ),

      SyncState.pending => (
        Icons.cloud_upload_rounded,
        Colors.orange,
        'Waiting to sync',
        false,
      ),

      SyncState.failed => (
        Icons.cloud_off_rounded,
        theme.colorScheme.error,
        'Sync failed — tap to retry',
        true,
      ),

      _ => (Icons.help_outline, Colors.grey, 'Unknown', false),
    };

    final iconWidget = AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) =>
          ScaleTransition(scale: animation, child: child),
      child: Icon(
        icon,
        key: ValueKey(note.syncStatus),
        color: color,
        size: 20.sp,
      ),
    );

    final content = Semantics(
      label: label,
      button: tappable,
      child: Tooltip(message: label, child: iconWidget),
    );

    if (!tappable) return content;

    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onRetry,
        child: Padding(padding: EdgeInsets.all(4.w), child: content),
      ),
    );
  }
}
