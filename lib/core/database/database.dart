import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show compute, visibleForTesting;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:quran_offline/core/utils/arabic_search_normalizer.dart';

part 'database.g.dart';

class Verses extends Table {
  IntColumn get surahId => integer()();
  IntColumn get ayahNo => integer()();
  IntColumn get page => integer()();
  IntColumn get juz => integer()();
  TextColumn get arabic => text()();
  TextColumn get trEn => text().nullable()();
  TextColumn get trId => text().nullable()();
  TextColumn get trZh => text().nullable()();
  TextColumn get trJa => text().nullable()();
  TextColumn get trUr => text().nullable()();
  /// IndoPak orthography of [arabic] (Quran.com `text_indopak_nastaleeq`),
  /// drawn with the IndoPak font. Null when the data file is missing.
  TextColumn get arabicIndopak => text().nullable()();

  @override
  Set<Column> get primaryKey => {surahId, ayahNo};
}

class Bookmarks extends Table {
  IntColumn get surahId => integer()();
  IntColumn get ayahNo => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get folder => text().nullable()();
  TextColumn get tag => text().nullable()();
  IntColumn get color => integer().nullable()(); // Color value as int
  TextColumn get note => text().nullable()(); // Notes for bookmark
  TextColumn get openContext => text().withDefault(const Constant('surah'))();

  @override
  Set<Column> get primaryKey => {surahId, ayahNo};
}

class Notes extends Table {
  IntColumn get surahId => integer()();
  IntColumn get ayahNo => integer()();
  TextColumn get note => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {surahId, ayahNo};
}

class Highlights extends Table {
  IntColumn get surahId => integer()();
  IntColumn get ayahNo => integer()();
  IntColumn get color => integer()(); // Color value as int
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {surahId, ayahNo};
}

AppDatabase? _sharedAppDatabase;

/// One SQLite connection for the app process (avoids drift multi-instance races).
AppDatabase openAppDatabase() {
  return _sharedAppDatabase ??= AppDatabase._();
}

@DriftDatabase(tables: [Verses, Bookmarks, Notes, Highlights])
class AppDatabase extends _$AppDatabase {
  AppDatabase._() : super(_openConnection());

  factory AppDatabase() => openAppDatabase();

