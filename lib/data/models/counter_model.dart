import 'package:uuid/uuid.dart';

/// Immutable counter. Counting continues past the lap limit: each time the
/// count reaches another multiple of [lapLimit], one more lap is completed.
class CounterModel {
  const CounterModel({
    required this.id,
    required this.name,
    required this.arabicText,
    required this.lapLimit,
    required this.count,
    required this.totalCount,
    required this.resets,
    required this.timerStartMs,
    required this.createdAtMs,
    required this.isDefault,
  });

  factory CounterModel.create({
    required String name,
    String arabicText = '',
    int lapLimit = 0,
    bool isDefault = false,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return CounterModel(
      id: const Uuid().v4(),
      name: name,
      arabicText: arabicText,
      lapLimit: lapLimit,
      count: 0,
      totalCount: 0,
      resets: 0,
      timerStartMs: now,
      createdAtMs: now,
      isDefault: isDefault,
    );
  }

  final String id;
  final String name;
  final String arabicText;

  /// 0 means no lap limit.
  final int lapLimit;

  /// Count since the last reset. Keeps rising past the lap limit.
  final int count;

  /// Lifetime count, never reset.
  final int totalCount;

  /// How many times the count was reset.
  final int resets;

  /// Epoch milliseconds when the elapsed timer started.
  final int timerStartMs;
  final int createdAtMs;
  final bool isDefault;

  bool get hasLimit => lapLimit > 0;

  /// Completed laps. Always 0 when there is no limit.
  int get laps => hasLimit ? count ~/ lapLimit : 0;

  /// Position inside the current lap. A finished lap shows as full
  /// (33 of 33) until the next tap starts the next lap at 1.
  int get lapCount {
    if (!hasLimit) return count;
    final r = count % lapLimit;
    return (count > 0 && r == 0) ? lapLimit : r;
  }

  /// 0.0 to 1.0 ring progress. 0 when there is no limit.
  double get progress => hasLimit ? lapCount / lapLimit : 0.0;

  Duration elapsedAt(DateTime now) {
    final ms = now.millisecondsSinceEpoch - timerStartMs;
    return Duration(milliseconds: ms < 0 ? 0 : ms);
  }

  CounterModel copyWith({
    String? name,
    String? arabicText,
    int? lapLimit,
    int? count,
    int? totalCount,
    int? resets,
    int? timerStartMs,
  }) =>
      CounterModel(
        id: id,
        name: name ?? this.name,
        arabicText: arabicText ?? this.arabicText,
        lapLimit: lapLimit ?? this.lapLimit,
        count: count ?? this.count,
        totalCount: totalCount ?? this.totalCount,
        resets: resets ?? this.resets,
        timerStartMs: timerStartMs ?? this.timerStartMs,
        createdAtMs: createdAtMs,
        isDefault: isDefault,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'arabicText': arabicText,
        'lapLimit': lapLimit,
        'count': count,
        'totalCount': totalCount,
        'resets': resets,
        'timerStartMs': timerStartMs,
        'createdAtMs': createdAtMs,
        'isDefault': isDefault,
      };

  factory CounterModel.fromJson(Map<String, dynamic> j) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return CounterModel(
      id: j['id'] as String,
      name: j['name'] as String,
      arabicText: j['arabicText'] as String? ?? '',
      lapLimit: j['lapLimit'] as int? ?? 0,
      count: j['count'] as int? ?? 0,
      totalCount: j['totalCount'] as int? ?? 0,
      resets: j['resets'] as int? ?? 0,
      timerStartMs: j['timerStartMs'] as int? ?? now,
      createdAtMs: j['createdAtMs'] as int? ?? now,
      isDefault: j['isDefault'] as bool? ?? false,
    );
  }
}
