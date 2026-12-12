import 'dart:async';
import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/highlights_provider.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/translation_cleaner.dart';
import 'package:quran_offline/core/widgets/app_search_field.dart';
import 'package:quran_offline/features/library/widgets/library_empty_state.dart';
import 'package:quran_offline/features/library/widgets/library_item_card.dart';
import 'package:quran_offline/features/reader/reader_screen.dart';
import 'package:quran_offline/features/reader/widgets/highlight_color_picker.dart';
import 'package:quran_offline/core/utils/verse_translation.dart';

class HighlightsScreen extends ConsumerStatefulWidget {
  const HighlightsScreen({super.key});

  @override
  ConsumerState<HighlightsScreen> createState() => _HighlightsScreenState();
}

class _HighlightsScreenState extends ConsumerState<HighlightsScreen> {
  int? _filterColor;

  @override
  Widget build(BuildContext context) {
    ref.watch(highlightRefreshProvider);
    final highlightsAsync = ref.watch(highlightsProvider);
    final surahsAsync = ref.watch(surahNamesProvider);
    final settings = ref.watch(settingsProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        // Color filter chips with info icon (no search button - use global search in AppBar)
        Padding(
            padding: const EdgeInsets.fromLTRB(
              kAppContentHorizontalInset,
              8,
              kAppContentHorizontalInset,
              8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildColorChip(
                          context,
                          null,
                          'All',
                          colorScheme,
                          _filterColor == null,
                          () => setState(() => _filterColor = null),
                        ),
                        const SizedBox(width: 8),
                        ...highlightColors.map((colorValue) {
                          final color = Color(colorValue);
                          final isSelected = _filterColor != null &&
                              highlightColorsMatch(_filterColor!, colorValue);
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: _buildColorChip(
                              context,
                              color,
                              null,
                              colorScheme,
                              isSelected,
                              () => setState(() => _filterColor = isSelected ? null : colorValue),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: AppIcon(AppIcons.info, size: 20, color: colorScheme.onSurfaceVariant),
                  tooltip: AppLocalizations.getActionTooltip(
                    'highlight_color_guide',
                    settings.appLanguage,
                  ),
                  onPressed: () => _showHighlightGuide(context, settings),
                ),
              ],
            ),
          ),
        // Highlights list
        Expanded(
          child: highlightsAsync.when(
            data: (highlights) {
              return surahsAsync.when(
                data: (surahs) {
                  // Filter by color only (no search filtering in tab view)
                  var filtered = highlights.where((highlight) {
                    if (_filterColor != null &&
                        !highlightColorsMatch(highlight.color, _filterColor!)) {
                      return false;
                    }
                    return true;
                  }).toList();
                  
                  // Sort by surah, then ayah
                  filtered.sort((a, b) {
                    if (a.surahId != b.surahId) {
                      return a.surahId.compareTo(b.surahId);
                    }
                    return a.ayahNo.compareTo(b.ayahNo);
                  });

                  if (filtered.isEmpty) {
                    return LibraryEmptyState(
                      message: highlights.isEmpty
                          ? AppLocalizations.getSubtitleText(
                              'highlights_empty',
                              settings.appLanguage,
                            )
                          : AppLocalizations.getSubtitleText(
                              'highlights_no_results',
                              settings.appLanguage,
                            ),
                      icon: AppIcons.highlight,
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      kAppContentHorizontalInset,
                      0,
                      kAppContentHorizontalInset,
                      24,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final highlight = filtered[index];
                      final surahInfo = surahs.firstWhere(
                        (s) => s.id == highlight.surahId,
                        orElse: () => SurahInfo(
                          id: highlight.surahId,
                          arabicName: '',
                          englishName: 'Surah ${highlight.surahId}',
                          englishMeaning: '',
                        ),
                      );
                      final highlightColor =
                          highlightDisplayColor(highlight.color);

                      return FutureBuilder<Verse?>(
                        future: ref
                            .read(databaseProvider)
                            .getVerse(highlight.surahId, highlight.ayahNo),
                        builder: (context, verseSnapshot) {
                          final verse = verseSnapshot.data;
                          final arabicText = verse?.arabic ?? '';
                          final translation =
                              _getTranslation(verse, settings.language);

                          return LibraryItemCard(
                            surahId: highlight.surahId,
                            surahName: surahInfo.englishName,
                            ayahNo: highlight.ayahNo,
                            arabicText: arabicText,
                            translation: translation,
                            translationLanguage: settings.language,
                            accentColor: highlightColor,
                            marginBottom: index == filtered.length - 1 ? 0 : 8,
                            showChevron: false,
                            trailingAction: IconButton(
                              icon: AppIcon(
                                AppIcons.pencil,
                                color: colorScheme.onSurfaceVariant,
                              ),
                              tooltip: AppLocalizations.getActionTooltip(
                                'change_color',
                                settings.appLanguage,
                              ),
                              onPressed: () {
                                unawaited(showDialog<void>(
                                  context: context,
                                  builder: (context) => HighlightColorPicker(
                                    surahId: highlight.surahId,
                                    ayahNo: highlight.ayahNo,
                                    currentColor: highlight.color,
                                  ),
                                ));
                              },
                            ),
                            onTap: () {
                              ref.read(readerSourceProvider.notifier).state =
                                  SurahSource(
                                highlight.surahId,
                                targetAyahNo: highlight.ayahNo,
                              );
                              ref.read(targetAyahProvider.notifier).state =
                                  highlight.ayahNo;
                              Navigator.push<void>(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (context) => const ReaderScreen(),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text('Error: $error')),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text('Error: $error'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorChip(
    BuildContext context,
    Color? color,
    String? label,
    ColorScheme colorScheme,
    bool isSelected,
    VoidCallback onTap,
  ) {
    AppIconData? icon;
    if (color != null) {
      icon = getHighlightIcon(color.toARGB32());
    }

    // Flat chips: "All" fills with primary when selected; a color chip keeps
    // its swatch and gets a soft fill plus a ring of its own color.
    final Color chipBackgroundColor;
    final Color labelColor;
    if (color != null) {
      chipBackgroundColor =
          isSelected ? color.withValues(alpha: 0.22) : colorScheme.card;
      labelColor = colorScheme.onSurface;
    } else {
      chipBackgroundColor = isSelected ? colorScheme.primary : colorScheme.card;
      labelColor = isSelected ? colorScheme.onPrimary : colorScheme.onSurface;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: chipBackgroundColor,
          borderRadius: BorderRadius.circular(18),
          border: color != null && isSelected
              ? Border.all(color: color, width: 1.5)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (color != null) ...[
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: AppIcon(
                  icon!,
                  size: 12,
                  color: _getContrastColor(color),
                ),
              ),
              if (label != null) const SizedBox(width: 6),
            ],
            if (label != null)
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: labelColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getContrastColor(Color color) {
    // Calculate relative luminance
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  void _showHighlightGuide(BuildContext context, AppSettings settings) {
    final appLanguage = settings.appLanguage;
    final colorScheme = Theme.of(context).colorScheme;
    
    unawaited(showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.getSettingsText('highlight_guide_title', appLanguage)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.getSettingsText('highlight_guide_intro', appLanguage),
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              ...highlightColors.map((colorValue) {
                final color = Color(colorValue);
                final icon = getHighlightIcon(colorValue);
                return _buildHighlightRuleItem(
                  context,
                  _getHighlightColorName(colorValue, appLanguage),
                  _getHighlightColorDescription(colorValue, appLanguage),
                  color,
                  icon,
                );
              }),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.getSettingsText('highlight_guide_closing', appLanguage),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.getSettingsText('highlight_guide_got_it', appLanguage)),
          ),
        ],
      ),
    ));
  }

  Widget _buildHighlightRuleItem(
    BuildContext context,
    String name,
    String description,
    Color color,
    AppIconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: AppIcon(
              icon,
              size: 18,
              color: _getContrastColor(color),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getHighlightColorName(int colorValue, String language) {
    final color = Color(colorValue);
    return switch (colorValue) {
      _ when isHighlightYellow(color.value) => AppLocalizations.getSettingsText('highlight_color_yellow', language),
      _ when color == Colors.orange || color.value == Colors.orange.toARGB32() => AppLocalizations.getSettingsText('highlight_color_orange', language),
      _ when color == Colors.pink || color.value == Colors.pink.toARGB32() => AppLocalizations.getSettingsText('highlight_color_pink', language),
      _ when color == Colors.red || color.value == Colors.red.toARGB32() => AppLocalizations.getSettingsText('highlight_color_red', language),
      _ when color == Colors.purple || color.value == Colors.purple.toARGB32() => AppLocalizations.getSettingsText('highlight_color_purple', language),
      _ when color == Colors.blue || color.value == Colors.blue.toARGB32() => AppLocalizations.getSettingsText('highlight_color_blue', language),
      _ when color == Colors.cyan || color.value == Colors.cyan.toARGB32() => AppLocalizations.getSettingsText('highlight_color_cyan', language),
      _ when color == Colors.green || color.value == Colors.green.toARGB32() => AppLocalizations.getSettingsText('highlight_color_green', language),
      _ when color == Colors.teal || color.value == Colors.teal.toARGB32() => AppLocalizations.getSettingsText('highlight_color_teal', language),
      _ => AppLocalizations.getSettingsText('highlight_color_other', language),
    };
  }

  String _getHighlightColorDescription(int colorValue, String language) {
    final color = Color(colorValue);
    return switch (colorValue) {
      _ when isHighlightYellow(color.value) => AppLocalizations.getSettingsText('highlight_color_yellow_desc', language),
      _ when color == Colors.orange || color.value == Colors.orange.toARGB32() => AppLocalizations.getSettingsText('highlight_color_orange_desc', language),
      _ when color == Colors.pink || color.value == Colors.pink.toARGB32() => AppLocalizations.getSettingsText('highlight_color_pink_desc', language),
      _ when color == Colors.red || color.value == Colors.red.toARGB32() => AppLocalizations.getSettingsText('highlight_color_red_desc', language),
      _ when color == Colors.purple || color.value == Colors.purple.toARGB32() => AppLocalizations.getSettingsText('highlight_color_purple_desc', language),
      _ when color == Colors.blue || color.value == Colors.blue.toARGB32() => AppLocalizations.getSettingsText('highlight_color_blue_desc', language),
      _ when color == Colors.cyan || color.value == Colors.cyan.toARGB32() => AppLocalizations.getSettingsText('highlight_color_cyan_desc', language),
      _ when color == Colors.green || color.value == Colors.green.toARGB32() => AppLocalizations.getSettingsText('highlight_color_green_desc', language),
      _ when color == Colors.teal || color.value == Colors.teal.toARGB32() => AppLocalizations.getSettingsText('highlight_color_teal_desc', language),
      _ => AppLocalizations.getSettingsText('highlight_color_other_desc', language),
    };
  }

  String _getTranslation(Verse? verse, String language) {
    if (verse == null) return '';
    final raw = VerseTranslation.orFallback(verse, language);
    return TranslationCleaner.clean(raw);
  }
}

