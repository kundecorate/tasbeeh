class DhikrEntry {
  const DhikrEntry({
    required this.arabicText,
    required this.transliteration,
    required this.meaning,
    required this.defaultLimit,
  });

  final String arabicText;
  final String transliteration;
  final String meaning;

  /// 0 means no lap limit.
  final int defaultLimit;
}

const kDhikrList = <DhikrEntry>[
  DhikrEntry(
    arabicText: 'سُبْحَانَ اللّٰهِ',
    transliteration: 'Subhanallah',
    meaning: 'Glory be to Allah',
    defaultLimit: 33,
  ),
  DhikrEntry(
    arabicText: 'الْحَمْدُ لِلّٰهِ',
    transliteration: 'Alhamdulillah',
    meaning: 'All praise is due to Allah',
    defaultLimit: 33,
  ),
  DhikrEntry(
    arabicText: 'اللّٰهُ أَكْبَرُ',
    transliteration: 'Allahu Akbar',
    meaning: 'Allah is the Greatest',
    defaultLimit: 34,
  ),
  DhikrEntry(
    arabicText: 'لَا إِلٰهَ إِلَّا اللّٰهُ',
    transliteration: 'La ilaha illallah',
    meaning: 'There is no god but Allah',
    defaultLimit: 100,
  ),
  DhikrEntry(
    arabicText: 'أَسْتَغْفِرُ اللّٰهَ',
    transliteration: 'Astaghfirullah',
    meaning: 'I seek forgiveness from Allah',
    defaultLimit: 100,
  ),
  DhikrEntry(
    arabicText: 'اللّٰهُمَّ صَلِّ عَلَى مُحَمَّدٍ',
    transliteration: 'Salawat',
    meaning: 'O Allah, send blessings upon Muhammad',
    defaultLimit: 100,
  ),
  DhikrEntry(
    arabicText: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللّٰهِ',
    transliteration: 'La hawla wala quwwata illa billah',
    meaning: 'There is no power except with Allah',
    defaultLimit: 0,
  ),
  DhikrEntry(
    arabicText: 'سُبْحَانَ اللّٰهِ وَبِحَمْدِهِ',
    transliteration: 'Subhanallahi wa bihamdih',
    meaning: 'Glory and praise be to Allah',
    defaultLimit: 100,
  ),
  DhikrEntry(
    arabicText: 'سُبْحَانَ اللّٰهِ الْعَظِيمِ',
    transliteration: 'Subhanallahil Azim',
    meaning: 'Glory be to Allah the Almighty',
    defaultLimit: 0,
  ),
];
