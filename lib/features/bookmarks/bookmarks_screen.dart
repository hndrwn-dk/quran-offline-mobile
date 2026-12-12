import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/providers/bookmark_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/widgets/app_search_field.dart';
import 'package:quran_offline/core/widgets/quran_arabic_text.dart';
import 'package:quran_offline/features/notes/notes_screen.dart';
import 'package:quran_offline/features/bookmarks/open_bookmark.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';

class BookmarksScreen extends ConsumerStatefulWidget {
  const BookmarksScreen({super.key});

  @override
  ConsumerState<BookmarksScreen> createState() => _BookmarksScreenState();
}

enum BookmarkSortBy { date, surah }

class _BookmarksScreenState extends ConsumerState<BookmarksScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _selectionMode = false;
  bool _searchMode = false;
  final Set<String> _selectedKeys = {};
  BookmarkSortBy _sortBy = BookmarkSortBy.date;

  String _keyFor(Bookmark b) => '${b.surahId}:${b.ayahNo}';

  void _toggleSelection(Bookmark b) {
    final key = _keyFor(b);
    setState(() {
      if (_selectedKeys.contains(key)) {
        _selectedKeys.remove(key);
        if (_selectedKeys.isEmpty) {
          _selectionMode = false;
        }
      } else {
        _selectedKeys.add(key);
        _selectionMode = true;
      }
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedKeys.clear();
      _selectionMode = false;
    });
  }

  Future<bool> _confirmDelete(BuildContext context, {required String message}) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Delete bookmarks?'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _selectAll(List<Bookmark> items) {
    setState(() {
      _selectedKeys
        ..clear()
        ..addAll(items.map(_keyFor));
      _selectionMode = items.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(bookmarkRefreshProvider);
    final bookmarksAsync = ref.watch(bookmarksProvider);
    final surahsAsync = ref.watch(surahNamesProvider);
    final settings = ref.watch(settingsProvider);
    final colorScheme = Theme.of(context).colorScheme;
    TextStyle _titleStyle() => Theme.of(context).textTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: colorScheme.onSurface,
        );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 54,
        centerTitle: false,
        titleSpacing: 16,
        title: _selectionMode
            ? Row(
                children: [
                  IconButton(
                    icon: const AppIcon(AppIcons.close),
                    onPressed: _clearSelection,
                  ),
                  const SizedBox(width: 4),
                  Text('${_selectedKeys.length} selected'),
                ],
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colorScheme.onSurface.withValues(alpha: 0.08),
                      border: Border.all(
                        color: colorScheme.onSurface.withValues(alpha: 0.18),
                        width: 1,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: AppIcon(
                      AppIcons.bookmarkFilled,
                      size: 18,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Bookmarks', style: _titleStyle()),
                      const SizedBox(height: 2),
                      Text(
                        AppLocalizations.getSubtitleText('bookmarks_subtitle', settings.appLanguage),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
        actions: _selectionMode
            ? [
                IconButton(
                  icon: const AppIcon(AppIcons.checkCircle),
                  tooltip: AppLocalizations.getActionTooltip(
                    'select_all',
                    settings.appLanguage,
                  ),
                  onPressed: () {
                    final bookmarks = bookmarksAsync.valueOrNull ?? [];
                    _selectAll(bookmarks);
                  },
                ),
                IconButton(
                  icon: const AppIcon(AppIcons.trash),
                  tooltip: AppLocalizations.getActionTooltip(
                    'delete_selected',
                    settings.appLanguage,
                  ),
                  onPressed: () async {
                    final bookmarks = bookmarksAsync.valueOrNull ?? [];
                    final selected = bookmarks
                        .where((b) => _selectedKeys.contains(_keyFor(b)))
                        .toList();
                    if (selected.isEmpty) return;
                    final confirmed = await _confirmDelete(
                      context,
                      message: 'Delete ${selected.length} selected bookmark(s)?',
                    );
                    if (!confirmed) return;
                    await deleteBookmarksBulk(ref, selected);
                    _clearSelection();
                  },
                ),
              ]
            : _searchMode
                ? [
                    IconButton(
                      icon: const AppIcon(AppIcons.close),
                      tooltip: AppLocalizations.getActionTooltip(
                        'close_search',
                        settings.appLanguage,
                      ),
                      onPressed: () {
                        setState(() {
                          _searchController.clear();
                          _searchMode = false;
                        });
                      },
                    ),
                  ]
                : [
                    IconButton(
                      icon: const AppIcon(AppIcons.note),
                      tooltip: AppLocalizations.getActionTooltip(
                        'view_notes',
                        settings.appLanguage,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotesScreen(),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const AppIcon(AppIcons.sort),
                      tooltip: AppLocalizations.getActionTooltip(
                        'sort_and_filter',
                        settings.appLanguage,
                      ),
                      onPressed: () => _showSortFilterDialog(context, ref),
                    ),
                    IconButton(
                      icon: const AppIcon(AppIcons.search),
                      tooltip: AppLocalizations.getMenuText(
                        'search',
                        settings.appLanguage,
                      ),
                      onPressed: () {
                        setState(() {
                          _searchMode = true;
                        });
                      },
                    ),
                  ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
      ),
      body: Column(
        children: [
          // Search bar (shown when _searchMode is true)
          if (_searchMode)
            AppSearchFieldInset(
              padding: const EdgeInsets.fromLTRB(
                kAppContentHorizontalInset,
                16,
                kAppContentHorizontalInset,
                8,
              ),
              child: AppSearchField(
                controller: _searchController,
                autofocus: true,
                hintText: 'Search bookmarks...',
                onChanged: (_) => setState(() {}),
              ),
            ),
          // Bookmarks list
          Expanded(
            child: bookmarksAsync.when(
              data: (bookmarks) {
                final query = _searchController.text.trim().toLowerCase();

                return surahsAsync.when(
                  data: (surahs) {
                    // Apply filter
                    var filtered = bookmarks.where((b) {
                      // Filter by search query
                      if (query.isNotEmpty) {
                        final surahName = surahs
                            .firstWhere(
                              (s) => s.id == b.surahId,
                              orElse: () => SurahInfo(id: b.surahId, arabicName: '', englishName: 'Surah ${b.surahId}', englishMeaning: ''),
                            )
                            .englishName
                            .toLowerCase();
                        if (!surahName.contains(query) &&
                            !b.surahId.toString().contains(query) &&
                            !b.ayahNo.toString().contains(query)) {
                          return false;
                        }
                      }
                      return true;
                    }).toList();
                    
                    // Apply sort
                    filtered = filtered.toList()..sort((a, b) {
                      switch (_sortBy) {
                        case BookmarkSortBy.date:
                          return b.createdAt.compareTo(a.createdAt); // Newest first
                        case BookmarkSortBy.surah:
                          if (a.surahId != b.surahId) {
                            return a.surahId.compareTo(b.surahId);
                          }
                          return a.ayahNo.compareTo(b.ayahNo);
                      }
                    });

                    if (filtered.isEmpty) {
                      return const Center(
                        child: Text('No bookmarks yet'),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final bookmark = filtered[index];
                        final surahInfo = surahs.firstWhere(
                          (s) => s.id == bookmark.surahId,
                          orElse: () => SurahInfo(id: bookmark.surahId, arabicName: '', englishName: 'Surah ${bookmark.surahId}', englishMeaning: ''),
                        );
                        final selected = _selectedKeys.contains(_keyFor(bookmark));
                        final isLast = index == filtered.length - 1;

                        return InkWell(
                          onTap: () async {
                            if (_selectionMode) {
                              _toggleSelection(bookmark);
                            } else {
                              await openBookmarkLocation(
                                context,
                                ref,
                                bookmark,
                              );
                            }
                          },
                          onLongPress: () {
                            if (!_selectionMode) {
                              _showBookmarkActions(context, bookmark);
                            } else {
                              _toggleSelection(bookmark);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: selected
                                  ? colorScheme.primaryContainer.withValues(alpha: 0.35)
                                  : null,
                              border: isLast
                                  ? null
                                  : Border(
                                      bottom: BorderSide(
                                        color: selected
                                            ? colorScheme.primary.withValues(alpha: 0.5)
                                            : colorScheme.outlineVariant.withValues(alpha: 0.1),
                                        width: selected ? 1.2 : 1,
                                      ),
                                    ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_selectionMode) ...[
                                  Checkbox(
                                    value: selected,
                                    onChanged: (_) => _toggleSelection(bookmark),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                // Surah number badge
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceVariant,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '${bookmark.surahId}',
                                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // English name and meaning
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              surahInfo.englishName,
                                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: colorScheme.onSurface,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Builder(
                                        builder: (context) {
                                          final meaning = surahInfo.getMeaning(settings.appLanguage);
                                          if (meaning.isEmpty) return const SizedBox.shrink();
                                          return Column(
                                            children: [
                                              const SizedBox(height: 2),
                                              Text(
                                                meaning,
                                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                      color: colorScheme.onSurfaceVariant,
                                                    ),
                                              ),
                                            ],
                                          );
                                        },
                                    ),
                                    ],
                                  ),
                                ),
                                // Arabic name and ayah count
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Text(
                                        surahInfo.arabicName,
                                        style: QuranArabicText.arabicDisplayStyle(
                                          fontSize:
                                              Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14,
                                          color: colorScheme.onSurface,
                                          height: 1.4,
                                        ),
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Ayah ${bookmark.ayahNo}',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                                if (!_selectionMode) ...[
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: AppIcon(AppIcons.trash, color: colorScheme.onSurfaceVariant),
                                    tooltip: AppLocalizations.getActionTooltip(
                                      'delete_bookmark',
                                      settings.appLanguage,
                                    ),
                                    onPressed: () async {
                                      final confirmed = await _confirmDelete(
                                        context,
                                        message: 'Delete this bookmark?',
                                      );
                                      if (!confirmed) return;
                                      await toggleBookmark(ref, bookmark.surahId, bookmark.ayahNo);
                                      setState(() {});
                                    },
                                  ),
                                ],
                              ],
                            ),
                          ),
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
      ),
    );
  }

  void _showBookmarkActions(BuildContext context, Bookmark bookmark) {
    final settings = ref.read(settingsProvider);
    final appLanguage = settings.appLanguage;
    
    unawaited(showModalBottomSheet(
      context: context,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const AppIcon(AppIcons.trash),
              title: Text(AppLocalizations.getSettingsText('delete', appLanguage)),
              onTap: () async {
                Navigator.pop(context);
                final confirmed = await _confirmDelete(
                  context,
                  message: 'Delete this bookmark?',
                );
                if (!confirmed) return;
                await toggleBookmark(ref, bookmark.surahId, bookmark.ayahNo);
                setState(() {});
              },
            ),
          ],
        ),
      ),
    ));
  }

  void _showSortFilterDialog(BuildContext context, WidgetRef ref) {
    final settings = ref.read(settingsProvider);
    final appLanguage = settings.appLanguage;

    unawaited(showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.getSettingsText('sort_by', appLanguage)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RadioListTile<BookmarkSortBy>(
                title: Text(AppLocalizations.getSettingsText('sort_date', appLanguage)),
                value: BookmarkSortBy.date,
                groupValue: _sortBy,
                onChanged: (value) {
                  setState(() {
                    _sortBy = value!;
                  });
                },
              ),
              RadioListTile<BookmarkSortBy>(
                title: Text(AppLocalizations.getSettingsText('sort_surah', appLanguage)),
                value: BookmarkSortBy.surah,
                groupValue: _sortBy,
                onChanged: (value) {
                  setState(() {
                    _sortBy = value!;
                  });
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _sortBy = BookmarkSortBy.date;
              });
            },
            child: Text('Reset'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.getSettingsText('cancel', appLanguage)),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Apply'),
          ),
        ],
      ),
    ));
  }
}

