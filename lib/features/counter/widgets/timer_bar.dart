import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../data/models/counter_model.dart';

class TimerBar extends StatefulWidget {
  const TimerBar({
    super.key,
    required this.counter,
    required this.onReset,
  });

  final CounterModel counter;
  final VoidCallback onReset;

  @override
  State<TimerBar> createState() => _TimerBarState();
}

class _TimerBarState extends State<TimerBar> {
  late Timer _ticker;
  late Duration _elapsed;

  @override
  void initState() {
    super.initState();
    _elapsed = widget.counter.elapsedAt(DateTime.now());
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _elapsed = widget.counter.elapsedAt(DateTime.now());
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant TimerBar old) {
    super.didUpdateWidget(old);
    if (old.counter.timerStartMs != widget.counter.timerStartMs) {
      setState(() => _elapsed = widget.counter.elapsedAt(DateTime.now()));
    }
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.timer_outlined, size: 16, color: AppColors.emerald400),
          const SizedBox(width: 6),
          Text(
            formatElapsed(_elapsed),
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 15,
              letterSpacing: 1.6,
              color: AppColors.emerald400,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.refresh_rounded, size: 18),
            color: AppColors.gold400,
            tooltip: 'Reset timer',
            onPressed: widget.onReset,
            padding: const EdgeInsets.all(6),
            constraints: const BoxConstraints(),
          ),
        ],
      );
}
