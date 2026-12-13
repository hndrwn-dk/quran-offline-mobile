import 'package:quran_offline/core/widgets/app_icons.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/completed_reading_provider.dart';
import 'package:quran_offline/core/providers/last_read_location_provider.dart';
import 'package:quran_offline/core/providers/last_read_progress_provider.dart';
import 'package:quran_offline/core/providers/last_read_provider.dart';
import 'package:quran_offline/core/providers/last_read_resolve.dart';
import 'package:quran_offline/core/providers/resume_hint_provider.dart';
import 'package:quran_offline/core/reading/continue_card_view.dart';
import 'package:quran_offline/core/reading/open_next_read.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/providers/tab_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/widgets/app_surface.dart';
import 'package:quran_offline/features/read/widgets/mushaf_page_view.dart';
import 'package:quran_offline/features/reader/open_reader_screen.dart';

class LastReadCard extends ConsumerWidget {
  const LastReadCard({super.key, this.forHome = false});

  final bool forHome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A reader pushed over Home saves the last read page on every page turn.
    // While Home is covered, read without subscribing so the hidden card does
    // not rebuild: its new text re-laid out the whole hidden Home (all tabs and
    // lists) twice per turn. ModalRoute.of rebuilds this card when Home is
    // current again, and it then watches (and shows) the latest values.
    final covered = !(ModalRoute.of(context)?.isCurrent ?? true);
    T watch<T>(ProviderListenable<T> provider) =>
        covered ? ref.read(provider) : ref.watch(provider);

    final lastRead = watch(lastReadProvider);
    final settings = watch(settingsProvider);
    final appLanguage = settings.appLanguage;
    final colorScheme = Theme.of(context).colorScheme;
    final surahsAsync = watch(surahNamesProvider);

