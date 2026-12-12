import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SurahInfo {
  final int id;
  final String arabicName;
  final String englishName;
  final String englishMeaning;
  final Map<String, String>? localizedMeanings;

  SurahInfo({
    required this.id,
    required this.arabicName,
    required this.englishName,
    required this.englishMeaning,
    this.localizedMeanings,
  });

  /// Get localized meaning based on language code
  /// Falls back to englishMeaning if not found
  String getMeaning(String language) {
    if (localizedMeanings == null) return englishMeaning;
    return localizedMeanings![language] ?? englishMeaning;
  }
}

final surahNamesProvider = FutureProvider<List<SurahInfo>>((ref) async {
  final surahNamesData = await rootBundle.loadString('assets/quran/surah_names/manifest.json');
  final surahNames = jsonDecode(surahNamesData) as Map<String, dynamic>;
  final items = surahNames['items'] as List<dynamic>;

  // Load localized meanings from JSON
  final meaningsData = await rootBundle.loadString('assets/quran/surah_meanings.json');
  final meaningsMap = jsonDecode(meaningsData) as Map<String, dynamic>;

  final englishNames = _getEnglishNames();
  final englishMeanings = _getEnglishMeanings();

  return items.cast<Map<String, dynamic>>().map((item) {
    final id = item['id'] as int;
    final arabicName = item['display'] as String;
    final englishName = englishNames[id] ?? 'Surah $id';
    final englishMeaning = englishMeanings[id] ?? '';
    
    // Get localized meanings for this surah
    final surahMeanings = meaningsMap['$id'] as Map<String, dynamic>?;
    final localizedMeanings = surahMeanings != null
        ? Map<String, String>.from(surahMeanings.map(
            (key, value) => MapEntry(key, _cleanSurahMeaning(value.toString())),
          ))
        : null;

    return SurahInfo(
      id: id,
      arabicName: arabicName,
      englishName: englishName,
      englishMeaning: englishMeaning,
      localizedMeanings: localizedMeanings,
    );
  }).toList();
});

/// Fixes legacy JSON where apostrophes were double-escaped (`Saba\'` -> `Saba'`).
String _cleanSurahMeaning(String text) {
  return text.replaceAll(r"\'", "'");
}

Map<int, String> _getEnglishNames() {
  return {
    1: 'Al-Fatihah',
    2: 'Al-Baqarah',
    3: 'Ali \'Imran',
    4: 'An-Nisa',
    5: 'Al-Ma\'idah',
    6: 'Al-An\'am',
    7: 'Al-A\'raf',
    8: 'Al-Anfal',
    9: 'At-Tawbah',
    10: 'Yunus',
    11: 'Hud',
    12: 'Yusuf',
    13: 'Ar-Ra\'d',
    14: 'Ibrahim',
    15: 'Al-Hijr',
    16: 'An-Nahl',
    17: 'Al-Isra',
    18: 'Al-Kahf',
    19: 'Maryam',
    20: 'Taha',
    21: 'Al-Anbya',
    22: 'Al-Hajj',
    23: 'Al-Mu\'minun',
    24: 'An-Nur',
    25: 'Al-Furqan',
    26: 'Ash-Shu\'ara',
    27: 'An-Naml',
    28: 'Al-Qasas',
    29: 'Al-\'Ankabut',
    30: 'Ar-Rum',
    31: 'Luqman',
    32: 'As-Sajdah',
    33: 'Al-Ahzab',
    34: 'Saba',
    35: 'Fatir',
    36: 'Ya-Sin',
    37: 'As-Saffat',
    38: 'Sad',
    39: 'Az-Zumar',
    40: 'Ghafir',
    41: 'Fussilat',
    42: 'Ash-Shuraa',
    43: 'Az-Zukhruf',
    44: 'Ad-Dukhan',
    45: 'Al-Jathiyah',
    46: 'Al-Ahqaf',
    47: 'Muhammad',
    48: 'Al-Fath',
    49: 'Al-Hujurat',
    50: 'Qaf',
    51: 'Adh-Dhariyat',
    52: 'At-Tur',
    53: 'An-Najm',
    54: 'Al-Qamar',
    55: 'Ar-Rahman',
    56: 'Al-Waqi\'ah',
    57: 'Al-Hadid',
    58: 'Al-Mujadila',
    59: 'Al-Hashr',
    60: 'Al-Mumtahanah',
    61: 'As-Saf',
    62: 'Al-Jumu\'ah',
    63: 'Al-Munafiqun',
    64: 'At-Taghabun',
    65: 'At-Talaq',
    66: 'At-Tahrim',
    67: 'Al-Mulk',
    68: 'Al-Qalam',
    69: 'Al-Haqqah',
    70: 'Al-Ma\'arij',
    71: 'Nuh',
    72: 'Al-Jinn',
    73: 'Al-Muzzammil',
    74: 'Al-Muddaththir',
    75: 'Al-Qiyamah',
    76: 'Al-Insan',
    77: 'Al-Mursalat',
    78: 'An-Naba',
    79: 'An-Nazi\'at',
    80: '\'Abasa',
    81: 'At-Takwir',
    82: 'Al-Infitar',
    83: 'Al-Mutaffifin',
    84: 'Al-Inshiqaq',
    85: 'Al-Buruj',
    86: 'At-Tariq',
    87: 'Al-A\'la',
    88: 'Al-Ghashiyah',
    89: 'Al-Fajr',
    90: 'Al-Balad',
    91: 'Ash-Shams',
    92: 'Al-Layl',
    93: 'Ad-Duhaa',
    94: 'Ash-Sharh',
    95: 'At-Tin',
    96: 'Al-\'Alaq',
    97: 'Al-Qadr',
    98: 'Al-Bayyinah',
    99: 'Az-Zalzalah',
    100: 'Al-\'Adiyat',
    101: 'Al-Qari\'ah',
    102: 'At-Takathur',
    103: 'Al-\'Asr',
    104: 'Al-Humazah',
    105: 'Al-Fil',
    106: 'Quraysh',
    107: 'Al-Ma\'un',
    108: 'Al-Kawthar',
    109: 'Al-Kafirun',
    110: 'An-Nasr',
    111: 'Al-Masad',
    112: 'Al-Ikhlas',
    113: 'Al-Falaq',
    114: 'An-Nas',
  };
}

