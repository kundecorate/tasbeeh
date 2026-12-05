// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get counters => 'کاؤنٹرز';

  @override
  String get addCounter => 'کاؤنٹر شامل کریں';

  @override
  String get editCounter => 'کاؤنٹر میں ترمیم';

  @override
  String get selectDhikr => 'ذکر منتخب کریں';

  @override
  String get customDhikr => 'اپنی مرضی';

  @override
  String get counterName => 'کاؤنٹر کا نام';

  @override
  String get lapLimit => 'لیپ کی حد (0 = کوئی حد نہیں)';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get resetCount => 'گنتی ری سیٹ کریں';

  @override
  String get resetTimer => 'ٹائمر ری سیٹ کریں';

  @override
  String get resetAll => 'سب ری سیٹ کریں';

  @override
  String get total => 'کل';

  @override
  String get laps => 'لیپس';

  @override
  String get sessions => 'ری سیٹ';

  @override
  String get unlimited => 'کوئی حد نہیں';

  @override
  String lapCompleted(int lap) {
    return 'لیپ $lap مکمل ہوئی';
  }
}
