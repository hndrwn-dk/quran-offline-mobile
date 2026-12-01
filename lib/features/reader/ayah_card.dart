import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/widgets/app_surface.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/audio/playback_actions.dart';
import 'package:quran_offline/core/providers/audio_player_provider.dart';
import 'package:quran_offline/core/models/bookmark_open_context.dart';
import 'package:quran_offline/core/providers/bookmark_provider.dart';
import 'package:quran_offline/core/providers/highlights_provider.dart';
import 'package:quran_offline/core/providers/notes_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/providers/transliteration_provider.dart';
import 'package:quran_offline/core/ai_search/ai_search_config.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/features/reader/widgets/related_content_sheet.dart';
import 'package:quran_offline/core/utils/translation_cleaner.dart';
import 'package:quran_offline/core/widgets/quran_arabic_text.dart';
import 'package:quran_offline/core/share/verse_share.dart';
import 'package:quran_offline/core/feedback/feedback_context.dart';
import 'package:quran_offline/core/feedback/feedback_type.dart';
import 'package:quran_offline/features/settings/feedback_form_sheet.dart';
import 'package:quran_offline/features/reader/widgets/ayah_tafsir_panel.dart';
import 'package:quran_offline/features/reader/widgets/highlight_color_picker.dart';
import 'package:quran_offline/features/reader/widgets/note_editor_dialog.dart';
import 'package:quran_offline/features/reader/widgets/reader_app_bar.dart';

class AyahCard extends ConsumerStatefulWidget {
  final Verse verse;

  const AyahCard({
    super.key,
    required this.verse,
  });

  @override
  ConsumerState<AyahCard> createState() => _AyahCardState();
}

