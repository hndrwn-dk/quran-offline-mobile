import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/database/database.dart';
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('upgrading a v6 database adds tr_ur and keeps bookmarks', () async {
    final dir = await Directory.systemTemp.createTemp('qo_migration');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/app.sqlite');

    // Schema 6 as shipped in 1.2.x: verses without tr_ur, one bookmark.
    final raw = sqlite3.open(file.path);
    raw.execute('''
      CREATE TABLE verses (
        surah_id INTEGER NOT NULL, ayah_no INTEGER NOT NULL,
        page INTEGER NOT NULL, juz INTEGER NOT NULL, arabic TEXT NOT NULL,
        tr_en TEXT NULL, tr_id TEXT NULL, tr_zh TEXT NULL, tr_ja TEXT NULL,
        PRIMARY KEY (surah_id, ayah_no));
      CREATE TABLE bookmarks (
        surah_id INTEGER NOT NULL, ayah_no INTEGER NOT NULL,
        created_at INTEGER NOT NULL, folder TEXT NULL, tag TEXT NULL,
        color INTEGER NULL, note TEXT NULL,
        open_context TEXT NOT NULL DEFAULT 'surah',
        PRIMARY KEY (surah_id, ayah_no));
      INSERT INTO verses VALUES (1, 1, 1, 1, 'x', 'en', 'id', 'zh', 'ja');
      INSERT INTO bookmarks (surah_id, ayah_no, created_at) VALUES (2, 255, 0);
      PRAGMA user_version = 6;
    ''');
    raw.dispose();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);

    final verse = await db.getVerse(1, 1);
    expect(verse?.trEn, 'en');
    expect(verse?.trUr, isNull);

    final bookmarks = await db.customSelect('SELECT * FROM bookmarks').get();
    expect(bookmarks, hasLength(1));
    expect(bookmarks.single.read<int>('ayah_no'), 255);

    await db.customStatement(
      "UPDATE verses SET tr_ur = 'ur' WHERE surah_id = 1 AND ayah_no = 1",
    );
    expect((await db.getVerse(1, 1))?.trUr, 'ur');
  });
}
