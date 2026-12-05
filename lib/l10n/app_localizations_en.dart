// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get counters => 'Counters';

  @override
  String get addCounter => 'Add Counter';

  @override
  String get editCounter => 'Edit Counter';

  @override
  String get selectDhikr => 'SELECT DHIKR';

  @override
  String get customDhikr => 'Custom';

  @override
  String get counterName => 'Counter name';

  @override
  String get lapLimit => 'Lap limit (0 = no limit)';

  @override
  String get save => 'Save';

  @override
  String get resetCount => 'Reset count';

  @override
  String get resetTimer => 'Reset timer';

  @override
  String get resetAll => 'Reset all';

  @override
  String get total => 'Total';

  @override
  String get laps => 'Laps';

  @override
  String get sessions => 'Resets';

  @override
  String get unlimited => 'No limit';

  @override
  String lapCompleted(int lap) {
    return 'Lap $lap completed';
  }
}
