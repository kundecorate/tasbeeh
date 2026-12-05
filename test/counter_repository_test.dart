import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasbeeh/data/models/counter_model.dart';
import 'package:tasbeeh/data/repositories/counter_repository.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('first launch gives one default counter', () async {
    final repo = CounterRepository(await SharedPreferences.getInstance());
    final list = repo.load();
    expect(list.length, 1);
    expect(list.first.name, 'Subhanallah');
    expect(list.first.lapLimit, 33);
    expect(list.first.isDefault, true);
  });

  test('saved counters load back', () async {
    final repo = CounterRepository(await SharedPreferences.getInstance());
    final extra = CounterModel.create(name: 'Custom', lapLimit: 100);
    await repo.save([...repo.load(), extra]);
    final loaded = repo.load();
    expect(loaded.length, 2);
    expect(loaded.last.name, 'Custom');
    expect(loaded.last.lapLimit, 100);
  });

  test('corrupted data falls back to the default counter', () async {
    SharedPreferences.setMockInitialValues({'tasbeeh_counters_v1': 'not json'});
    final repo = CounterRepository(await SharedPreferences.getInstance());
    expect(repo.load().length, 1);
  });
}
