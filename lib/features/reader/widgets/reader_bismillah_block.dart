import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:quran_offline/features/reader/widgets/reader_app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/audio/playback_actions.dart';
import 'package:quran_offline/core/providers/audio_player_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/bismillah.dart';
import 'package:quran_offline/core/utils/quran_script_text.dart';
import 'package:quran_offline/core/widgets/quran_arabic_text.dart';
import 'package:quran_offline/core/utils/verse_translation.dart';

/// Bismillah block shown before ayah 1 (surahs other than 1 and 9).
class ReaderBismillahBlock extends ConsumerWidget {
  final int surahId;

  const ReaderBismillahBlock({super.key, required this.surahId});

  void _togglePlay(BuildContext context, WidgetRef ref, AudioPlayerState audio) {
    final notifier = ref.read(audioPlayerProvider.notifier);
    if (audio.surahId == surahId && audio.isPlayingBismillah) {
      if (audio.isPlaying) {
        notifier.pause();
      } else {
        notifier.restart();
      }
      return;
    }
    final surahs = ref.read(surahNamesProvider).valueOrNull;
    final surahName = surahs
        ?.firstWhere(
          (s) => s.id == surahId,
          orElse: () => surahs.first,
        )
        .englishName;
    PlaybackActions.playAyah(
      context,
      ref,
      surahId,
      Bismillah.audioAyahNo,
      surahName: surahName,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final audio = ref.watch(audioPlayerProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final isReciting = audio.surahId == surahId && audio.isPlayingBismillah;
    final isPlayingThis = isReciting && audio.isPlaying;
    final arabic = QuranScriptText.bismillah(settings.quranScript);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isReciting
              ? readerPlayingFill(colorScheme)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppIcon(
                  isReciting
                      ? (isPlayingThis
                          ? AppIcons.audioWave
                          : AppIcons.audioWave)
                      : AppIcons.audioWave,
                  size: 16,
                  color: isReciting
                      ? readerOnTint(colorScheme)
                      : Colors.transparent,
                ),
                IconButton(
                  icon: AppIcon(
                    isPlayingThis
                        ? AppIcons.pause
                        : AppIcons.play,
                    size: 20,
                  ),
                  color: isReciting
                      ? readerOnTint(colorScheme)
                      : colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  tooltip: AppLocalizations.getActionTooltip(
                    'play_bismillah',
                    settings.appLanguage,
                  ),
                  onPressed: () => _togglePlay(context, ref, audio),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Align(
                alignment: Alignment.centerRight,
                child: SelectableText(
                  arabic.text,
                  style: QuranArabicText.arabicDisplayStyle(
                    fontSize: arabic.fontSize(settings.arabicFontSize * 1.1),
                    color: colorScheme.onSurface,
                    height: arabic.lineHeight(1.7),
                    fontFamily: arabic.fontFamily,
                  ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            if (settings.showTransliteration) ...[
              const SizedBox(height: 8),
              SelectableText(
                Bismillah.transliteration,
                style: TextStyle(
                  fontSize: settings.translationFontSize * 0.85,
                  fontStyle: FontStyle.italic,
                  color: colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
            const SizedBox(height: 8),
            VerseTranslation.wrap(
              settings.language,
              SelectableText(
                Bismillah.getTranslation(settings.language),
                style: VerseTranslation.style(
                  settings.language,
                  TextStyle(
                    fontSize: settings.translationFontSize,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