  /// A database on [executor], for tests (migrations, queries).
  @visibleForTesting
  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await customStatement('CREATE INDEX IF NOT EXISTS idx_verses_page ON verses(page)');
        await customStatement('CREATE INDEX IF NOT EXISTS idx_verses_juz ON verses(juz)');
        await customStatement('CREATE INDEX IF NOT EXISTS idx_verses_surah_ayah ON verses(surah_id, ayah_no)');
        await customStatement('CREATE INDEX IF NOT EXISTS idx_notes_surah_ayah ON notes(surah_id, ayah_no)');
        await customStatement('CREATE INDEX IF NOT EXISTS idx_highlights_surah_ayah ON highlights(surah_id, ayah_no)');
        await customStatement('CREATE INDEX IF NOT EXISTS idx_bookmarks_folder ON bookmarks(folder)');
        await customStatement('CREATE INDEX IF NOT EXISTS idx_bookmarks_tag ON bookmarks(tag)');
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await customStatement('ALTER TABLE verses ADD COLUMN tajweed TEXT NULL');
        }
        if (from < 3) {
          // Add notes, highlights tables and bookmark organization fields
          await m.createTable(notes);
          await m.createTable(highlights);
          await m.addColumn(bookmarks, bookmarks.folder);
          await m.addColumn(bookmarks, bookmarks.tag);
          await m.addColumn(bookmarks, bookmarks.color);
          await m.addColumn(bookmarks, bookmarks.note);
          await customStatement('CREATE INDEX IF NOT EXISTS idx_notes_surah_ayah ON notes(surah_id, ayah_no)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_highlights_surah_ayah ON highlights(surah_id, ayah_no)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_bookmarks_folder ON bookmarks(folder)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_bookmarks_tag ON bookmarks(tag)');
        }
        if (from < 4) {
          await customStatement('ALTER TABLE verses ADD COLUMN translit_tj TEXT NULL');
        }
        if (from < 5) {
          await m.addColumn(bookmarks, bookmarks.openContext);
          await customStatement(
            "UPDATE bookmarks SET open_context = 'surah' WHERE open_context IS NULL",
          );
        }
        if (from < 6) {
          final cols = await customSelect('PRAGMA table_info(verses)').get();
          final names = cols.map((r) => r.read<String>('name')).toSet();
          if (names.contains('tajweed')) {
            await customStatement('ALTER TABLE verses DROP COLUMN tajweed');
          }
          if (names.contains('translit')) {
            await customStatement('ALTER TABLE verses DROP COLUMN translit');
          }
          if (names.contains('translit_tj')) {
            await customStatement('ALTER TABLE verses DROP COLUMN translit_tj');
          }
        }
        if (from < 7) {
          // Urdu translation; filled by the next verse re-import.
          await m.addColumn(verses, verses.trUr);
        }
        if (from < 8) {
          // IndoPak script; filled by the next verse re-import.
          await m.addColumn(verses, verses.arabicIndopak);
        }
      },
    );
  }

  Future<bool> hasImportedQuranData() async {
    final row = await customSelect(
      'SELECT COUNT(*) AS c FROM verses',
      readsFrom: {verses},
    ).getSingle();
    return row.read<int>('c') > 0;
  }

  Future<List<Verse>> getVersesBySurah(int surahId) {
    return (select(verses)
          ..where((v) => v.surahId.equals(surahId))
          ..orderBy([(v) => OrderingTerm(expression: v.ayahNo)]))
        .get();
  }

  Future<List<Verse>> getVersesByRange(int surahId, int startAyah, int endAyah) {
    return (select(verses)
          ..where((v) => v.surahId.equals(surahId) & v.ayahNo.isBiggerOrEqualValue(startAyah) & v.ayahNo.isSmallerOrEqualValue(endAyah))
          ..orderBy([(v) => OrderingTerm(expression: v.ayahNo)]))
        .get();
  }

  Future<List<Verse>> getVersesByJuz(int juzNo) {
    return (select(verses)
          ..where((v) => v.juz.equals(juzNo))
          ..orderBy([
            (v) => OrderingTerm(expression: v.surahId),
            (v) => OrderingTerm(expression: v.ayahNo),
          ]))
        .get();
  }

  Future<List<Verse>> getVersesBySurahInJuz(int surahId, int juzNo) {
    return (select(verses)
          ..where((v) => v.surahId.equals(surahId) & v.juz.equals(juzNo))
          ..orderBy([(v) => OrderingTerm(expression: v.ayahNo)]))
        .get();
  }

  Future<List<int>> getSurahIdsInJuz(int juzNo) async {
    final verses = await getVersesByJuz(juzNo);
    final surahIds = verses.map((v) => v.surahId).toSet().toList();
    surahIds.sort();
    return surahIds;
  }

  Future<int> getAyahCountForSurah(int surahId) async {
    final verses = await getVersesBySurah(surahId);
    return verses.length;
  }

  Future<List<Verse>> getVersesByPage(int pageNo) {
    return (select(verses)
          ..where((v) => v.page.equals(pageNo))
          ..orderBy([
            (v) => OrderingTerm(expression: v.surahId),
            (v) => OrderingTerm(expression: v.ayahNo),
          ]))
        .get();
  }

  Future<int?> getPageForAyah(int surahId, int ayahNo) async {
    final verse = await (select(verses)
          ..where((v) => v.surahId.equals(surahId) & v.ayahNo.equals(ayahNo))
          ..limit(1))
        .getSingleOrNull();
    return verse?.page;
  }

  Future<Verse?> getVerse(int surahId, int ayahNo) async {
    return await (select(verses)
          ..where((v) => v.surahId.equals(surahId) & v.ayahNo.equals(ayahNo))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<Verse>> searchVerses(String query, String lang) {
    if (lang == 'ur') return _searchVersesUrdu(query);
    final langColumn = switch (lang) {
      'en' => verses.trEn,
      'id' => verses.trId,
      'zh' => verses.trZh,
      'ja' => verses.trJa,
      'ur' => verses.trUr,
      _ => verses.trEn,
    };

    return (select(verses)
          ..where((v) => langColumn.like('%$query%'))
          ..orderBy([
            (v) => OrderingTerm(expression: v.surahId),
            (v) => OrderingTerm(expression: v.ayahNo),
          ])
          ..limit(100))
        .get();
  }

  /// Urdu translation search that ignores letter variants and diacritics in
  /// both the query and the stored text (see
  /// [ArabicSearchNormalizer.normalizeUrduForSearch]).
  Future<List<Verse>> _searchVersesUrdu(String query, {int limit = 100}) async {
    final folded = ArabicSearchNormalizer.normalizeUrduForSearch(query);
    if (folded.trim().isEmpty) return [];

    final rows = await (select(verses)
          ..where((v) => v.trUr.isNotNull())
          ..orderBy([
            (v) => OrderingTerm(expression: v.surahId),
            (v) => OrderingTerm(expression: v.ayahNo),
          ]))
        .get();
    // Folding the whole corpus takes tens of ms; keep it off the UI isolate.
    final indices = await compute(
      ArabicSearchNormalizer.urduMatchIndices,
      (texts: [for (final v in rows) v.trUr!], folded: folded, limit: limit),
    );
    return [for (final i in indices) rows[i]];
  }

  /// Match ayah Arabic text (diacritics-insensitive substring search).
  Future<List<Verse>> searchVersesByArabic(String query, {int limit = 100}) async {
    final normalizedQuery = ArabicSearchNormalizer.normalizeForSearch(query);
    if (normalizedQuery.length < 2) return [];

    final rows = await select(verses).get();
    final matches = <Verse>[];
    for (final verse in rows) {
      final normalizedArabic =
          ArabicSearchNormalizer.normalizeForSearch(verse.arabic);
      if (normalizedArabic.contains(normalizedQuery)) {
        matches.add(verse);
        if (matches.length >= limit) break;
      }
    }
    return matches;
  }

  Future<Bookmark?> getBookmark(int surahId, int ayahNo) {
    return (select(bookmarks)
          ..where((b) => b.surahId.equals(surahId) & b.ayahNo.equals(ayahNo))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> toggleBookmark(
    int surahId,
    int ayahNo, {
    String openContext = 'surah',
  }) async {
    final existing = await getBookmark(surahId, ayahNo);
    if (existing != null) {
      await (delete(bookmarks)
            ..where((b) => b.surahId.equals(surahId) & b.ayahNo.equals(ayahNo)))
          .go();
    } else {
      await into(bookmarks).insert(
        BookmarksCompanion.insert(
          surahId: surahId,
          ayahNo: ayahNo,
          openContext: Value(openContext),
        ),
      );
    }
  }

  Future<void> deleteBookmarks(List<Bookmark> items) async {
    for (final item in items) {
      await (delete(bookmarks)
            ..where(
              (b) => b.surahId.equals(item.surahId) & b.ayahNo.equals(item.ayahNo),
            ))
          .go();
    }
  }

  Future<void> deleteAllBookmarks() async {
    await delete(bookmarks).go();
  }

  Future<List<Bookmark>> getAllBookmarks() {
    return (select(bookmarks)
          ..orderBy([(b) => OrderingTerm(expression: b.createdAt, mode: OrderingMode.desc)]))
        .get();
  }

  // Notes methods
  Future<Note?> getNote(int surahId, int ayahNo) {
    return (select(this.notes)
          ..where((n) => n.surahId.equals(surahId) & n.ayahNo.equals(ayahNo))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> saveNote(int surahId, int ayahNo, String noteText) async {
    final existing = await getNote(surahId, ayahNo);
    if (existing != null) {
      await (update(this.notes)..where((n) => n.surahId.equals(surahId) & n.ayahNo.equals(ayahNo)))
          .write(NotesCompanion(
        note: Value(noteText),
        updatedAt: Value(DateTime.now()),
      ));
    } else {
      await into(this.notes).insert(
        NotesCompanion.insert(
          surahId: surahId,
          ayahNo: ayahNo,
          note: noteText,
        ),
      );
    }
  }

  Future<void> deleteNote(int surahId, int ayahNo) async {
    await (delete(this.notes)
          ..where((n) => n.surahId.equals(surahId) & n.ayahNo.equals(ayahNo)))
        .go();
  }

  Future<List<Note>> getNotesBySurah(int surahId) {
    return (select(this.notes)
          ..where((n) => n.surahId.equals(surahId))
          ..orderBy([(n) => OrderingTerm(expression: n.ayahNo)]))
        .get();
  }

  Future<List<Note>> getAllNotes() {
    return (select(this.notes)
          ..orderBy([
            (n) => OrderingTerm(expression: n.surahId),
            (n) => OrderingTerm(expression: n.ayahNo),
          ]))
        .get();
  }

  // Highlights methods
  Future<Highlight?> getHighlight(int surahId, int ayahNo) {
    return (select(highlights)
          ..where((h) => h.surahId.equals(surahId) & h.ayahNo.equals(ayahNo))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> toggleHighlight(int surahId, int ayahNo, int color) async {
    final existing = await getHighlight(surahId, ayahNo);
    if (existing != null) {
      // If same color, remove highlight; otherwise update color
      if (existing.color == color) {
        await (delete(highlights)
              ..where((h) => h.surahId.equals(surahId) & h.ayahNo.equals(ayahNo)))
            .go();
      } else {
        await (update(highlights)..where((h) => h.surahId.equals(surahId) & h.ayahNo.equals(ayahNo)))
            .write(HighlightsCompanion(color: Value(color)));
      }
    } else {
      await into(highlights).insert(
        HighlightsCompanion.insert(
          surahId: surahId,
          ayahNo: ayahNo,
          color: color,
        ),
      );
    }
  }

  Future<void> removeHighlight(int surahId, int ayahNo) async {
    await (delete(highlights)
          ..where((h) => h.surahId.equals(surahId) & h.ayahNo.equals(ayahNo)))
        .go();
  }

  Future<List<Highlight>> getHighlightsBySurah(int surahId) {
    return (select(highlights)
          ..where((h) => h.surahId.equals(surahId))
          ..orderBy([(h) => OrderingTerm(expression: h.ayahNo)]))
        .get();
  }

  Future<List<Highlight>> getAllHighlights() {
    return (select(highlights)
          ..orderBy([
            (h) => OrderingTerm(expression: h.surahId),
            (h) => OrderingTerm(expression: h.ayahNo),
          ]))
        .get();
  }

  // Bookmark organization methods
  Future<void> updateBookmarkOrganization(
    int surahId,
    int ayahNo, {
    String? folder,
    String? tag,
    int? color,
    String? note,
  }) async {
    await (update(bookmarks)..where((b) => b.surahId.equals(surahId) & b.ayahNo.equals(ayahNo)))
        .write(BookmarksCompanion(
      folder: Value(folder),
      tag: Value(tag),
      color: Value(color),
      note: Value(note),
    ));
  }

  Future<List<String>> getAllFolders() async {
    final allBookmarks = await getAllBookmarks();
    final folders = allBookmarks
        .where((b) => b.folder != null && b.folder!.isNotEmpty)
        .map((b) => b.folder!)
        .toSet()
        .toList();
    folders.sort();
    return folders;
  }

  Future<List<String>> getAllTags() async {
    final allBookmarks = await getAllBookmarks();
    final tags = allBookmarks
        .where((b) => b.tag != null && b.tag!.isNotEmpty)
        .map((b) => b.tag!)
        .toSet()
        .toList();
    tags.sort();
    return tags;
  }

  Future<List<Bookmark>> getBookmarksByFolder(String folder) {
    return (select(bookmarks)
          ..where((b) => b.folder.equals(folder))
          ..orderBy([(b) => OrderingTerm(expression: b.createdAt, mode: OrderingMode.desc)]))
        .get();
  }

  Future<List<Bookmark>> getBookmarksByTag(String tag) {
    return (select(bookmarks)
          ..where((b) => b.tag.equals(tag))
          ..orderBy([(b) => OrderingTerm(expression: b.createdAt, mode: OrderingMode.desc)]))
        .get();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'quran.db'));
    return NativeDatabase(file);
  });
}

