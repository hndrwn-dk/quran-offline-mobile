import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/last_read_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Android's ReadingPosition.kt reads these preferences without Flutter.
/// Renaming a key or changing its meaning must fail here first.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('native code reads these exact keys', () async {
    SharedPreferences.setMockInitialValues({});
    final notifier = LastReadNotifier();
    final prefs = await SharedPreferences.getInstance();

    await notifier.saveLastRead(const PageSource(26), ayahNo: 170, surahId: 2);
    expect(prefs.getString('last_read_position_type'), 'page');
    expect(prefs.getInt('last_read_position_id'), 26);
    expect(prefs.getInt('last_read_position_ayahNo'), 170);
    expect(prefs.getInt('last_read_position_surahId'), 2);

    await notifier.saveLastRead(const SurahSource(2), ayahNo: 142);
    expect(prefs.getString('last_read_position_type'), 'surah');
    expect(prefs.getInt('last_read_position_id'), 2);
    expect(prefs.getInt('last_read_position_ayahNo'), 142);

    await notifier.saveLastRead(const JuzSource(2), ayahNo: 200, surahId: 2);
    expect(prefs.getString('last_read_position_type'), 'juz');
    expect(prefs.getInt('last_read_position_id'), 2);
    expect(prefs.getInt('last_read_position_surahId'), 2);

    // The surah goes in _id and the juz in _surahId.
    await notifier.saveLastRead(const SurahInJuzSource(2, 3), ayahNo: 5);
    expect(prefs.getString('last_read_position_type'), 'surah_in_juz');
    expect(prefs.getInt('last_read_position_id'), 3);
    expect(prefs.getInt('last_read_position_surahId'), 2);
  });
}
