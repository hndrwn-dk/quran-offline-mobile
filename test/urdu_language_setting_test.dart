import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/providers/ai_search_provider.dart';
import 'package:quran_offline/core/providers/enhanced_search_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container(Map<String, Object> prefs) async {
  SharedPreferences.setMockInitialValues(prefs);
  final container = ProviderContainer();
  container.read(settingsProvider);
  // Let _loadSettings finish.
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('choosing Urdu switches the translation and the menus', () async {
    final container =
        await _container({'language': 'id', 'appLanguage': 'id'});
    addTearDown(container.dispose);

    await container.read(settingsProvider.notifier).updateLocale('ur');
    final settings = container.read(settingsProvider);
    expect(settings.language, 'ur');
    expect(settings.appLanguage, 'ur');

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('language'), 'ur');
    expect(prefs.getString('appLanguage'), 'ur');
  });

  test('Urdu with a saved Indonesian menu loads with Urdu menus', () async {
    final container =
        await _container({'language': 'ur', 'appLanguage': 'id'});
    addTearDown(container.dispose);

    final settings = container.read(settingsProvider);
    expect(settings.appLanguage, 'ur');
  });

  test('a second pick made while the first is saving keeps the first menu',
      () async {
    final container =
        await _container({'language': 'en', 'appLanguage': 'en'});
    addTearDown(container.dispose);

    final notifier = container.read(settingsProvider.notifier);
    // 'xx' stands for a translation-only language (outside uiLanguages).
    final first = notifier.updateLocale('id');
    final second = notifier.updateLocale('xx');
    await Future.wait([first, second]);

    final settings = container.read(settingsProvider);
    expect(settings.language, 'xx');
    expect(settings.appLanguage, 'id');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('appLanguage'), 'id');
  });

  test('choosing a menu language still sets both', () async {
    final container =
        await _container({'language': 'ur', 'appLanguage': 'id'});
    addTearDown(container.dispose);

    await container.read(settingsProvider.notifier).updateLocale('ja');
    final settings = container.read(settingsProvider);
    expect(settings.language, 'ja');
    expect(settings.appLanguage, 'ja');
  });

  test('an unknown stored menu language loads as English', () async {
    final container =
        await _container({'language': 'en', 'appLanguage': 'fr'});
    addTearDown(container.dispose);

    final settings = container.read(settingsProvider);
    expect(settings.appLanguage, 'en');
  });

  test('search also looks in the menu language when it differs',
      () {
    expect(
      searchTranslationLanguages(AppSettings(language: 'ur', appLanguage: 'id')),
      ['ur', 'id'],
    );
    expect(
      searchTranslationLanguages(AppSettings(language: 'id', appLanguage: 'id')),
      ['id'],
    );
  });

  test('AI search uses the translation language when it has menus', () {
    expect(
      aiSearchLanguageFor(AppSettings(language: 'ur', appLanguage: 'ur')),
      'ur',
    );
    expect(
      aiSearchLanguageFor(AppSettings(language: 'en', appLanguage: 'en')),
      'en',
    );
  });
}
