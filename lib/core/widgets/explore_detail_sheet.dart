import 'package:quran_offline/core/widgets/app_icons.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/core/database/database.dart' show Verse;
import 'package:quran_offline/core/models/dua_entry.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/translation_cleaner.dart';
import 'package:quran_offline/core/widgets/app_surface.dart';
import 'package:quran_offline/core/widgets/surah_name_glyph.dart';
import 'package:quran_offline/core/explore/explore_favorite.dart';
import 'package:quran_offline/core/providers/explore_favorites_provider.dart';
import 'package:quran_offline/core/widgets/quran_arabic_text.dart';
import 'package:quran_offline/core/utils/verse_translation.dart';
import 'package:quran_offline/features/dua/open_explore_favorite.dart'
    show ExploreFavoritesPage;

void openReaderFromAyahRef(WidgetRef ref, DuaAyahRef ayahRef) {
  ref.read(readerSourceProvider.notifier).state =
      SurahSource(ayahRef.surah, targetAyahNo: ayahRef.from);
  ref.read(targetAyahProvider.notifier).state = ayahRef.from;
}

void openReaderFromAyahRefs(WidgetRef ref, List<DuaAyahRef> ayahRefs) {
  openReaderFromAyahRef(ref, ayahRefs.first);
}

String exploreAyahRefPickerLabel(
  DuaAyahRef ayahRef,
  String lang,
  List<SurahInfo> surahNames,
) {
  String? surahName;
  for (final s in surahNames) {
    if (s.id == ayahRef.surah) {
      surahName = s.englishName;
      break;
    }
  }
  final qs = AppLocalizations.formatDuaAyahRef(
    ayahRef.surah,
    ayahRef.from,
    ayahRef.to,
    lang,
  );
  if (surahName == null || surahName.isEmpty) {
    return qs;
  }
  return '$surahName · $qs';
}

Future<DuaAyahRef?> showExploreAyahRefPicker({
  required BuildContext context,
  required String lang,
  required List<DuaAyahRef> ayahRefs,
  required List<SurahInfo> surahNames,
}) {
  return showModalBottomSheet<DuaAyahRef>(
    context: context,
    showDragHandle: true,
    builder: (pickerContext) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Text(
                AppLocalizations.getExploreChooseAyah(lang),
                style: Theme.of(pickerContext).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppGroupedCard(
                children: [
                  for (final ayahRef in ayahRefs)
                    ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      title: Text(
                        exploreAyahRefPickerLabel(ayahRef, lang, surahNames),
                      ),
                      onTap: () => Navigator.pop(pickerContext, ayahRef),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      );
    },
  );
}

Future<void> showExploreDetailSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String lang,
  required LocalizedText title,
  required LocalizedText summary,
  required List<DuaAyahRef> ayahRefs,
  required void Function(DuaAyahRef ayahRef) onOpenReader,
  LocalizedText? sectionNote,
  String? sectionHeading,
  String? headerArabic,
  ExploreFavoriteKind? favoriteKind,
  String? favoriteId,
}) async {
  final db = ref.read(databaseProvider);
  final preloadedVerses = <String, List<Verse>>{};
  for (final ayahRef in ayahRefs) {
    preloadedVerses[ayahRef.rangeKey()] = await db.getVersesByRange(
      ayahRef.surah,
      ayahRef.from,
      ayahRef.to,
    );
  }
  if (!context.mounted) return;

  // Avoid a flash overflow when opening from search with the IME still up.
  FocusManager.instance.primaryFocus?.unfocus();

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) {
      final media = MediaQuery.of(sheetContext);
      // Usable height after keyboard + safe area — not full screen.
      final availableHeight =
          media.size.height - media.viewInsets.bottom - media.padding.vertical;
      final maxSheetHeight =
          (availableHeight * 0.88).clamp(160.0, media.size.height);
      return Padding(
        padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
        child: ExploreDetailSheet(
          maxBodyHeight: (maxSheetHeight - 88).clamp(80.0, maxSheetHeight),
          title: title,
          summary: summary,
          sectionNote: sectionNote,
          sectionHeading: sectionHeading,
          headerArabic: headerArabic,
          favoriteKind: favoriteKind,
          favoriteId: favoriteId,
          ayahRefs: ayahRefs,
          preloadedVerses: preloadedVerses,
          lang: lang,
          onOpenReader: (ayahRef) {
            Navigator.pop(sheetContext);
            onOpenReader(ayahRef);
          },
        ),
      );
    },
  );
}