Map<int, String> _getEnglishMeanings() {
  return {
    1: 'The Opener',
    2: 'The Cow',
    3: 'Family of Imran',
    4: 'The Women',
    5: 'The Table Spread',
    6: 'The Cattle',
    7: 'The Heights',
    8: 'The Spoils of War',
    9: 'The Repentance',
    10: 'Jonah',
    11: 'Hud',
    12: 'Joseph',
    13: 'The Thunder',
    14: 'Abraham',
    15: 'The Rocky Tract',
    16: 'The Bee',
    17: 'The Night Journey',
    18: 'The Cave',
    19: 'Mary',
    20: 'Ta-Ha',
    21: 'The Prophets',
    22: 'The Pilgrimage',
    23: 'The Believers',
    24: 'The Light',
    25: 'The Criterion',
    26: 'The Poets',
    27: 'The Ant',
    28: 'The Stories',
    29: 'The Spider',
    30: 'The Romans',
    31: 'Luqman',
    32: 'The Prostration',
    33: 'The Clans',
    34: 'Sheba',
    35: 'The Originator',
    36: 'Ya-Sin',
    37: 'Those Ranged in Rows',
    38: 'Sad',
    39: 'The Groups',
    40: 'The Forgiver',
    41: 'Explained in Detail',
    42: 'The Consultation',
    43: 'The Gold',
    44: 'The Smoke',
    45: 'The Crouching',
    46: 'The Wind-Curved Sandhills',
    47: 'Muhammad',
    48: 'The Victory',
    49: 'The Rooms',
    50: 'Qaf',
    51: 'The Scatterers',
    52: 'The Mount',
    53: 'The Star',
    54: 'The Moon',
    55: 'The Most Merciful',
    56: 'The Inevitable',
    57: 'The Iron',
    58: 'The Disputation',
    59: 'The Exile',
    60: 'She That Is to Be Examined',
    61: 'The Ranks',
    62: 'Friday',
    63: 'The Hypocrites',
    64: 'The Mutual Disillusion',
    65: 'The Divorce',
    66: 'The Prohibition',
    67: 'The Sovereignty',
    68: 'The Pen',
    69: 'The Inevitable',
    70: 'The Ascending Stairways',
    71: 'Noah',
    72: 'The Jinn',
    73: 'The Enshrouded One',
    74: 'The Cloaked One',
    75: 'The Resurrection',
    76: 'The Human',
    77: 'The Emissaries',
    78: 'The Tidings',
    79: 'Those Who Drag Forth',
    80: 'He Frowned',
    81: 'The Overthrowing',
    82: 'The Cleaving',
    83: 'The Defrauding',
    84: 'The Splitting Open',
    85: 'The Constellations',
    86: 'The Night-Comer',
    87: 'The Most High',
    88: 'The Overwhelming',
    89: 'The Dawn',
    90: 'The City',
    91: 'The Sun',
    92: 'The Night',
    93: 'The Morning Hours',
    94: 'The Relief',
    95: 'The Fig',
    96: 'The Clot',
    97: 'The Power',
    98: 'The Evidence',
    99: 'The Earthquake',
    100: 'The Courser',
    101: 'The Striking Hour',
    102: 'The Rivalry',
    103: 'The Declining Day',
    104: 'The Traducer',
    105: 'The Elephant',
    106: 'Quraysh',
    107: 'The Small Kindnesses',
    108: 'The Abundance',
    109: 'The Disbelievers',
    110: 'The Help',
    111: 'The Palm Fibre',
    112: 'The Sincerity',
    113: 'The Daybreak',
    114: 'The Mankind',
  };
}

