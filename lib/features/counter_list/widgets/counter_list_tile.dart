import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/counter_model.dart';

class CounterListTile extends StatelessWidget {
  const CounterListTile({
    super.key,
    required this.counter,
    required this.isActive,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final CounterModel counter;
  final bool isActive;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => Dismissible(
        key: ValueKey(counter.id),
        direction: counter.isDefault
            ? DismissDirection.none
            : DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.delete_rounded, color: AppColors.error),
        ),
        confirmDismiss: (_) => _confirm(context),
        onDismissed: (_) => onDelete(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.emerald800.withValues(alpha: 0.35)
                : AppColors.surface2,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isActive
                  ? AppColors.emerald500.withValues(alpha: 0.65)
                  : AppColors.emerald800.withValues(alpha: 0.3),
              width: isActive ? 1.5 : 1,
            ),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            onTap: onTap,
            leading: _Dot(progress: counter.progress),
            title: Text(
              counter.name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: isActive ? AppColors.onDark : AppColors.onDarkMid,
              ),
            ),
            subtitle: counter.arabicText.isNotEmpty
                ? Text(
                    counter.arabicText,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontFamily: 'Scheherazade',
                      fontSize: 15,
                      color: AppColors.gold400,
                    ),
                  )
                : null,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${counter.count}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.onDark,
                      ),
                    ),
                    if (counter.hasLimit)
                      Text(
                        '${counter.laps} laps',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.emerald400,
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: const Icon(Icons.edit_rounded, size: 18),
                  color: AppColors.emerald400,
                  onPressed: onEdit,
                  tooltip: 'Edit',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Future<bool?> _confirm(BuildContext ctx) => showDialog<bool>(
        context: ctx,
        builder: (c) => AlertDialog(
          title: const Text('Delete counter?',
              style: TextStyle(color: AppColors.onDark)),
          content: Text(
            'Delete "${counter.name}"?',
            style: const TextStyle(color: AppColors.onDarkMid),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancel',
                  style: TextStyle(color: AppColors.emerald400)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Delete',
                  style: TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      );
}

class _Dot extends StatelessWidget {
  const _Dot({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 40,
        height: 40,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: progress > 0 ? progress : null,
              strokeWidth: 3,
              backgroundColor: AppColors.surface3,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.emerald500,
              ),
            ),
            if (progress <= 0)
              const Icon(Icons.spa_rounded,
                  size: 15, color: AppColors.emerald500),
          ],
        ),
      );
}
