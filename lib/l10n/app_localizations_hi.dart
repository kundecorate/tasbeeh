// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get counters => 'काउंटर';

  @override
  String get addCounter => 'काउंटर जोड़ें';

  @override
  String get editCounter => 'काउंटर संपादित करें';

  @override
  String get selectDhikr => 'ज़िक्र चुनें';

  @override
  String get customDhikr => 'अपना';

  @override
  String get counterName => 'काउंटर का नाम';

  @override
  String get lapLimit => 'लैप सीमा (0 = कोई सीमा नहीं)';

  @override
  String get save => 'सहेजें';

  @override
  String get resetCount => 'गिनती रीसेट करें';

  @override
  String get resetTimer => 'टाइमर रीसेट करें';

  @override
  String get resetAll => 'सब रीसेट करें';

  @override
  String get total => 'कुल';

  @override
  String get laps => 'लैप';

  @override
  String get sessions => 'रीसेट';

  @override
  String get unlimited => 'कोई सीमा नहीं';

  @override
  String lapCompleted(int lap) {
    return 'लैप $lap पूरी हुई';
  }
}
