import 'package:flutter_test/flutter_test.dart';
import 'package:tasbeeh/data/models/counter_model.dart';

void main() {
  CounterModel make({int limit = 33}) =>
      CounterModel.create(name: 'Test', lapLimit: limit);

  test('starts at zero', () {
    final c = make();
    expect(c.count, 0);
    expect(c.laps, 0);
    expect(c.progress, 0.0);
  });

  test('half lap shows partial progress', () {
    final c = make(limit: 10).copyWith(count: 5);
    expect(c.lapCount, 5);
    expect(c.progress, 0.5);
  });

  test('finished lap shows full ring', () {
    final c = make().copyWith(count: 33);
    expect(c.laps, 1);
    expect(c.lapCount, 33);
    expect(c.progress, 1.0);
  });

  test('counting continues past the limit into the next lap', () {
    final c = make().copyWith(count: 34);
    expect(c.laps, 1);
    expect(c.lapCount, 1);
    final d = make().copyWith(count: 70);
    expect(d.laps, 2);
    expect(d.lapCount, 4);
  });

  test('no limit means no laps and no ring progress', () {
    final c = make(limit: 0).copyWith(count: 500);
    expect(c.hasLimit, false);
    expect(c.laps, 0);
    expect(c.progress, 0.0);
    expect(c.lapCount, 500);
  });

  test('JSON round trip keeps the data', () {
    final c = make().copyWith(count: 12, totalCount: 90, resets: 2);
    final back = CounterModel.fromJson(c.toJson());
    expect(back.id, c.id);
    expect(back.count, 12);
    expect(back.totalCount, 90);
    expect(back.resets, 2);
    expect(back.lapLimit, 33);
  });

  test('elapsed time is measured from the timer start', () {
    final c = make();
    final later = DateTime.fromMillisecondsSinceEpoch(c.timerStartMs)
        .add(const Duration(seconds: 75));
    expect(c.elapsedAt(later), const Duration(seconds: 75));
  });
}
