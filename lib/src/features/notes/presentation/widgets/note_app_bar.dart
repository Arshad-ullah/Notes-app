import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/src/core/constants/colors.dart';
import 'package:notes_app/src/core/routes/app_routes_path.dart';
import 'package:notes_app/src/features/notes/presentation/providers/sync_provider.dart';

class NotesAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const NotesAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final syncing = ref.watch(syncProvider.select((e) => e.isLoading));
    final theme = Theme.of(context);

    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      backgroundColor: theme.colorScheme.surface,

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My Notes",
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            syncing ? "Syncing..." : "All notes",
            style: theme.textTheme.bodySmall?.copyWith(
              color: syncing ? AppColor.orange : theme.colorScheme.outline,
            ),
          ),
        ],
      ),

      actions: [
        GestureDetector(
          onTap: () {
            context.push(AppPathName.debugSetting);
          },
          child: Icon(Icons.settings, size: 30),
        ),
        SizedBox(width: 20.w),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Material(
            color: theme.colorScheme.surfaceContainerHighest,
            shape: const CircleBorder(),
            child: IconButton(
              tooltip: "Sync Notes",
              splashRadius: 22,
              onPressed: () {
                ref.read(syncProvider.notifier).performSync();
              },
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: syncing
                    ? const SizedBox(
                        // key: ValueKey("loading"),
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.2),
                      )
                    : const Icon(Icons.sync),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
