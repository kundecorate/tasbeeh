import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasbeeh/l10n/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../counter/providers/counter_provider.dart';
import '../../counter/screens/counter_screen.dart';
import '../../shared/widgets/islamic_background.dart';
import '../widgets/add_counter_sheet.dart';
import '../widgets/counter_list_tile.dart';

class CounterListScreen extends ConsumerWidget {
  const CounterListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final counters = ref.watch(countersProvider);
    final activeId = ref.watch(activeCounterIdProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.surface0,
      appBar: AppBar(
        title: Text(l10n.counters),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _sheet(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addCounter),
        backgroundColor: AppColors.emerald700,
        foregroundColor: AppColors.onDark,
      ),
      body: IslamicBackground(
        child: SafeArea(
          child: counters.isEmpty
              ? _Empty(onAdd: () => _sheet(context))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ).copyWith(bottom: 100),
                  itemCount: counters.length,
                  itemBuilder: (_, i) {
                    final c = counters[i];
                    return CounterListTile(
                      counter: c,
                      isActive: c.id == activeId,
                      onTap: () {
                        ref.read(activeCounterIdProvider.notifier).state =
                            c.id;
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (_) => const CounterScreen(),
                          ),
                        );
                      },
                      onEdit: () => _sheet(context, existing: c),
                      onDelete: () =>
                          ref.read(countersProvider.notifier).delete(c.id),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void _sheet(BuildContext ctx, {dynamic existing}) =>
      showModalBottomSheet<void>(
        context: ctx,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => AddCounterSheet(existing: existing),
      );
}

class _Empty extends StatelessWidget {
  const _Empty({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('☽', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            const Text(
              'No counters yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.onDark,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap + to add your first dhikr counter',
              style: TextStyle(color: AppColors.emerald400, fontSize: 14),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Counter'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.emerald700,
                foregroundColor: AppColors.onDark,
              ),
            ),
          ],
        ),
      );
}