class ExploreDetailSheet extends ConsumerWidget {
  const ExploreDetailSheet({
    super.key,
    required this.title,
    required this.summary,
    required this.ayahRefs,
    required this.lang,
    required this.onOpenReader,
    this.maxBodyHeight,
    this.preloadedVerses = const {},
    this.sectionNote,
    this.sectionHeading,
    this.headerArabic,
    this.favoriteKind,
    this.favoriteId,
  });

  final LocalizedText title;
  final LocalizedText summary;
  final LocalizedText? sectionNote;
  final String? sectionHeading;
  final List<DuaAyahRef> ayahRefs;
  final Map<String, List<Verse>> preloadedVerses;
  final String lang;
  final void Function(DuaAyahRef ayahRef) onOpenReader;
  final double? maxBodyHeight;
  final String? headerArabic;
  final ExploreFavoriteKind? favoriteKind;
  final String? favoriteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);
    final surahNames = ref.watch(surahNamesProvider).valueOrNull ?? [];
    final headerArabicText = headerArabic;
    final headerArabicSize = settings.arabicFontSize * 1.25;

    // shrinkWrap so the sheet hugs content; ConstrainedBox caps tall content.
    final body = ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                title.forLanguage(lang),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                      height: 1.2,
                    ),
              ),
            ),
            if (headerArabicText != null) ...[
              const SizedBox(width: 12),
              SizedBox(
                width: 96,
                height: 48,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    alignment: Alignment.centerRight,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        headerArabicText,
                        style: QuranArabicText.arabicDisplayStyle(
                          fontSize: headerArabicSize,
                          color: colorScheme.onSurface,
                          height: 1.45,
                        ).copyWith(fontWeight: FontWeight.w600),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(width: 8),
            _FavoriteButton(
              kind: favoriteKind,
              id: favoriteId,
              lang: lang,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          summary.forLanguage(lang),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 15,
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
        ),
        if (sectionNote != null && sectionHeading != null) ...[
          const SizedBox(height: 16),
          Text(
            sectionHeading!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            sectionNote!.forLanguage(lang),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 15,
                  color: colorScheme.onSurfaceVariant,
                  height: 1.45,
                ),
          ),
        ],
        const SizedBox(height: 18),
        // Each passage is a flat card on the sheet canvas.
        for (final ayahRef in ayahRefs)
          if (preloadedVerses[ayahRef.rangeKey()] != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 4),
                child: ExploreAyahBlock(
                  ayahRef: ayahRef,
                  lang: lang,
                  surahNames: surahNames,
                  verses: preloadedVerses[ayahRef.rangeKey()],
                ),
              ),
            ),
      ],
    );

    return _ExploreSheetShell(
      child: Material(
        color: colorScheme.canvas,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.sheetRadius),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: 36,
                height: 5,
                decoration: BoxDecoration(
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            if (maxBodyHeight != null)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxBodyHeight!),
                child: body,
              )
            else
              body,
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: ayahRefs.isEmpty
                        ? null
                        : () async {
                            if (ayahRefs.length == 1) {
                              onOpenReader(ayahRefs.first);
                              return;
                            }
                            final picked = await showExploreAyahRefPicker(
                              context: context,
                              lang: lang,
                              ayahRefs: ayahRefs,
                              surahNames: surahNames,
                            );
                            if (picked != null) {
                              onOpenReader(picked);
                            }
                          },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                    icon: const AppIcon(AppIcons.book),
                    label: Text(AppLocalizations.getDuaOpenInReader(lang)),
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

