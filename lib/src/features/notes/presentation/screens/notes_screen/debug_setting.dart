import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app/src/core/constants/colors.dart';

import '../../providers/note_provider.dart';

class DebugSettingsScreen extends ConsumerWidget {
  const DebugSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Debug Settings")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Network Simulation",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 24),

          Consumer(
            builder: (_, WidgetRef ref, _) {
              final offline = ref.watch(offlineModeProvider);
              return SwitchListTile(
                thumbColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return AppColor.white;
                  }
                  return AppColor.white;
                }),
                activeTrackColor: AppColor.errorColor,
                inactiveThumbColor: AppColor.white,
                inactiveTrackColor: AppColor.successColor,
                thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const Icon(
                      Icons.wifi_off,
                      size: 16,
                      color: AppColor.errorColor,
                    );
                  }
                  return const Icon(
                    Icons.wifi,
                    size: 16,
                    color: AppColor.successColor,
                  );
                }),
                title: const Text("Simulate Offline"),
                subtitle: Text(
                  offline ? "Offline mode" : "Using real internet connection.",
                ),
                value: offline,
                onChanged: (value) {
                  ref.read(offlineModeProvider.notifier).state = value;
                },
              );
            },
          ),

          const SizedBox(height: 30),

          Text("Failure Rate", style: Theme.of(context).textTheme.titleMedium),

          const SizedBox(height: 10),

          Consumer(
            builder: (_, WidgetRef ref, _) {
              final failureRate = ref.watch(failureRateProvider);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${(failureRate * 100).round()}%",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColor.warningColor,
                      inactiveTrackColor: AppColor.lightGrey,
                      thumbColor: AppColor.warningColor,
                      overlayColor: AppColor.warningColor.withValues(
                        alpha: 0.15,
                      ),
                      valueIndicatorColor: AppColor.warningColor,
                      trackHeight: 6,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 9,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 18,
                      ),

                      valueIndicatorTextStyle: const TextStyle(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: Slider(
                      value: failureRate,
                      min: 0,
                      max: 1,
                      divisions: 10,
                      label: "${(failureRate * 100).round()}%",
                      onChanged: (value) {
                        ref.read(failureRateProvider.notifier).state = value;
                      },
                    ),
                  ),
                  const SizedBox(height: 12),

                  Text(switch ((failureRate * 100).round()) {
                    0 => "All uploads succeed.",
                    100 => "Every upload fails.",
                    _ =>
                      "Approximately ${(failureRate * 100).round()}% of uploads will fail.",
                  }),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
