import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasbeeh/l10n/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/haptics.dart';
import '../providers/counter_provider.dart';
import '../widgets/circular_progress_counter.dart';
import '../widgets/timer_bar.dart';
import '../../counter_list/screens/counter_list_screen.dart';
import '../../shared/widgets/islamic_background.dart';

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final counter = ref.watch(activeCounterProvider);

    if (counter == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface0,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    Future<void> handleTap() async {
      final lapDone =
          ref.read(countersProvider.notifier).increment(counter.id);
      await TasbeehHaptics.count();
      if (lapDone) {
        await TasbeehHaptics.lapComplete();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.lapCompleted(counter.laps + 1)),
              duration: const Duration(milliseconds: 1600),
            ),
          );
        }
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.surface0,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.format_list_bulleted_rounded),
          tooltip: l10n.counters,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const CounterListScreen(),
            ),
          ),
        ),
        title: Text(counter.name),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: AppColors.surface2,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'resetCount',
                child: ListTile(
                  leading: const Icon(Icons.replay_rounded,
                      color: AppColors.emerald400),
                  title: Text(l10n.resetCount),
                  dense: true,
                ),
              ),
              PopupMenuItem(
                value: 'resetTimer',
                child: ListTile(
                  leading: const Icon(Icons.timer_off_rounded,
                      color: AppColors.emerald400),
                  title: Text(l10n.resetTimer),
                  dense: true,
                ),
              ),
              PopupMenuItem(
                value: 'resetAll',
                child: ListTile(
                  leading: const Icon(Icons.restore_rounded,
                      color: AppColors.error),
                  title: Text(l10n.resetAll,
                      style: const TextStyle(color: AppColors.error)),
                  dense: true,
                ),
              ),
            ],
            onSelected: (v) async {
              final n = ref.read(countersProvider.notifier);
              switch (v) {
                case 'resetCount':
                  n.resetCount(counter.id);
                  await TasbeehHaptics.reset();
                case 'resetTimer':
                  n.resetTimer(counter.id);
                case 'resetAll':
                  n.resetCount(counter.id);
                  n.resetTimer(counter.id);
                  await TasbeehHaptics.reset();
              }
            },
          ),
        ],
      ),
      body: IslamicBackground(
        child: SafeArea(
          child: Column(
            children: [
              // ── Stats row ────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _Stat(
                      label: l10n.total,
                      value: '${counter.totalCount}',
                      icon: Icons.bar_chart_rounded,
                    ),
                    _Stat(
                      label: l10n.laps,
                      value: counter.hasLimit
                          ? '${counter.laps}'
                          : l10n.unlimited,
                      icon: Icons.repeat_rounded,
                    ),
                    _Stat(
                      label: l10n.sessions,
                      value: '${counter.resets}',
                      icon: Icons.history_rounded,
                    ),
                  ],
                ),
              ),

              // ── Ring counter ─────────────────────────────────────────
              Expanded(
                child: Center(
                  child: CircularProgressCounter(
                    counter: counter,
                    languageCode: lang,
                    onTap: handleTap,
                  ),
                ),
              ),

              // ── Timer bar ────────────────────────────────────────────
              TimerBar(
                counter: counter,
                onReset: () =>
                    ref.read(countersProvider.notifier).resetTimer(counter.id),
              ),
              const SizedBox(height: 10),
              Text(
                'Tap the circle to count',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.emerald400.withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    required this.icon,
  });
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface2.withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.emerald800.withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: AppColors.gold400),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: AppColors.onDark,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.emerald400,
              ),
            ),
          ],
        ),
      );
}