String? exploreVerseTranslation(Verse verse, String translationLang) {
  final raw = VerseTranslation.of(verse, translationLang);
  return raw != null ? TranslationCleaner.clean(raw) : null;
}

class ExploreAyahBlock extends ConsumerWidget {
  const ExploreAyahBlock({
    super.key,
    required this.ayahRef,
    required this.lang,
    required this.surahNames,
    this.verses,
  });

  final DuaAyahRef ayahRef;
  final String lang;
  final List<SurahInfo> surahNames;
  final List<Verse>? verses;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final refLabel = AppLocalizations.formatDuaAyahRef(
      ayahRef.surah,
      ayahRef.from,
      ayahRef.to,
      lang,
    );
    SurahInfo? surahInfo;
    for (final s in surahNames) {
      if (s.id == ayahRef.surah) {
        surahInfo = s;
        break;
      }
    }

    final loadedVerses = verses;
    if (loadedVerses == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (surahInfo != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        surahInfo.englishName,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                  color: colorScheme.onSurface,
                                ),
                      ),
                      if (surahInfo.getMeaning(lang).isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            surahInfo.getMeaning(lang),
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 128,
                  height: 44,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    alignment: Alignment.centerRight,
                    child: SurahNameListGlyph(
                      surahId: surahInfo.id,
                      fontSize: 96,
                    ),
                  ),
                ),
              ],
            )
          else
            Text(
              'Surah ${ayahRef.surah}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          const SizedBox(height: 6),
          Text(
            refLabel,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
          ),
          const SizedBox(height: 14),
          if (loadedVerses.isEmpty)
            Text(
              AppLocalizations.getDuaVerseUnavailable(lang),
              style: Theme.of(context).textTheme.bodyMedium,
            )
          else
            ...loadedVerses.map(
              (v) => ExploreVersePassage(
                verse: v,
                settings: settings,
                showAyahMarker: loadedVerses.length > 1,
                translationLang: settings.language,
              ),
            ),
        ],
      ),
    );
  }
}

class ExploreVersePassage extends StatelessWidget {
  const ExploreVersePassage({
    super.key,
    required this.verse,
    required this.settings,
    required this.showAyahMarker,
    required this.translationLang,
  });

