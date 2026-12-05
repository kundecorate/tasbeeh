import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../data/models/counter_model.dart';
import '../../../data/repositories/counter_repository.dart';

final counterRepositoryProvider = Provider<CounterRepository>(
  (ref) => CounterRepository(ref.watch(sharedPrefsProvider)),
);

class CountersNotifier extends Notifier<List<CounterModel>> {
  CounterRepository get _repo => ref.read(counterRepositoryProvider);

  @override
  List<CounterModel> build() => _repo.load();

  void _commit(List<CounterModel> next) {
    state = next;
    unawaited(_repo.save(next));
  }

  void add(CounterModel c) => _commit([...state, c]);

  void update(CounterModel c) =>
      _commit([for (final x in state) x.id == c.id ? c : x]);

  void delete(String id) =>
      _commit(state.where((c) => c.id != id).toList());

  /// Adds one. Returns true when this tap finished a lap.
  bool increment(String id) {
    var lapDone = false;
    _commit([
      for (final c in state)
        if (c.id == id)
          () {
            final next = c.copyWith(
              count: c.count + 1,
              totalCount: c.totalCount + 1,
            );
            lapDone = next.hasLimit && next.count % next.lapLimit == 0;
            return next;
          }()
        else
          c,
    ]);
    return lapDone;
  }

  void resetCount(String id) => _commit([
        for (final c in state)
          if (c.id == id)
            c.copyWith(
              count: 0,
              resets: c.count > 0 ? c.resets + 1 : c.resets,
            )
          else
            c,
      ]);

  void resetTimer(String id) => _commit([
        for (final c in state)
          if (c.id == id)
            c.copyWith(timerStartMs: DateTime.now().millisecondsSinceEpoch)
          else
            c,
      ]);
}

final countersProvider =
    NotifierProvider<CountersNotifier, List<CounterModel>>(
  CountersNotifier.new,
);

/// The counter the user last opened. null means "use the first one".
final activeCounterIdProvider = StateProvider<String?>((ref) => null);

final activeCounterProvider = Provider<CounterModel?>((ref) {
  final list = ref.watch(countersProvider);
  if (list.isEmpty) return null;
  final id = ref.watch(activeCounterIdProvider);
  return list.firstWhere((c) => c.id == id, orElse: () => list.first);
});