    if (lastRead == null) {
      if (!forHome) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        child: _HomeLastReadShell(
          onTap: () {
            ref.read(currentTabProvider.notifier).state = AppTab.read;
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HomeContinuePill(
                label: AppLocalizations.getHomeStartPill(appLanguage),
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.getHomeStartReadingTitle(appLanguage),
                style: _homeCardTitleStyle(context),
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.getHomeStartReadingBody(appLanguage),
                style: _homeCardDetailStyle(context),
              ),
              const SizedBox(height: 16),
              Tooltip(
                message: AppLocalizations.getHomeStartButton(appLanguage),
                child: Semantics(
                  button: true,
                  label: AppLocalizations.getHomeStartReadingTitle(appLanguage),
                  child: _HomeCardButton(
                    label: AppLocalizations.getHomeStartButton(appLanguage),
                    onPressed: () {
                      ref.read(currentTabProvider.notifier).state = AppTab.read;
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final location =
        forHome ? watch(lastReadLocationProvider).valueOrNull : null;
    final progressAsync = forHome ? watch(lastReadProgressProvider) : null;
    final completion =
        forHome ? watch(continueCompletionProvider).valueOrNull : null;

    if (!lastReadCardHandlesType(lastRead.type)) {
      return const SizedBox.shrink();
    }

    return surahsAsync.when(
      data: (surahs) {
        String title;
        String subtitle;
        AppIconData icon;
        VoidCallback? onTap;
        VoidCallback? onClear;

        switch (lastRead.type) {
          case 'surah':
            final surah = surahs.firstWhere(
              (s) => s.id == lastRead.id,
              orElse: () => surahs[0],
            );
            title = surah.englishName;
            subtitle = lastRead.ayahNo != null
                ? AppLocalizations.formatMiniPlayerTitle(
                    language: appLanguage,
                    surahLabel: surah.englishName,
                    ayahNo: lastRead.ayahNo,
                    isBismillah: false,
                  )
                : surah.englishName;
            icon = AppIcons.book;
            onTap = () {
              final source =
                  SurahSource(lastRead.id, targetAyahNo: lastRead.ayahNo);
              ref.read(resumeHintProvider.notifier).state = ResumeHint.surah(
                surahId: lastRead.id,
                ayahNo: lastRead.ayahNo ?? 1,
              );
              ref.read(readerSourceProvider.notifier).state = source;
              ref.read(targetAyahProvider.notifier).state = lastRead.ayahNo;
              ref.read(targetSurahIdProvider.notifier).state = null;
              unawaited(openReaderScreen(context, ref));
            };
            break;
          case 'juz':
            title = 'Juz ${lastRead.id}';
            if (lastRead.ayahNo != null && lastRead.surahId != null) {
              final surah = surahs.firstWhere(
                (s) => s.id == lastRead.surahId,
                orElse: () => surahs[0],
              );
              subtitle = AppLocalizations.formatMiniPlayerTitle(
                language: appLanguage,
                surahLabel: surah.englishName,
                ayahNo: lastRead.ayahNo,
                isBismillah: false,
              );
            } else {
              subtitle = lastRead.ayahNo != null
                  ? '${AppLocalizations.getMenuText('juz', appLanguage)} ${lastRead.id}:${lastRead.ayahNo}'
                  : AppLocalizations.getMenuText('juz', appLanguage);
            }
            icon = AppIcons.list;
            onTap = () {
              final source = JuzSource(lastRead.id);
              ref.read(resumeHintProvider.notifier).state = ResumeHint.juz(
                juzNo: lastRead.id,
                surahId: lastRead.surahId,
                ayahNo: lastRead.ayahNo,
              );
              ref.read(readerSourceProvider.notifier).state = source;
              if (lastRead.ayahNo != null) {
                ref.read(targetAyahProvider.notifier).state = lastRead.ayahNo;
              }
              ref.read(targetSurahIdProvider.notifier).state = lastRead.surahId;
              unawaited(openReaderScreen(context, ref));
            };
            break;
          case 'page':
            title = AppLocalizations.getPageText(lastRead.id, appLanguage);
            if (lastRead.ayahNo != null && lastRead.surahId != null) {
              final surah = surahs.firstWhere(
                (s) => s.id == lastRead.surahId,
                orElse: () => surahs[0],
              );
              subtitle = AppLocalizations.formatMiniPlayerTitle(
                language: appLanguage,
                surahLabel: surah.englishName,
                ayahNo: lastRead.ayahNo,
                isBismillah: false,
              );
            } else {
              subtitle = AppLocalizations.getMenuText('mushaf', appLanguage);
            }
            icon = AppIcons.book;
            onTap = () {
              ref.read(resumeHintProvider.notifier).state =
                  ResumeHint.page(pageNo: lastRead.id);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MushafPageView(
                    initialPage: lastRead.id,
                    targetSurahId: lastRead.surahId,
                    targetAyahNo: lastRead.ayahNo,
                  ),
                ),
              );
            };
            break;
          case 'surah_in_juz':
            final surah = surahs.firstWhere(
              (s) => s.id == lastRead.id,
              orElse: () => surahs[0],
            );
            title = surah.englishName;
            subtitle = lastRead.ayahNo != null
                ? AppLocalizations.formatMiniPlayerTitle(
                    language: appLanguage,
                    surahLabel: surah.englishName,
                    ayahNo: lastRead.ayahNo,
                    isBismillah: false,
                  )
                : surah.englishName;
            icon = AppIcons.book;
            onTap = () {
              final source = lastRead.toReaderSource();
              ref.read(resumeHintProvider.notifier).state = null;
              ref.read(readerSourceProvider.notifier).state = source;
              ref.read(targetAyahProvider.notifier).state = lastRead.ayahNo;
              ref.read(targetSurahIdProvider.notifier).state = null;
              unawaited(openReaderScreen(context, ref));
            };
            break;
          default:
            return const SizedBox.shrink();
        }

        onClear = () {
          unawaited(ref.read(lastReadProvider.notifier).clearLastRead());
        };

        if (completion != null) {
          onTap = () {
            unawaited(openNextReadTarget(context, ref, completion));
          };
        }

        if (forHome) {
          final progress = progressAsync?.valueOrNull;
          final surahId = switch (lastRead.type) {
            'surah' || 'surah_in_juz' => lastRead.id,
            'juz' || 'page' => lastRead.surahId ?? location?.surahId,
            _ => null,
          };
          final surah = surahId == null ? null : _surahById(surahs, surahId);
          final nextSurah = completion?.nextSurahId == null
              ? null
              : _surahById(surahs, completion!.nextSurahId!);
          final view = buildContinueCardView(
            language: appLanguage,
            lastRead: lastRead,
            location: location,
            progress: progress,
            surahName: surah?.englishName,
            completion: completion,
            nextSurahName: nextSurah?.englishName,
          );
          final actionLabel = completion == null
              ? AppLocalizations.getContinueOpenLastPage(appLanguage)
              : completion.nextJuzNo != null
                  ? AppLocalizations.formatContinueStartJuz(
                      completion.nextJuzNo!,
                      appLanguage,
                    )
                  : completion.nextPageNo != null
                      ? AppLocalizations.formatContinueStartPage(
                          completion.nextPageNo!,
                          appLanguage,
                        )
                      : AppLocalizations.formatContinueStartSurah(
                          nextSurah?.englishName ??
                              AppLocalizations.getMenuText(
                                'surah',
                                appLanguage,
                              ),
                          appLanguage,
                        );

          return Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: _HomeLastReadShell(
              onTap: onTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _HomeContinuePill(
                              label: AppLocalizations.getHomeContinuePill(
                                appLanguage,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              view.title,
                              style: _homeCardTitleStyle(context),
                            ),
                            if (view.detail.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                view.detail,
                                style: _homeCardDetailStyle(context),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (view.completed) ...[
                        const SizedBox(width: 12),
                        Semantics(
                          key: const ValueKey('continue_progress_semantics'),
                          container: true,
                          label: AppLocalizations.getContinueCompletedLabel(
                            appLanguage,
                          ),
                          excludeSemantics: true,
                          child: const _HomeProgressRing(
                            percent: 100,
                            fraction: 1,
                            completed: true,
                          ),
                        ),
                      ] else if (view.percent != null &&
                          view.fraction != null) ...[
                        const SizedBox(width: 12),
                        Semantics(
                          key: const ValueKey('continue_progress_semantics'),
                          container: true,
                          label:
                              AppLocalizations.formatContinueProgressSemantics(
                            language: appLanguage,
                            scope: view.scope,
                            percent: view.percent!,
                          ),
                          excludeSemantics: true,
                          child: _HomeProgressRing(
                            percent: view.percent!,
                            fraction: view.fraction!,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  _HomeCardButton(label: actionLabel, onPressed: onTap),
                ],
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: AppCard(
            onTap: onTap,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                AppBadge(
                  icon: icon,
                  size: 44,
                  foreground: colorScheme.brightness == Brightness.dark
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.primary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.getLastRead(appLanguage),
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
                      ),
                      if (subtitle.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  icon: const AppIcon(AppIcons.close, size: 20),
                  color: colorScheme.onSurfaceVariant,
                  onPressed: onClear,
                  tooltip:
                      AppLocalizations.getActionTooltip('clear', appLanguage),
                ),
                const SizedBox(width: 8),
                AppIcon(
                  AppIcons.chevronRight,
                  color: colorScheme.primary,
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

TextStyle? _homeCardTitleStyle(BuildContext context) {
  final theme = Theme.of(context);
  return theme.textTheme.titleLarge?.copyWith(
    fontSize: 22,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: theme.colorScheme.onSurface,
  );
}

TextStyle? _homeCardDetailStyle(BuildContext context) {
  final theme = Theme.of(context);
  return theme.textTheme.bodyMedium?.copyWith(
    color: theme.colorScheme.onSurfaceVariant,
    height: 1.4,
  );
}

class _HomeLastReadShell extends StatelessWidget {
  const _HomeLastReadShell({
    required this.child,
    this.onTap,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(onTap: onTap, child: child);
  }
}

/// Eyebrow above the card title ("Lanjutkan", "Mulai baca").
class _HomeContinuePill extends StatelessWidget {
  const _HomeContinuePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
      ),
    );
  }
}

/// Full-width filled action at the bottom of the home card: label + arrow.
class _HomeCardButton extends StatelessWidget {
  const _HomeCardButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        shape: const StadiumBorder(),
        textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 0,
            ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(child: Text(label, textAlign: TextAlign.center)),
          const SizedBox(width: 8),
          const AppIcon(AppIcons.arrowForward, size: 18),
        ],
      ),
    );
  }
}

class _HomeProgressRing extends StatelessWidget {
  const _HomeProgressRing({
    required this.percent,
    required this.fraction,
    this.completed = false,
  });

  final int percent;
  final double fraction;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    const outerSize = 56.0;

    return SizedBox(
      width: outerSize,
      height: outerSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: outerSize - 5,
            height: outerSize - 5,
            child: CircularProgressIndicator(
              value: fraction.clamp(0.0, 1.0),
              strokeWidth: 5,
              strokeCap: StrokeCap.round,
              backgroundColor: colorScheme.tint,
              color: colorScheme.primary,
            ),
          ),
          completed
              ? AppIcon(
                  AppIcons.check,
                  size: 22,
                  color: colorScheme.primary,
                )
              : Text(
                  '$percent%',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: colorScheme.onSurface,
                      ),
                ),
        ],
      ),
    );
  }
}

SurahInfo? _surahById(List<SurahInfo> surahs, int id) {
  for (final surah in surahs) {
    if (surah.id == id) return surah;
  }
  return null;
}