  final Verse verse;
  final AppSettings settings;
  final bool showAyahMarker;
  final String translationLang;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final translation = exploreVerseTranslation(verse, translationLang);
    final arabicSize = settings.arabicFontSize;
    final translationSize = settings.translationFontSize;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showAyahMarker) ...[
            Text(
              '${verse.surahId}:${verse.ayahNo}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 8),
          ],
          Directionality(
            textDirection: TextDirection.rtl,
            child: Align(
              alignment: Alignment.centerRight,
              child: QuranArabicText(
                arabic: verse.arabic,
                fontSize: arabicSize,
                defaultColor: colorScheme.onSurface,
                height: 1.75,
              ),
            ),
          ),
          if (translation != null) ...[
            const SizedBox(height: 12),
            VerseTranslation.wrap(
              translationLang,
              SelectableText(
                translation,
                style: VerseTranslation.style(
                  translationLang,
                  TextStyle(
                    fontSize: translationSize,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.55,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SheetNotice {
  const _SheetNotice({
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;
}

class _SheetNoticeHost extends InheritedWidget {
  const _SheetNoticeHost({
    required this.show,
    required super.child,
  });

  final void Function(_SheetNotice notice) show;

  static _SheetNoticeHost of(BuildContext context) {
    final host = context.dependOnInheritedWidgetOfExactType<_SheetNoticeHost>();
    assert(host != null, 'Favorite notice host is missing');
    return host!;
  }

  @override
  bool updateShouldNotify(_SheetNoticeHost oldWidget) => show != oldWidget.show;
}

class _ExploreSheetShell extends StatefulWidget {
  const _ExploreSheetShell({required this.child});

  final Widget child;

  @override
  State<_ExploreSheetShell> createState() => _ExploreSheetShellState();
}

class _ExploreSheetShellState extends State<_ExploreSheetShell> {
  _SheetNotice? _notice;
  Timer? _hideTimer;

  void _show(_SheetNotice notice) {
    _hideTimer?.cancel();
    setState(() => _notice = notice);
    _hideTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _notice = null);
    });
  }

  void _dismiss() {
    _hideTimer?.cancel();
    if (_notice != null) setState(() => _notice = null);
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notice = _notice;
    return _SheetNoticeHost(
      show: _show,
      child: Stack(
        children: [
          widget.child,
          if (notice != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _SheetNoticeBar(
                notice: notice,
                onDismiss: _dismiss,
              ),
            ),
        ],
      ),
    );
  }
}

class _SheetNoticeBar extends StatelessWidget {
  const _SheetNoticeBar({
    required this.notice,
    required this.onDismiss,
  });

  final _SheetNotice notice;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.inverseSurface,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
        child: Row(
          children: [
            Expanded(
              child: Text(
                notice.message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onInverseSurface,
                    ),
              ),
            ),
            TextButton(
              onPressed: () {
                onDismiss();
                notice.onAction();
              },
              child: Text(
                notice.actionLabel,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: colorScheme.inversePrimary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteButton extends ConsumerWidget {
  const _FavoriteButton({
    required this.kind,
    required this.id,
    required this.lang,
  });

  final ExploreFavoriteKind? kind;
  final String? id;
  final String lang;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteKind = kind;
    final favoriteId = id;
    if (favoriteKind == null || favoriteId == null || favoriteId.isEmpty) {
      return const SizedBox(width: 48);
    }
    final marked = ref.watch(exploreFavoritesProvider).any(
          (item) => item.kind == favoriteKind && item.id == favoriteId,
        );
    final colorScheme = Theme.of(context).colorScheme;
    final label = marked
        ? AppLocalizations.getExploreFavoritesSavedPill(lang)
        : AppLocalizations.getExploreFavoritesSavePill(lang);
    final pillForeground =
        marked ? colorScheme.onPrimaryContainer : colorScheme.onTint;
    return Material(
      color: marked ? colorScheme.primaryContainer : colorScheme.tint,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () {
          final wasMarked = marked;
          ExploreFavorite? existing;
          for (final item in ref.read(exploreFavoritesProvider)) {
            if (item.kind == favoriteKind && item.id == favoriteId) {
              existing = item;
            }
          }
          final removed = existing;
          unawaited(ref.read(exploreFavoritesProvider.notifier).toggle(
                favoriteKind,
                favoriteId,
              ));
          final host = _SheetNoticeHost.of(context);
          if (wasMarked && removed != null) {
            host.show(
              _SheetNotice(
                message: AppLocalizations.getExploreFavoritesRemoved(lang),
                actionLabel: AppLocalizations.getExploreFavoritesUndo(lang),
                onAction: () {
                  unawaited(ref.read(exploreFavoritesProvider.notifier).restore(removed));
                },
              ),
            );
            return;
          }
          host.show(
            _SheetNotice(
              message: AppLocalizations.getExploreFavoritesSaved(lang),
              actionLabel: AppLocalizations.getExploreFavoritesView(lang),
              onAction: () {
                final navigator = Navigator.of(context);
                navigator.pop();
                navigator.push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ExploreFavoritesPage(),
                  ),
                );
              },
            ),
          );
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                marked ? AppIcons.heartFilled : AppIcons.heart,
                size: 18,
                color: pillForeground,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: pillForeground,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