class _AyahCardState extends ConsumerState<AyahCard> {
  static const double _rowRadius = 20;
  static const BoxConstraints _actionConstraints =
      BoxConstraints(minWidth: 40, minHeight: 44);

  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _checkBookmark();
  }

  Future<void> _checkBookmark() async {
    final bookmarked = await isBookmarked(ref, widget.verse.surahId, widget.verse.ayahNo);
    if (mounted) {
      setState(() {
        _isBookmarked = bookmarked;
      });
    }
  }

  void _togglePlay(AudioPlayerState audio) {
    final notifier = ref.read(audioPlayerProvider.notifier);
    final isCurrentAyah = audio.surahId == widget.verse.surahId &&
        audio.ayahNo == widget.verse.ayahNo;
    if (isCurrentAyah) {
      notifier.toggle();
      return;
    }
    final surahs = ref.read(surahNamesProvider).valueOrNull;
    final surahName = surahs
        ?.firstWhere(
          (s) => s.id == widget.verse.surahId,
          orElse: () => surahs.first,
        )
        .englishName;
    PlaybackActions.playAyah(
      context,
      ref,
      widget.verse.surahId,
      widget.verse.ayahNo,
      surahName: surahName,
    );
  }

  String? _getTranslation(String lang) {
    final rawTranslation = switch (lang) {
      'en' => widget.verse.trEn,
      'id' => widget.verse.trId,
      'zh' => widget.verse.trZh,
      'ja' => widget.verse.trJa,
      _ => widget.verse.trId,
    };
    return rawTranslation != null ? TranslationCleaner.clean(rawTranslation) : null;
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final transliterationAsync = ref.watch(
      ayahTransliterationProvider((
        surahId: widget.verse.surahId,
        ayahNo: widget.verse.ayahNo,
      )),
    );
    final displayTransliteration = transliterationAsync.valueOrNull?.trim() ?? '';
    final translation = _getTranslation(settings.language);
    final colorScheme = Theme.of(context).colorScheme;
    
    // Watch for notes and highlights
    ref.watch(noteRefreshProvider);
    ref.watch(highlightRefreshProvider);
    final noteAsync = ref.watch(noteProvider((surahId: widget.verse.surahId, ayahNo: widget.verse.ayahNo)));
    final highlightAsync = ref.watch(highlightProvider((surahId: widget.verse.surahId, ayahNo: widget.verse.ayahNo)));
    
    final hasNote = noteAsync.valueOrNull != null;
    final highlightColor = highlightAsync.valueOrNull?.color;
    final displayHighlight = highlightColor != null
        ? highlightDisplayColor(highlightColor)
        : null;

    final audio = ref.watch(audioPlayerProvider);
    final isCurrentAyah = audio.surahId == widget.verse.surahId &&
        audio.ayahNo == widget.verse.ayahNo;
    final isPlayingThis = isCurrentAyah && audio.isPlaying;

    final playingAccent = readerOnTint(colorScheme);

    final BoxDecoration? decoration = isCurrentAyah
        ? BoxDecoration(
            color: readerPlayingFill(colorScheme),
            borderRadius: BorderRadius.circular(_rowRadius),
          )
        : displayHighlight != null
            ? BoxDecoration(
                color: displayHighlight.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(_rowRadius),
                border: Border.all(
                  color: displayHighlight.withValues(alpha: 0.3),
                  width: 1,
                ),
              )
            : null;

    return GestureDetector(
      // Opaque so a long-press on the card's empty space opens the sheet
      // too, not only a press on the text.
      behavior: HitTestBehavior.opaque,
      onLongPress: () => _showAyahActions(context, settings, hasNote, highlightColor),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        decoration: decoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${widget.verse.surahId}:${widget.verse.ayahNo}',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: isCurrentAyah
                            ? playingAccent
                            : colorScheme.onSurfaceVariant,
                        fontWeight: isCurrentAyah ? FontWeight.w700 : FontWeight.w600,
                      ),
                    ),
                    if (isCurrentAyah) ...[
                      const SizedBox(width: 8),
                      AppIcon(
                        AppIcons.audioWave,
                        size: 16,
                        color: playingAccent,
                      ),
                    ],
                  ],
                ),
                Transform.translate(
                  offset: const Offset(10, 0),
                  child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: AppIcon(
                        isPlayingThis ? AppIcons.pause : AppIcons.play,
                        size: 20,
                      ),
                      color: isCurrentAyah
                          ? playingAccent
                          : colorScheme.onSurfaceVariant,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: _actionConstraints,
                      onPressed: () => _togglePlay(audio),
                    ),
                    IconButton(
                      icon: const AppIcon(
                        AppIcons.highlight,
                        size: 20,
                      ),
                      color: displayHighlight != null
                          ? displayHighlight
                          : colorScheme.onSurfaceVariant,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: _actionConstraints,
                      onPressed: () => _showHighlightPicker(context),
                    ),
                    IconButton(
                      icon: const AppIcon(
                        AppIcons.note,
                        size: 20,
                      ),
                      color: hasNote
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: _actionConstraints,
                      onPressed: () => _showNoteEditor(context, noteAsync.valueOrNull?.note),
                    ),
                    IconButton(
                      icon: const AppIcon(AppIcons.share, size: 20),
                      color: colorScheme.onSurfaceVariant,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: _actionConstraints,
                      onPressed: () => _shareAyah(context, settings),
                    ),
                    IconButton(
                      icon: AppIcon(
                        _isBookmarked ? AppIcons.bookmarkFilled : AppIcons.bookmark,
                        size: 20,
                      ),
                      color: _isBookmarked
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: _actionConstraints,
                      onPressed: () async {
                        await toggleBookmark(
                          ref,
                          widget.verse.surahId,
                          widget.verse.ayahNo,
                          openContext: BookmarkOpenContext.surah,
                        );
                        await _checkBookmark();
                      },
                    ),
                  ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Semantics(
              label: 'Arabic text',
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _buildPlainArabicText(settings, colorScheme),
                ),
              ),
            ),
            if (settings.showTransliteration) ...[
              if (displayTransliteration.isNotEmpty) ...[
                const SizedBox(height: 8),
                SelectableText(
                  displayTransliteration,
                  style: TextStyle(
                  fontSize: settings.translationFontSize * 0.85,
                  fontStyle: FontStyle.italic,
                  color: colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
            ],
            if (settings.showTranslation && translation != null) ...[
              const SizedBox(height: 8),
              SelectableText(
                translation,
                style: TextStyle(
                  fontSize: settings.translationFontSize,
                  color: colorScheme.onSurface,
                  height: 1.5,
                ),
              ),
            ],
            AyahTafsirPanel(
              surahId: widget.verse.surahId,
              ayahNo: widget.verse.ayahNo,
            ),
          ],
        ),
      ),
    );
  }

  void _showAyahActions(BuildContext context, AppSettings settings, bool hasNote, int? highlightColor) {
    final surahs = ref.read(surahNamesProvider).valueOrNull;
    String? surahName;
    if (surahs != null) {
      for (final surah in surahs) {
        if (surah.id == widget.verse.surahId) surahName = surah.englishName;
      }
    }
    final verseRef = '${widget.verse.surahId}:${widget.verse.ayahNo}';
    final sheetLabel = surahName == null ? verseRef : '$surahName $verseRef';
    final highlightDot =
        highlightColor != null ? highlightDisplayColor(highlightColor) : null;
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
              child: Text(
                sheetLabel.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.7,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ),
            AppGroupedCard(
              dividerIndent: 56,
              children: [
            ListTile(
              iconColor: Theme.of(context).colorScheme.primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              horizontalTitleGap: 14,
              leading: AppIcon(
                AppIcons.highlight,
                color: highlightColor != null
                    ? highlightDisplayColor(highlightColor)
                    : null,
              ),
              title: Text(
                AppLocalizations.getAyahActionLabel(
                  highlightColor != null ? 'change_highlight' : 'highlight',
                  settings.appLanguage,
                ),
              ),
              trailing: highlightDot == null
                  ? null
                  : Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: highlightDot,
                        shape: BoxShape.circle,
                      ),
                    ),
              onTap: () {
                Navigator.pop(context);
                _showHighlightPicker(context);
              },
            ),
            ListTile(
              iconColor: Theme.of(context).colorScheme.primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              horizontalTitleGap: 14,
              leading: const AppIcon(AppIcons.note),
              title: Text(
                AppLocalizations.getAyahActionLabel(
                  hasNote ? 'edit_note' : 'add_note',
                  settings.appLanguage,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                final noteAsync = ref.read(noteProvider((surahId: widget.verse.surahId, ayahNo: widget.verse.ayahNo)));
                _showNoteEditor(context, noteAsync.valueOrNull?.note);
              },
            ),
            ListTile(
              iconColor: Theme.of(context).colorScheme.primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              horizontalTitleGap: 14,
              leading: const AppIcon(AppIcons.share),
              title: Text(AppLocalizations.getShareAction(settings.appLanguage)),
              onTap: () {
                Navigator.pop(context);
                _shareAyah(context, settings);
              },
            ),
            ListTile(
              iconColor: Theme.of(context).colorScheme.primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              horizontalTitleGap: 14,
              leading: const AppIcon(AppIcons.flag),
              title: Text(
                AppLocalizations.getSettingsText(
                  'report_problem_action',
                  settings.appLanguage,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                showFeedbackForm(
                  context,
                  type: FeedbackType.bug,
                  language: settings.appLanguage,
                  contextData: FeedbackContext(
                    surahId: widget.verse.surahId,
                    ayahNo: widget.verse.ayahNo,
                    arabicSnippet: widget.verse.arabic,
                  ),
                );
              },
            ),
            ListTile(
              iconColor: Theme.of(context).colorScheme.primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              horizontalTitleGap: 14,
              leading: AppIcon(_isBookmarked ? AppIcons.bookmarkFilled : AppIcons.bookmark),
              title: Text(
                AppLocalizations.getAyahActionLabel(
                  _isBookmarked ? 'remove_bookmark' : 'bookmark',
                  settings.appLanguage,
                ),
              ),
              onTap: () async {
                Navigator.pop(context);
                await toggleBookmark(
                  ref,
                  widget.verse.surahId,
                  widget.verse.ayahNo,
                  openContext: BookmarkOpenContext.surah,
                );
                await _checkBookmark();
              },
            ),
            if (kAiSearchEnabled)
              ListTile(
              iconColor: Theme.of(context).colorScheme.primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              horizontalTitleGap: 14,
                key: const Key('related_content_action'),
                leading: const AppIcon(AppIcons.related),
                title: Text(
                  AppLocalizations.getRelatedContentTitle(settings.appLanguage),
                ),
                onTap: () {
                  Navigator.pop(context);
                  showRelatedContentSheet(
                    context: context,
                    surah: widget.verse.surahId,
                    ayah: widget.verse.ayahNo,
                    lang: settings.appLanguage,
                  );
                },
              ),
              ],
            ),
          ],
          ),
        ),
      ),
    );
  }

  void _showNoteEditor(BuildContext context, String? existingNote) {
    showDialog(
      context: context,
      builder: (context) => NoteEditorDialog(
        surahId: widget.verse.surahId,
        ayahNo: widget.verse.ayahNo,
        existingNote: existingNote,
      ),
    );
  }

  void _showHighlightPicker(BuildContext context) {
    final highlightAsync = ref.read(highlightProvider((surahId: widget.verse.surahId, ayahNo: widget.verse.ayahNo)));
    showDialog(
      context: context,
      builder: (context) => HighlightColorPicker(
        surahId: widget.verse.surahId,
        ayahNo: widget.verse.ayahNo,
        currentColor: highlightAsync.valueOrNull?.color,
      ),
    );
  }

  Widget _buildPlainArabicText(AppSettings settings, ColorScheme colorScheme) {
    return QuranArabicText(
      arabic: widget.verse.arabic,
      fontSize: settings.arabicFontSize * 1.15,
      defaultColor: colorScheme.onSurface,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      height: 1.7,
    );
  }

  Future<void> _shareAyah(BuildContext context, AppSettings settings) async {
    final surahs = ref.read(surahNamesProvider).valueOrNull;
    final surahName = surahs != null
        ? surahs
            .firstWhere(
              (s) => s.id == widget.verse.surahId,
              orElse: () => surahs.first,
            )
            .englishName
        : 'Surah ${widget.verse.surahId}';

    await VerseShare.share(
      context: context,
      ref: ref,
      verse: widget.verse,
      surahName: surahName,
      settings: settings,
    );
  }
}

