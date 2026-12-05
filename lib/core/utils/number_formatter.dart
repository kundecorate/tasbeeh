const _arabicIndic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
const _devanagari = ['०', '१', '२', '३', '४', '५', '६', '७', '८', '९'];

/// Arabic-Indic digits for Arabic and Urdu, Devanagari for Hindi,
/// Latin digits otherwise.
String localiseNumber(int n, String languageCode) {
  final List<String>? digits = switch (languageCode) {
    'ar' || 'ur' => _arabicIndic,
    'hi' => _devanagari,
    _ => null,
  };
  if (digits == null) return n.toString();
  return n
      .toString()
      .split('')
      .map((c) => int.tryParse(c) == null ? c : digits[int.parse(c)])
      .join();
}

/// 75 -> 01:15, 3700 -> 1:01:40
String formatElapsed(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}
