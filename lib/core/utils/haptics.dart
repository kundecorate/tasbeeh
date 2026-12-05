import 'package:flutter/services.dart';

class TasbeehHaptics {
  TasbeehHaptics._();

  static Future<void> count() => HapticFeedback.lightImpact();

  static Future<void> lapComplete() async {
    await HapticFeedback.heavyImpact();
    await Future<void>.delayed(const Duration(milliseconds: 90));
    await HapticFeedback.heavyImpact();
  }

  static Future<void> reset() => HapticFeedback.mediumImpact();

  static Future<void> selection() => HapticFeedback.selectionClick();
}
