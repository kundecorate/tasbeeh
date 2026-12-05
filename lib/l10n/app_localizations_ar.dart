// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get counters => 'العدادات';

  @override
  String get addCounter => 'إضافة عداد';

  @override
  String get editCounter => 'تعديل العداد';

  @override
  String get selectDhikr => 'اختر الذكر';

  @override
  String get customDhikr => 'مخصص';

  @override
  String get counterName => 'اسم العداد';

  @override
  String get lapLimit => 'حد الجولة (0 = بلا حد)';

  @override
  String get save => 'حفظ';

  @override
  String get resetCount => 'إعادة ضبط العدد';

  @override
  String get resetTimer => 'إعادة ضبط المؤقت';

  @override
  String get resetAll => 'إعادة ضبط الكل';

  @override
  String get total => 'الإجمالي';

  @override
  String get laps => 'الجولات';

  @override
  String get sessions => 'مرات الضبط';

  @override
  String get unlimited => 'بلا حد';

  @override
  String lapCompleted(int lap) {
    return 'اكتملت الجولة $lap';
  }
}
