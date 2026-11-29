import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/core/audio/playback_actions.dart';
import 'package:quran_offline/core/audio/recitation_primary_action.dart';
import 'package:quran_offline/core/providers/audio_player_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/features/reader/widgets/reader_app_bar.dart';

/// Fixed height so idle "Play surah" and active controls do not resize the header.
const double _surahRecitationBarHeight = 48;

/// Inline recitation controls for the surah header (no separate bottom player).
class SurahRecitationControls extends ConsumerWidget {
  final int surahId;
  final String surahName;
  final int verseCount;

  const SurahRecitationControls({
    super.key,
    required this.surahId,
    required this.surahName,
    required this.verseCount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioPlayerProvider);
    final notifier = ref.read(audioPlayerProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;
    final lang = ref.watch(settingsProvider).appLanguage;

    final isThisSurah = audio.surahId == surahId;
    final showActiveBar = isThisSurah && audio.isActive;
    final isPlaying = isThisSurah && audio.isPlaying;

    if (!showActiveBar) {
      return SizedBox(
        height: _surahRecitationBarHeight,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: () => PlaybackActions.playSurah(
              context,
              ref,
              surahId,
              surahName: surahName,
            ),
            icon: const AppIcon(AppIcons.playFilled, size: 18),
            label: Text(AppLocalizations.getActionTooltip('play_surah', lang)),
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 18),
            ),
          ),
        ),
      );
    }

    final positionLabel = AppLocalizations.formatRecitationPositionLabel(
      language: lang,
      ayahNo: audio.ayahNo,
      verseCount: verseCount,
      isBismillah: audio.isPlayingBismillah,
    );

    return SizedBox(
      height: _surahRecitationBarHeight,
      child: Container(
        padding: const EdgeInsets.only(left: 14, right: 4),
        decoration: BoxDecoration(
          color: colorScheme.tint,
          borderRadius: BorderRadius.circular(_surahRecitationBarHeight / 2),
        ),
        child: Row(
          children: [
            AppIcon(
              isPlaying ? AppIcons.audioWave : AppIcons.pause,
              size: 18,
              color: readerOnTint(colorScheme),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                positionLabel,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              icon: const AppIcon(AppIcons.previous, size: 22),
              tooltip: AppLocalizations.getActionTooltip('previous_ayah', lang),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              onPressed: notifier.previous,
            ),
            IconButton(
              iconSize: 28,
              icon: audio.isLoading
                  ? SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: readerOnTint(colorScheme),
                      ),
                    )
                  : AppIcon(
                      isPlaying ? AppIcons.pause : AppIcons.playFilled,
                      color: readerOnTint(colorScheme),
                    ),
              tooltip: AppLocalizations.getActionTooltip(
                recitationPrimaryAction(isPlaying: isPlaying).tooltipKey,
                lang,
              ),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              onPressed: audio.isLoading
                  ? null
                  : (isPlaying ? notifier.pause : notifier.restart),
            ),
            IconButton(
              icon: const AppIcon(AppIcons.next, size: 22),
              tooltip: AppLocalizations.getActionTooltip('next_ayah', lang),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              onPressed: notifier.next,
            ),
            IconButton(
              icon: AppIcon(AppIcons.close, size: 20, color: colorScheme.onSurfaceVariant),
              tooltip: AppLocalizations.getActionTooltip('stop_recitation', lang),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 36),
              onPressed: notifier.stop,
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact prev / play-pause / next for the mushaf app bar while reciting.
class MushafRecitationAppBarActions extends ConsumerWidget {
  final int pageNo;

  const MushafRecitationAppBarActions({super.key, required this.pageNo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioPlayerProvider);
    if (!audio.isActive) return const SizedBox.shrink();

    final showOnPage = ref.watch(mushafPageShowsRecitationProvider(pageNo));
    if (showOnPage.valueOrNull != true) return const SizedBox.shrink();

    final notifier = ref.read(audioPlayerProvider.notifier);
    final lang = ref.watch(settingsProvider).appLanguage;
    final surahFallback = AppLocalizations.getMenuText('surah', lang);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (audio.ayahNo != null)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Text(
              audio.isPlayingBismillah
                  ? (audio.surahLabel ?? surahFallback)
                  : '${audio.surahLabel ?? surahFallback} :${audio.ayahNo}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        IconButton(
          icon: const AppIcon(AppIcons.previous),
          tooltip: AppLocalizations.getActionTooltip('previous_ayah', lang),
          onPressed: notifier.previous,
        ),
        IconButton(
          icon: AppIcon(
            audio.isPlaying ? AppIcons.pause : AppIcons.playFilled,
          ),
          tooltip: AppLocalizations.getActionTooltip(
            recitationPrimaryAction(isPlaying: audio.isPlaying).tooltipKey,
            lang,
          ),
          onPressed: audio.isLoading
              ? null
              : (audio.isPlaying ? notifier.pause : notifier.restart),
        ),
        IconButton(
          icon: const AppIcon(AppIcons.next),
          tooltip: AppLocalizations.getActionTooltip('next_ayah', lang),
          onPressed: notifier.next,
        ),
        IconButton(
          icon: const AppIcon(AppIcons.close),
          tooltip: AppLocalizations.getActionTooltip('stop', lang),
          onPressed: notifier.stop,
        ),
      ],
    );
  }
}
