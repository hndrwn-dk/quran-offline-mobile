import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:quran_offline/core/mushaf/qo_widgets_binding.dart';
import 'package:quran_offline/core/notifications/weekly_reminder_service.dart';
import 'package:quran_offline/core/utils/font_licenses.dart';
import 'package:quran_offline/core/widgets/home_widget_keys.dart';
import 'package:quran_offline/core/widgets/home_widget_sync.dart';
import 'package:quran_offline/app/app.dart';

Future<void> main() async {
  QoWidgetsBinding.ensureInitialized();
  registerFontLicenses();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  try {
    await JustAudioBackground.init(
      androidNotificationChannelId: 'com.tursinalabs.quranoffline.audio',
      androidNotificationChannelName: 'Quran Recitation',
      androidNotificationOngoing: true,
    );
  } catch (e) {
    // Audio background service failed to initialise; the app should still run.
    // Recitation playback may fall back to foreground-only behaviour.
    debugPrint('JustAudioBackground.init failed: $e');
  }
  try {
    await WeeklyReminderService.instance.initialize();
  } catch (e) {
    debugPrint('WeeklyReminderService.initialize failed: $e');
  }
  try {
    await HomeWidget.setAppGroupId(HomeWidgetKeys.appGroupId);
    await HomeWidget.registerInteractivityCallback(homeWidgetBackgroundCallback);
  } catch (e) {
    debugPrint('HomeWidget.setAppGroupId failed: $e');
  }
  runApp(
    const ProviderScope(
      child: QuranOfflineApp(),
    ),
  );
}
