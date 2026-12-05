import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasbeeh/l10n/app_localizations.dart';

import '../../../core/constants/dhikr_list.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/haptics.dart';
import '../../../data/models/counter_model.dart';
import '../../counter/providers/counter_provider.dart';

class AddCounterSheet extends ConsumerStatefulWidget {
  const AddCounterSheet({super.key, this.existing});
  final CounterModel? existing;

  @override
  ConsumerState<AddCounterSheet> createState() => _State();
}

class _State extends ConsumerState<AddCounterSheet> {
  late final TextEditingController _name;
  late final TextEditingController _limit;
  String _arabic = '';
  DhikrEntry? _picked;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name  = TextEditingController(text: e?.name ?? '');
    _limit = TextEditingController(text: '${e?.lapLimit ?? 33}');
    _arabic = e?.arabicText ?? '';
  }

  @override
  void dispose() {
    _name.dispose();
    _limit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isEdit = widget.existing != null;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface1,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.emerald700.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              isEdit ? l10n.editCounter : l10n.addCounter,
              style: theme.textTheme.titleLarge?.copyWith(
                color: AppColors.gold400,
              ),
            ),
            const SizedBox(height: 20),

            // Dhikr chips
            Text(
              l10n.selectDhikr,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.emerald400,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: kDhikrList.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  if (i == kDhikrList.length) {
                    return _Chip(
                      label: l10n.customDhikr,
                      selected: _picked == null,
                      onTap: () => setState(() => _picked = null),
                    );
                  }
                  final d = kDhikrList[i];
                  return _Chip(
                    label: d.transliteration,
                    selected: _picked == d,
                    onTap: () => setState(() {
                      _picked = d;
                      _name.text = d.transliteration;
                      _arabic = d.arabicText;
                      if (d.defaultLimit > 0) {
                        _limit.text = '${d.defaultLimit}';
                      }
                    }),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.counterName),
              textCapitalization: TextCapitalization.words,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _limit,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.lapLimit),
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.emerald700,
                  foregroundColor: AppColors.onDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _name.text.trim().isEmpty ? null : _save,
                child: Text(l10n.save),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final name   = _name.text.trim();
    final limit  = int.tryParse(_limit.text.trim()) ?? 0;
    final arabic = _arabic.isNotEmpty
        ? _arabic
        : (_picked?.arabicText ?? '');

    final notifier = ref.read(countersProvider.notifier);
    if (widget.existing case final e?) {
      notifier.update(e.copyWith(
        name: name,
        arabicText: arabic,
        lapLimit: limit,
      ));
    } else {
      notifier.add(CounterModel.create(
        name: name,
        arabicText: arabic,
        lapLimit: limit,
      ));
    }
    await TasbeehHaptics.selection();
    if (mounted) Navigator.of(context).pop();
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.emerald700
                : AppColors.surface3,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected
                  ? AppColors.emerald500
                  : AppColors.emerald800.withValues(alpha: 0.4),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight:
                  selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.onDark : AppColors.emerald400,
            ),
          ),
        ),
      );
}
