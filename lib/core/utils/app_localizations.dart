import 'package:quran_offline/core/startup/resume_boundary.dart';
import 'package:quran_offline/core/support/reading_milestone.dart';
import 'package:quran_offline/core/utils/hijri_date.dart';

/// Utility class for app UI localization
/// Uses the translation language setting to localize menu items and UI text
class AppLocalizations {
  /// Get localized text for menu items based on language code
  static String getMenuText(String key, String language) {
    return switch (key) {
      'home' => _getHome(language),
      'read' => _getRead(language),
      'search' => _getSearch(language),
      'bookmarks' => _getBookmarks(language),
      'settings' => _getSettings(language),
      'surah' => _getSurah(language),
      'juz' => _getJuz(language),
      'mushaf' => _getMushaf(language),
      'page' => _getPage(language),
      'notes' => _getNotes(language),
      'highlights' => _getHighlights(language),
      'library' => _getLibrary(language),
      'dua' => _getDua(language),
      'hafalan' => _getHafalan(language),
      _ => key,
    };
  }

  /// Shorter labels for the bottom navigation bar (avoids two-line wrapping).
  static String getNavMenuText(String key, String language) {
    return switch (key) {
      'library' => _getLibraryNav(language),
      'settings' => _getSettingsNav(language),
      'hafalan' => _getHafalanNav(language),
      _ => getMenuText(key, language),
    };
  }

  static String getDuaCategoryLabel(String category, String language) {
    return switch (category) {
      'daily' => switch (language) {
          'id' => 'Doa harian',
          'zh' => '日常祈祷',
          'ja' => '日々の祈り',
          'ur' => 'روزانہ کی دعائیں',
          _ => 'Daily duas',
        },
      'prophet' => switch (language) {
          'id' => 'Doa para nabi',
          'zh' => '众先知祈祷',
          'ja' => '預言者の祈り',
          'ur' => 'انبیاء کی دعائیں',
          _ => 'Prophets\' duas',
        },
      'science' => switch (language) {
          'id' => 'Sains',
          'zh' => '科学',
          'ja' => '科学',
          'ur' => 'سائنس',
          _ => 'Science',
        },
      'asma' => switch (language) {
          'id' => 'Asmaul Husna',
          'zh' => '真主美名',
          'ja' => 'アッラーの美名',
          'ur' => 'اسمائے حسنیٰ',
          _ => 'Names of Allah',
        },
      'life_theme' => switch (language) {
          'id' => 'Tema hidup',
          'zh' => '生活主题',
          'ja' => '生活のテーマ',
          'ur' => 'زندگی کے موضوعات',
          _ => 'Life themes',
        },
      'favorite' => switch (language) {
          'id' => 'Favorit',
          'zh' => '收藏',
          'ja' => 'お気に入り',
          'ur' => 'پسندیدہ',
          _ => 'Favorites',
        },
      _ => category,
    };
  }

  static String getExploreFavoritesTitle(String language) {
    return switch (language) {
      'id' => 'Favorit',
      'zh' => '收藏',
      'ja' => 'お気に入り',
      'ur' => 'پسندیدہ',
      _ => 'Favorites',
    };
  }

  static String getExploreFavoritesCount(int count, String language) {
    return switch (language) {
      'id' => '$count tersimpan',
      'zh' => '已收藏 $count',
      'ja' => '$count 件',
      'ur' => '$count محفوظ',
      _ => '$count saved',
    };
  }

  static String getExploreFavoriteKindLabel(String kind, String language) {
    return switch (kind) {
      'dua' => switch (language) {
          'id' => 'Doa',
          'zh' => '祈祷',
          'ja' => '祈り',
          'ur' => 'دعا',
          _ => 'Dua',
        },
      'science' => getDuaCategoryLabel('science', language),
      'asma' => getDuaCategoryLabel('asma', language),
      'theme' => getDuaCategoryLabel('life_theme', language),
      _ => kind,
    };
  }

  static String getHomeAllFavoritesLink(String language) {
    return switch (language) {
      'id' => 'Semua',
      'zh' => '全部',
      'ja' => 'すべて',
      'ur' => 'سب',
      _ => 'All',
    };
  }

  static String getExploreFavoriteAddTooltip(String language) {
    return switch (language) {
      'id' => 'Tandai favorit',
      'zh' => '加入收藏',
      'ja' => 'お気に入りに追加',
      'ur' => 'پسندیدہ میں محفوظ کریں',
      _ => 'Save favorite',
    };
  }

  static String getExploreFavoriteRemoveTooltip(String language) {
    return switch (language) {
      'id' => 'Hapus favorit',
      'zh' => '取消收藏',
      'ja' => 'お気に入りから外す',
      'ur' => 'پسندیدہ سے ہٹائیں',
      _ => 'Remove favorite',
    };
  }

  static String getExploreFavoriteAsmaSource(int number, String language) {
    return switch (language) {
      'zh' => '第$number',
      'ja' => '第$number',
      'ur' => 'نمبر $number',
      _ => 'No. $number',
    };
  }

  static String getHomeFavoritesSectionTitle(String language) {
    return switch (language) {
      'id' => 'FAVORIT',
      'zh' => '收藏',
      'ja' => 'お気に入り',
      'ur' => 'پسندیدہ',
      _ => 'FAVORITES',
    };
  }

  static String getHomeAllFavoritesCountLink(int count, String language) {
    return switch (language) {
      'id' => 'Semua ($count)',
      'zh' => '全部 ($count)',
      'ja' => 'すべて ($count)',
      'ur' => 'سب ($count)',
      _ => 'All ($count)',
    };
  }

  static String getExploreFavoritesHubTitle(String language) {
    return switch (language) {
      'id' => 'Favorit saya',
      'zh' => '我的收藏',
      'ja' => 'マイお気に入り',
      'ur' => 'میرے پسندیدہ',
      _ => 'My favorites',
    };
  }

  static String getExploreFavoritesHubEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada · Ketuk ♡ untuk menyimpan',
      'zh' => '还没有 · 点 ♡ 收藏',
      'ja' => 'まだありません · ♡ で保存',
      'ur' => 'ابھی کچھ نہیں · محفوظ کرنے کے لیے ♡ دبائیں',
      _ => 'None yet · Tap ♡ to save',
    };
  }

  static String getExploreFavoriteKindCount(
    String kind,
    int count,
    String language,
  ) {
    return switch (kind) {
      'dua' => switch (language) {
          'id' => '$count doa',
          'zh' => '$count 则祈祷',
          'ja' => '祈り $count',
          'ur' => '$count دعائیں',
          _ => '$count duas',
        },
      'science' => switch (language) {
          'id' => '$count sains',
          'zh' => '$count 科学',
          'ja' => '科学 $count',
          'ur' => '$count سائنس',
          _ => '$count science',
        },
      'asma' => switch (language) {
          'id' => '$count Asma',
          'zh' => '$count 美名',
          'ja' => '美名 $count',
          'ur' => '$count اسماء',
          _ => '$count Asma',
        },
      'theme' => switch (language) {
          'id' => '$count tema',
          'zh' => '$count 主题',
          'ja' => 'テーマ $count',
          'ur' => '$count موضوعات',
          _ => '$count themes',
        },
      _ => '$count',
    };
  }

  static String getExploreFavoriteFilterChip(
    String kind,
    int count,
    String language,
  ) {
    final label = switch (kind) {
      'all' => switch (language) {
          'id' => 'Semua',
          'zh' => '全部',
          'ja' => 'すべて',
          'ur' => 'سب',
          _ => 'All',
        },
      'dua' => switch (language) {
          'id' => 'Doa',
          'zh' => '祈祷',
          'ja' => '祈り',
          'ur' => 'دعا',
          _ => 'Dua',
        },
      'science' => switch (language) {
          'id' => 'Sains',
          'zh' => '科学',
          'ja' => '科学',
          'ur' => 'سائنس',
          _ => 'Science',
        },
      'asma' => switch (language) {
          'id' => 'Asma',
          'zh' => '美名',
          'ja' => '美名',
          'ur' => 'اسماء',
          _ => 'Asma',
        },
      'theme' => switch (language) {
          'id' => 'Tema',
          'zh' => '主题',
          'ja' => 'テーマ',
          'ur' => 'موضوعات',
          _ => 'Themes',
        },
      _ => kind,
    };
    return '$label · $count';
  }

  static String getExploreFavoritesEmptyTitle(String language) {
    return switch (language) {
      'id' => 'Simpan yang menyentuh hati',
      'zh' => '收藏触动心灵的内容',
      'ja' => '心に残るものを保存',
      'ur' => 'جو دل کو چھو جائے، اسے محفوظ کریں',
      _ => 'Save what stays with you',
    };
  }

  static String getExploreFavoritesEmptyBody(String language) {
    return switch (language) {
      'id' =>
        'Ketuk ikon hati pada doa, ayat sains, Asmaul Husna, atau tema hidup. Semuanya akan terkumpul di sini dan di Beranda.',
      'zh' => '在祈祷、科学经文、真主美名或生活主题上点爱心。它们会集中在这里和首页。',
      'ja' => '祈り、科学の節、アッラーの美名、生活のテーマのハートをタップ。こことホームに集まります。',
      'ur' => 'کسی دعا، سائنسی آیت، اللہ کے نام یا زندگی کے موضوع پر دل کا نشان دبائیں۔ وہ یہاں اور سرورق پر جمع ہو جائیں گے۔',
      _ =>
        'Tap the heart on a dua, science verse, name of Allah, or life theme. They gather here and on Home.',
    };
  }

  static String getExploreFavoritesEmptyCta(String language) {
    return switch (language) {
      'id' => 'Jelajahi doa',
      'zh' => '浏览祈祷',
      'ja' => '祈りを探す',
      'ur' => 'دعائیں دریافت کریں',
      _ => 'Explore duas',
    };
  }

  static String getExploreFavoritesEmptySubtitle(String language) {
    return switch (language) {
      'id' => 'Belum ada yang tersimpan',
      'zh' => '还没有收藏',
      'ja' => 'まだ保存されていません',
      'ur' => 'ابھی کچھ محفوظ نہیں',
      _ => 'Nothing saved yet',
    };
  }

  static String getExploreFavoritesSaved(String language) {
    return switch (language) {
      'id' => 'Disimpan ke Favorit',
      'zh' => '已加入收藏',
      'ja' => 'お気に入りに保存しました',
      'ur' => 'پسندیدہ میں محفوظ ہو گیا',
      _ => 'Saved to Favorites',
    };
  }

  static String getExploreFavoritesRemoved(String language) {
    return switch (language) {
      'id' => 'Dihapus dari Favorit',
      'zh' => '已从收藏中移除',
      'ja' => 'お気に入りから外しました',
      'ur' => 'پسندیدہ سے ہٹا دیا گیا',
      _ => 'Removed from Favorites',
    };
  }

  static String getExploreFavoritesUndo(String language) {
    return switch (language) {
      'id' => 'Batal',
      'zh' => '撤销',
      'ja' => '取り消す',
      'ur' => 'واپس کریں',
      _ => 'Undo',
    };
  }

  static String getExploreFavoritesView(String language) {
    return switch (language) {
      'id' => 'Lihat',
      'zh' => '查看',
      'ja' => '見る',
      'ur' => 'دیکھیں',
      _ => 'View',
    };
  }

  static String getExploreFavoritesSavePill(String language) {
    return switch (language) {
      'id' => 'Simpan',
      'zh' => '保存',
      'ja' => '保存',
      'ur' => 'محفوظ کریں',
      _ => 'Save',
    };
  }

  static String getExploreFavoritesSavedPill(String language) {
    return switch (language) {
      'id' => 'Favorit',
      'zh' => '收藏',
      'ja' => 'お気に入り',
      'ur' => 'پسندیدہ',
      _ => 'Favorite',
    };
  }

  static String getExploreFavoritesRemoveSemantics(String language) {
    return switch (language) {
      'id' => 'Hapus dari favorit',
      'zh' => '从收藏中移除',
      'ja' => 'お気に入りから外す',
      'ur' => 'پسندیدہ سے ہٹائیں',
      _ => 'Remove from favorites',
    };
  }

  static String getExploreFavoritesSwipeDelete(String language) {
    return switch (language) {
      'id' => 'Hapus',
      'zh' => '删除',
      'ja' => '削除',
      'ur' => 'ہٹائیں',
      _ => 'Remove',
    };
  }

  static String getExploreFavoritesSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari favorit',
      'zh' => '搜索收藏',
      'ja' => 'お気に入りを検索',
      'ur' => 'پسندیدہ میں تلاش کریں',
      _ => 'Search favorites',
    };
  }

  static String getExploreHubHint(String section, String language) {
    return switch (section) {
      'daily' => switch (language) {
          'id' => 'Zikir pagi, petang, dan situasi harian',
          'zh' => '早晚记念与日常祈祷',
          'ja' => '朝夕のズィクルと日常の祈り',
          'ur' => 'صبح، شام اور روزمرہ کی دعائیں',
          _ => 'Morning, evening, and daily supplications',
        },
      'prophet' => switch (language) {
          'id' => 'Doa para nabi dan rasul',
          'zh' => '众先知与使者的祈祷',
          'ja' => '預言者と使徒の祈り',
          'ur' => 'انبیاء کی دعائیں',
          _ => 'Supplications of the prophets',
        },
      'science' => switch (language) {
          'id' => 'Al-Qur\'an dan alam semesta',
          'zh' => '古兰经与自然界',
          'ja' => 'クルアーンと自然界',
          'ur' => 'قرآن اور قدرتی دنیا',
          _ => 'Quran and the natural world',
        },
      'asma' => switch (language) {
          'id' => 'Sembilan puluh sembilan nama Allah',
          'zh' => '真主的九十九个尊名',
          'ja' => 'アッラーの九十九の御名',
          'ur' => 'اللہ کے ننانوے نام',
          _ => 'The ninety-nine names of Allah',
        },
      'life_theme' => switch (language) {
          'id' => 'Doa, zikir, dan renungan ayat',
          'zh' => '日常祈祷与经文思考',
          'ja' => '日常の祈りと節の味わい',
          'ur' => 'دعائیں، ذکر اور آیات پر غور و فکر',
          _ => 'Duas, dhikr, and verse reflections',
        },
      'favorite' => switch (language) {
          'id' => 'Doa, sains, Asma, dan tema yang ditandai',
          'zh' => '已收藏的祈祷、科学、尊名与主题',
          'ja' => '保存した祈り、科学、美名、テーマ',
          'ur' => 'محفوظ دعائیں، سائنس، نام اور موضوعات',
          _ => 'Saved duas, science, names, and themes',
        },
      _ => section,
    };
  }

  static String getAsmaNamesCount(int count, String language) {
    return switch (language) {
      'id' => '$count nama',
      'zh' => '$count 个尊名',
      'ja' => '御名 $count 件',
      'ur' => '$count نام',
      _ => '$count names',
    };
  }

  /// Drill-down app bar subtitle, e.g. "8 topik · Sains".
  static String formatExploreDrillSubtitle(
    String countLabel,
    String parentSection,
  ) {
    return '$countLabel · $parentSection';
  }

  static String getDailyThemeLabel(String theme, String language) {
    return getThemeCategoryLabel(
        normalizeLifeSituationCategoryKey(theme), language);
  }

  /// Maps legacy theme catalog keys to unified Tema hidup keys.
  static String normalizeLifeSituationCategoryKey(String key) {
    if (key == 'hereafter') return 'world_hereafter';
    return key;
  }

  static String getLifeSituationHubCount(
    int duaCount,
    int reflectionCount,
    String language,
  ) {
    return switch (language) {
      'id' => '$duaCount doa · $reflectionCount renungan',
      'zh' => '$duaCount 则祈祷 · $reflectionCount 则思考',
      'ja' => '祈り $duaCount · 味わい $reflectionCount',
      'ur' => '$duaCount دعائیں · $reflectionCount غور و فکر',
      _ => '$duaCount duas · $reflectionCount reflections',
    };
  }

  static String getLifeSituationCategorySubtitle(
    int duaCount,
    int reflectionCount,
    String language,
  ) {
    if (duaCount > 0 && reflectionCount > 0) {
      return switch (language) {
        'id' => '$duaCount doa · $reflectionCount renungan',
        'zh' => '$duaCount 则祈祷 · $reflectionCount 则思考',
        'ja' => '祈り $duaCount · 味わい $reflectionCount',
        'ur' => '$duaCount دعائیں · $reflectionCount غور و فکر',
        _ => '$duaCount duas · $reflectionCount reflections',
      };
    }
    if (duaCount > 0) {
      return getDuaProphetCount(duaCount, language);
    }
    return getThemeTopicCount(reflectionCount, language);
  }

  static String getLifeSituationSectionDua(int count, String language) {
    return switch (language) {
      'id' => 'Doa ($count)',
      'zh' => '祈祷 ($count)',
      'ja' => '祈り ($count)',
      'ur' => 'دعائیں ($count)',
      _ => 'Duas ($count)',
    };
  }

  static String getLifeSituationSectionReflection(int count, String language) {
    return switch (language) {
      'id' => 'Renungan ($count)',
      'zh' => '思考 ($count)',
      'ja' => '味わい ($count)',
      'ur' => 'غور و فکر ($count)',
      _ => 'Reflections ($count)',
    };
  }

  static String getDailyThemeCount(int count, String language) {
    return getDuaProphetCount(count, language);
  }

  static String getExploreSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari doa, topik, atau nama...',
      'en' => 'Search duas, topics, or names...',
      'zh' => '搜索祈祷、主题或尊名...',
      'ja' => '祈り、テーマ、御名を検索...',
      'ur' => 'دعائیں، موضوعات یا نام تلاش کریں...',
      _ => 'Search duas, topics, or names...',
    };
  }

  static String getExploreNeedSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari doa, tema, atau kebutuhan — mis. anak sakit',
      'en' => 'Search duas, themes, or a need — e.g. sick child',
      'zh' => '搜索祈祷、主题或需要 — 例如孩子生病',
      'ja' => '祈り、テーマ、必要を検索 — 例: 子どもが病気',
      'ur' => 'دعائیں، موضوعات یا کوئی ضرورت تلاش کریں — مثلاً بیمار بچہ',
      _ => 'Search duas, themes, or a need — e.g. sick child',
    };
  }

  static String getExploreSearchEmpty(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil di Jelajahi',
      'en' => 'No results in Explore',
      'zh' => '探索中无结果',
      'ja' => '探求に結果がありません',
      'ur' => 'دریافت میں کوئی نتیجہ نہیں',
      _ => 'No results in Explore',
    };
  }

  static String getScienceCategoryLabel(String category, String language) {
    return switch (category) {
      'cosmos' => switch (language) {
          'id' => 'Alam semesta',
          'zh' => '宇宙',
          'ja' => '宇宙',
          'ur' => 'کائنات',
          _ => 'The cosmos',
        },
      'biology' => switch (language) {
          'id' => 'Biologi',
          'zh' => '生物学',
          'ja' => '生物学',
          'ur' => 'حیاتیات',
          _ => 'Biology',
        },
      'earth' => switch (language) {
          'id' => 'Bumi & lingkungan',
          'zh' => '地球与环境',
          'ja' => '地球と環境',
          'ur' => 'زمین اور ماحول',
          _ => 'Earth & environment',
        },
      'physics' => switch (language) {
          'id' => 'Fisika & materi',
          'zh' => '物理与物质',
          'ja' => '物理学と物質',
          'ur' => 'طبیعیات اور مادہ',
          _ => 'Physics & matter',
        },
      _ => category,
    };
  }

  static String getScienceTopicCount(int count, String language) {
    return switch (language) {
      'id' => '$count topik',
      'zh' => '$count 个主题',
      'ja' => 'テーマ $count 件',
      'ur' => '$count موضوعات',
      _ => '$count topics',
    };
  }

  static String getExploreFeaturedBadge(String language) {
    return switch (language) {
      'id' => 'Unggulan',
      'zh' => '精选',
      'ja' => 'おすすめ',
      'ur' => 'نمایاں',
      _ => 'Featured',
    };
  }

  static String getScienceFeaturedCategoryHint(String language) {
    return switch (language) {
      'id' => 'Mulai jelajahi dari kategori ini',
      'zh' => '从此分类开始浏览',
      'ja' => 'このカテゴリから始める',
      'ur' => 'اس زمرے سے دریافت شروع کریں',
      _ => 'Start exploring from this category',
    };
  }

  static String getLifeThemeFeaturedCategoryHint(String language) {
    return switch (language) {
      'id' => 'Doa dan renungan seputar rezeki & petunjuk',
      'zh' => '有关给养与指引的祈祷与思考',
      'ja' => '糧と導きに関する祈りと黙想',
      'ur' => 'رزق اور ہدایت پر دعائیں اور غور و فکر',
      _ => 'Duas and reflections on provision & guidance',
    };
  }

  static String getScienceNoteHeading(String language) {
    return switch (language) {
      'id' => 'Catatan ilmiah',
      'en' => 'Science note',
      'zh' => '科学说明',
      'ja' => '科学的注記',
      'ur' => 'سائنسی نوٹ',
      _ => 'Science note',
    };
  }

  static String getScienceLoadError(String language) {
    return switch (language) {
      'id' =>
        'Katalog sains tidak dapat dimuat. Tutup aplikasi sepenuhnya lalu buka lagi (hot reload tidak memuat asset baru).',
      'en' =>
        'Could not load the science catalog. Fully restart the app (hot reload does not bundle new assets).',
      'zh' => '无法加载科学目录。请完全关闭后重新打开应用（热重载不会加载新资源）。',
      'ja' => '科学の目録を読み込めませんでした。アプリを完全に終了して再起動してください。',
      'ur' => 'سائنس کا کیٹلاگ لوڈ نہیں ہو سکا۔ ایپ کو مکمل طور پر بند کر کے دوبارہ شروع کریں (hot reload نئے assets شامل نہیں کرتا)۔',
      _ => 'Could not load the science catalog. Fully restart the app.',
    };
  }

  static String getReflectionCardTitle(String pickSource, String language) {
    return switch (pickSource) {
      'weekly' => switch (language) {
          'id' => 'Renungan minggu ini',
          'zh' => '本周思考',
          'ja' => '今週の黙想',
          'ur' => 'اس ہفتے کا غور و فکر',
          _ => 'Reflection this week',
        },
      _ => switch (language) {
          'id' => 'Renungan hari ini',
          'zh' => '今日思考',
          'ja' => '今日の黙想',
          'ur' => 'آج کا غور و فکر',
          _ => 'Reflection today',
        },
    };
  }

  static String getReflectionBadge(String badgeKey, String language) {
    return switch (badgeKey) {
      'friday' => switch (language) {
          'id' => 'Jumat',
          'zh' => '主麻',
          'ja' => '金曜',
          'ur' => 'جمعہ',
          _ => 'Friday',
        },
      'ramadan' => switch (language) {
          'id' => 'Ramadan',
          'zh' => '莱麦丹',
          'ja' => 'ラマダーン',
          'ur' => 'رمضان',
          _ => 'Ramadan',
        },
      'hijrah' => switch (language) {
          'id' => 'Awal Hijriah',
          'zh' => '伊历新年',
          'ja' => 'ヒジュラ暦',
          'ur' => 'نیا ہجری سال',
          _ => 'Hijri new year',
        },
      'morning' => switch (language) {
          'id' => 'Pagi',
          'zh' => '早晨',
          'ja' => '朝',
          'ur' => 'صبح',
          _ => 'Morning',
        },
      'evening' => switch (language) {
          'id' => 'Malam',
          'zh' => '夜晚',
          'ja' => '夜',
          'ur' => 'شام',
          _ => 'Evening',
        },
      _ => switch (language) {
          'id' => 'Minggu ini',
          'zh' => '本周',
          'ja' => '今週',
          'ur' => 'اس ہفتے',
          _ => 'This week',
        },
    };
  }

  static String getReflectionContextLabel(String language) {
    return switch (language) {
      'id' => 'Konteks singkat',
      'en' => 'Quick context',
      'zh' => '简要背景',
      'ja' => '短い文脈',
      'ur' => 'مختصر پس منظر',
      _ => 'Quick context',
    };
  }

  static String getReflectionReflectionHeading(String language) {
    return getThemeReflectionHeading(language);
  }

  static String getReflectionLoadError(String language) {
    return switch (language) {
      'id' => 'Renungan tidak dapat dimuat.',
      'en' => 'Could not load reflection.',
      'zh' => '无法加载思考内容。',
      'ja' => '黙想を読み込めませんでした。',
      'ur' => 'غور و فکر لوڈ نہیں ہو سکا۔',
      _ => 'Could not load reflection.',
    };
  }

  static String getCatalogRetry(String language) {
    return switch (language) {
      'id' => 'Coba lagi',
      'en' => 'Try again',
      'zh' => '重试',
      'ja' => '再試行',
      'ur' => 'دوبارہ کوشش کریں',
      _ => 'Try again',
    };
  }

  static String getScienceEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada topik dalam kategori ini.',
      'en' => 'No topics in this category yet.',
      'zh' => '此类别暂无主题。',
      'ja' => 'このカテゴリにはまだテーマがありません。',
      'ur' => 'اس زمرے میں ابھی کوئی موضوع نہیں۔',
      _ => 'No topics in this category yet.',
    };
  }

  static String getThemeCategoryLabel(String category, String language) {
    final key = normalizeLifeSituationCategoryKey(category);
    return switch (key) {
      'forgiveness' => switch (language) {
          'id' => 'Ampun & tobat',
          'zh' => '宽恕与忏悔',
          'ja' => '赦しと悔い改め',
          'ur' => 'مغفرت اور توبہ',
          _ => 'Forgiveness & repentance',
        },
      'faith' => switch (language) {
          'id' => 'Iman & hati',
          'zh' => '信仰与内心',
          'ja' => '信仰と心',
          'ur' => 'ایمان اور دل',
          _ => 'Faith & heart',
        },
      'patience' => switch (language) {
          'id' => 'Sabar & ketenangan',
          'zh' => '忍耐与安宁',
          'ja' => '忍耐と心の平安',
          'ur' => 'صبر اور سکون',
          _ => 'Patience & calm',
        },
      'trials' => switch (language) {
          'id' => 'Ujian & cemas',
          'zh' => '考验与焦虑',
          'ja' => '試練と不安',
          'ur' => 'آزمائش اور پریشانی',
          _ => 'Trials & anxiety',
        },
      'protection' => switch (language) {
          'id' => 'Perlindungan',
          'zh' => '护佑',
          'ja' => '守り',
          'ur' => 'حفاظت',
          _ => 'Protection',
        },
      'provision' => switch (language) {
          'id' => 'Rezeki & petunjuk',
          'zh' => '给养与指引',
          'ja' => '糧と導き',
          'ur' => 'رزق اور ہدایت',
          _ => 'Provision & guidance',
        },
      'family' => switch (language) {
          'id' => 'Keluarga & sesama',
          'zh' => '家庭与众人',
          'ja' => '家族と仲間',
          'ur' => 'خاندان اور دوسرے',
          _ => 'Family & others',
        },
      'gratitude' => switch (language) {
          'id' => 'Syukur',
          'zh' => '感恩',
          'ja' => '感謝',
          'ur' => 'شکر گزاری',
          _ => 'Gratitude',
        },
      'hope' => switch (language) {
          'id' => 'Harapan & tawakal',
          'zh' => '希望与托靠',
          'ja' => '希望と托靠',
          'ur' => 'امید اور توکل',
          _ => 'Hope & trust',
        },
      'character' => switch (language) {
          'id' => 'Akhlak & diri',
          'zh' => '品性与内心',
          'ja' => '品性と心',
          'ur' => 'اخلاق اور نفس',
          _ => 'Character & self',
        },
      'worship' => switch (language) {
          'id' => 'Ibadah & ilmu',
          'zh' => '功修与知识',
          'ja' => '礼拝と知識',
          'ur' => 'عبادت اور علم',
          _ => 'Worship & knowledge',
        },
      'wealth' => switch (language) {
          'id' => 'Harta & kerja',
          'zh' => '财富与工作',
          'ja' => '財と仕事',
          'ur' => 'مال اور کام',
          _ => 'Wealth & work',
        },
      'world_hereafter' => switch (language) {
          'id' => 'Kebaikan dunia & akhirat',
          'zh' => '今世与后世的福泽',
          'ja' => '現世と来世の善',
          'ur' => 'دنیا اور آخرت کی بھلائی',
          _ => 'Good in this life & the next',
        },
      _ => category,
    };
  }

  static String getThemeTopicCount(int count, String language) {
    return getScienceTopicCount(count, language);
  }

  static String getThemeReflectionHeading(String language) {
    return switch (language) {
      'id' => 'Cara merenungkan',
      'en' => 'How to reflect',
      'zh' => '如何思考',
      'ja' => '味わい方',
      'ur' => 'غور و فکر کیسے کریں',
      _ => 'How to reflect',
    };
  }

  static String formatThemeAyahLabel(int ayahCount, String language) {
    return switch (language) {
      'id' => '$ayahCount ayat',
      'zh' => '$ayahCount 节',
      'ja' => '$ayahCount 節',
      'ur' => '$ayahCount آیات',
      _ => '$ayahCount verses',
    };
  }

  static String getThemeLoadError(String language) {
    return switch (language) {
      'id' =>
        'Katalog tema hidup tidak dapat dimuat. Tutup aplikasi sepenuhnya lalu buka lagi.',
      'en' => 'Could not load the life themes catalog. Fully restart the app.',
      'zh' => '无法加载生活主题目录。请完全关闭后重新打开应用。',
      'ja' => '生活テーマの目録を読み込めませんでした。アプリを完全に終了して再起動してください。',
      'ur' => 'زندگی کے موضوعات کا کیٹلاگ لوڈ نہیں ہو سکا۔ ایپ کو مکمل طور پر بند کر کے دوبارہ شروع کریں۔',
      _ => 'Could not load the life themes catalog. Fully restart the app.',
    };
  }

  static String getThemeEmpty(String language) {
    return getScienceEmpty(language);
  }

  static String getAsmaReflectionHeading(String language) {
    return switch (language) {
      'id' => 'Mengingat nama ini',
      'en' => 'Remembering this name',
      'zh' => '记念此名',
      'ja' => 'この御名を思う',
      'ur' => 'اس نام کو یاد کرنا',
      _ => 'Remembering this name',
    };
  }

  static String getAsmaLoadError(String language) {
    return switch (language) {
      'id' =>
        'Katalog Asmaul Husna tidak dapat dimuat. Hentikan aplikasi, lalu jalankan ulang dari awal (flutter run). Hot reload tidak memuat berkas baru.',
      'en' =>
        'Could not load the Names of Allah catalog. Stop the app and run a full rebuild (flutter run). Hot reload does not bundle new files.',
      'zh' => '无法加载真主美名目录。请停止应用并完整重新安装（flutter run）。热重载不会打包新文件。',
      'ja' =>
        'アッラーの美名の目録を読み込めませんでした。アプリを停止し、完全に再ビルドしてください（flutter run）。ホットリロードでは新しいファイルは含まれません。',
      'ur' => 'اللہ کے ناموں کا کیٹلاگ لوڈ نہیں ہو سکا۔ ایپ بند کریں اور مکمل rebuild کریں (flutter run)۔ Hot reload نئی فائلیں شامل نہیں کرتا۔',
      _ =>
        'Could not load the Names of Allah catalog. Stop the app and run a full rebuild (flutter run).',
    };
  }

  static String getExploreScrollHint(String language) {
    return switch (language) {
      'id' => 'Gulir untuk melihat lebih banyak',
      'en' => 'Scroll for more',
      'zh' => '向上滑动查看更多',
      'ja' => 'スクロールして続きを見る',
      'ur' => 'مزید کے لیے اسکرول کریں',
      _ => 'Scroll for more',
    };
  }

  static String getJuzAmmaTitle(String language) {
    return switch (language) {
      'id' => 'Juz Amma',
      'en' => 'Juz Amma',
      'zh' => '阿玛章',
      'ja' => 'ジュズ・アンマー',
      'ur' => 'پارہ عم',
      _ => 'Juz Amma',
    };
  }

  static String getJuzAmmaSubtitle(String language) {
    return switch (language) {
      'id' => 'Juz Amma — hafalan surat pendek (Juz 30)',
      'en' => 'Juz Amma — memorize the short surahs (Juz 30)',
      'zh' => '阿玛章 — 背诵短章（第30卷）',
      'ja' => 'ジュズ・アンマー — 短いスーラの暗誦（第30ジュズ）',
      'ur' => 'پارہ عم — چھوٹی سورتیں حفظ کریں (پارہ 30)',
      _ => 'Juz Amma — memorize the short surahs (Juz 30)',
    };
  }

  /// Juz 30 is commonly called Juz Amma in the app UI.
  static String getJuzTitle(String language, int juzNo) {
    if (juzNo == 30) {
      return getJuzAmmaTitle(language);
    }
    return switch (language) {
      'id' => 'Juz $juzNo',
      'en' => 'Juz $juzNo',
      'zh' => '第$juzNo卷',
      'ja' => '第$juzNoジュズ',
      'ur' => 'پارہ $juzNo',
      _ => 'Juz $juzNo',
    };
  }

  static String formatJuzReaderSubtitle(
    String language,
    int ayahCount,
    String firstSurahName,
    String lastSurahName,
  ) {
    final range = '$firstSurahName → $lastSurahName';
    if (ayahCount <= 0) return range;
    return switch (language) {
      'id' => '$ayahCount ayah · $range',
      'zh' => '$ayahCount 节 · $range',
      'ja' => '$ayahCount 節 · $range',
      'ur' => '$ayahCount آیات · $range',
      _ => '$ayahCount ayah · $range',
    };
  }

  static String getJuzAmmaMethodTip(String language) {
    return switch (language) {
      'id' =>
        'Metode terstruktur: hari biasa hafalan baru (1 unit), Jumat setoran (mengulang), lalu beberapa hari memantapkan (tahsin). Setoran Jumat muncul otomatis di kartu tugas. Konsisten setiap hari.',
      'en' =>
        'Structured method: weekdays for new memorization (one unit), Friday setoran (review), then a few tahsin days to strengthen. Friday setoran appears in the task card. Stay consistent.',
      'zh' => '结构化方法：平日背新内容（一个单元），周五复习（setoran），随后几天塔辛巩固。周五复习自动显示在任务卡片。每天坚持。',
      'ja' =>
        '構成された方法：平日は新しい暗誦（1単位）、金曜は復習（セットラン）、その後数日タフスィーンで定着。金曜の復習はタスクカードに表示されます。毎日続けましょう。',
      'ur' => 'منظم طریقہ: ہفتے کے دنوں میں نیا حفظ (ایک حصہ)، جمعہ کو سماعت (دہرائی)، پھر پختگی کے لیے چند دن تحسین۔ جمعہ کی سماعت ٹاسک کارڈ میں نظر آتی ہے۔ باقاعدگی برقرار رکھیں۔',
      _ =>
        'Structured method: weekdays for new units, Friday setoran, then tahsin days.',
    };
  }

  static String getJuzAmmaModeProgram(String language) {
    return switch (language) {
      'id' => 'Program',
      'en' => 'Program',
      'zh' => '计划模式',
      'ja' => 'プログラム',
      'ur' => 'پروگرام',
      _ => 'Program',
    };
  }

  static String getJuzAmmaModeFree(String language) {
    return switch (language) {
      'id' => 'Bebas',
      'en' => 'Free',
      'zh' => '自由模式',
      'ja' => '自由',
      'ur' => 'آزاد',
      _ => 'Free',
    };
  }

  static String getJuzAmmaStartProgram(String language) {
    return switch (language) {
      'id' => 'Mulai program',
      'en' => 'Start program',
      'zh' => '开始计划',
      'ja' => 'プログラムを始める',
      'ur' => 'پروگرام شروع کریں',
      _ => 'Start program',
    };
  }

  static String getJuzAmmaTodayNew(String language) {
    return switch (language) {
      'id' => 'Hafalan baru hari ini',
      'en' => 'Today\'s new memorization',
      'zh' => '今日新背',
      'ja' => '今日の新しい暗誦',
      'ur' => 'آج کا نیا حفظ',
      _ => 'Today\'s new memorization',
    };
  }

  static String getJuzAmmaTodayMurojaah(String language) {
    return switch (language) {
      'id' => 'Setoran Jumat',
      'en' => 'Friday setoran',
      'zh' => '周五复习',
      'ja' => '金曜セットラン',
      'ur' => 'جمعہ کی سماعت',
      _ => 'Friday setoran',
    };
  }

  static String getJuzAmmaFridaySetoranHint(String language) {
    return switch (language) {
      'id' => 'Ulang semua hafalan yang sudah dipelajari minggu ini.',
      'en' => 'Review everything you memorized this week.',
      'zh' => '复习本周已背内容。',
      'ja' => '今週覚えた範囲を復習します。',
      'ur' => 'اس ہفتے حفظ کیا گیا سب کچھ دہرائیں۔',
      _ => 'Review this week\'s memorization.',
    };
  }

  static String getJuzAmmaTodayTahsin(String language, int day, int total) {
    return switch (language) {
      'id' => 'Memantapkan hafalan — hari $day dari $total',
      'en' => 'Strengthen memorization — day $day of $total',
      'zh' => '巩固背诵 — 第 $day / $total 天',
      'ja' => '定着の日 — $day / $total 日目',
      'ur' => 'حفظ پختہ کریں — دن $day از $total',
      _ => 'Strengthen — day $day of $total',
    };
  }

  static String getJuzAmmaProgramComplete(String language) {
    return switch (language) {
      'id' => 'Program selesai — terus ulang Juz Amma',
      'en' => 'Program complete — keep reviewing Juz Amma',
      'zh' => '计划完成 — 继续复习阿玛章',
      'ja' => 'プログラム完了 — ジュズ・アンマーを復習し続けましょう',
      'ur' => 'پروگرام مکمل — پارہ عم کی دہرائی جاری رکھیں',
      _ => 'Program complete — keep reviewing',
    };
  }

  static String getJuzAmmaOpenTarget(String language) {
    return switch (language) {
      'id' => 'Buka hafalan hari ini',
      'en' => 'Open today\'s lesson',
      'zh' => '打开今日内容',
      'ja' => '今日の範囲を開く',
      'ur' => 'آج کا سبق کھولیں',
      _ => 'Open today\'s lesson',
    };
  }

  static String getJuzAmmaOpenFridaySetoran(String language) {
    return switch (language) {
      'id' => 'Mulai setoran Jumat',
      'en' => 'Start Friday setoran',
      'zh' => '开始周五复习',
      'ja' => '金曜セットランを始める',
      'ur' => 'جمعہ کی سماعت شروع کریں',
      _ => 'Start Friday setoran',
    };
  }

  static String getJuzAmmaLibrarySummaryAction(String language) {
    return switch (language) {
      'id' => 'Buka program hafalan',
      'en' => 'Open memorization program',
      'zh' => '打开背诵计划',
      'ja' => '暗誦プログラムを開く',
      'ur' => 'حفظ کا پروگرام کھولیں',
      _ => 'Open memorization program',
    };
  }

  static String getJuzAmmaLibraryTodayLine(String language, String detail) {
    return switch (language) {
      'id' => 'Hari ini: $detail',
      'en' => 'Today: $detail',
      'zh' => '今日：$detail',
      'ja' => '今日：$detail',
      'ur' => 'آج: $detail',
      _ => 'Today: $detail',
    };
  }

  static String formatJuzAmmaUnitShort(
    String language,
    String surahName,
    int unitNo,
  ) {
    return switch (language) {
      'id' => '$surahName (unit $unitNo)',
      'en' => '$surahName (unit $unitNo)',
      'zh' => '$surahName（第 $unitNo 单元）',
      'ja' => '$surahName（ユニット $unitNo）',
      'ur' => '$surahName (حصہ $unitNo)',
      _ => '$surahName (unit $unitNo)',
    };
  }

  static String getJuzAmmaLibraryFridaySetoranLine(
    String language,
    int done,
    int total,
  ) {
    return switch (language) {
      'id' => '[Jumat] Setoran: $done/$total surat minggu ini',
      'en' => '[Friday] Setoran: $done/$total surahs this week',
      'zh' => '[周五] 复习：本周 $done/$total 个苏拉',
      'ja' => '[金曜] セットラン：今週 $done/$total スーラ',
      'ur' => '[جمعہ] سماعت: اس ہفتے $done/$total سورتیں',
      _ => '[Friday] Setoran: $done/$total surahs this week',
    };
  }

  static String getFridaySetoranProgressSubtitle(
    String language,
    int done,
    int total,
  ) {
    return switch (language) {
      'id' =>
        '$done dari $total sudah ditandai — lihat centang di antrian setoran.',
      'en' =>
        '$done of $total marked done — see checkmarks in the setoran queue.',
      'zh' => '已标记 $done/$total — 在复习列表中查看勾选。',
      'ja' => '$done / $total 件済み — キューでチェックを確認。',
      'ur' => '$total میں سے $done مکمل — سماعت کی فہرست میں نشانات دیکھیں۔',
      _ => '$done of $total marked — see the setoran queue.',
    };
  }

  static String getFridaySetoranProgressTitle(String language) {
    return switch (language) {
      'id' => 'Progres setoran minggu ini',
      'en' => 'This week\'s setoran progress',
      'zh' => '本周复习进度',
      'ja' => '今週のセットラン進捗',
      'ur' => 'اس ہفتے کی سماعت کی پیش رفت',
      _ => 'This week\'s setoran progress',
    };
  }

  static String getLibraryProgramSectionTitle(String language) {
    return switch (language) {
      'id' => 'Program hafalan',
      'en' => 'Memorization program',
      'zh' => '背诵计划',
      'ja' => '暗誦プログラム',
      'ur' => 'حفظ کا پروگرام',
      _ => 'Memorization program',
    };
  }

  static String getLibraryReadingCollectionTitle(String language) {
    return switch (language) {
      'id' => 'Koleksi bacaan',
      'en' => 'Reading collection',
      'zh' => '阅读收藏',
      'ja' => '読書コレクション',
      'ur' => 'مطالعے کا مجموعہ',
      _ => 'Reading collection',
    };
  }

  static String getJuzAmmaLibraryFridaySetoranShort(
    String language,
    int done,
    int total,
  ) {
    return switch (language) {
      'id' => 'Setoran $done/$total',
      'en' => 'Setoran $done/$total',
      'zh' => '复习 $done/$total',
      'ja' => 'セットラン $done/$total',
      'ur' => 'سماعت $done/$total',
      _ => 'Setoran $done/$total',
    };
  }

  static String formatJuzAmmaLibraryCollapsedStrip(
    String language,
    int percent,
    String detail,
  ) {
    return switch (language) {
      'id' => 'Juz Amma · $percent% · $detail',
      'en' => 'Juz Amma · $percent% · $detail',
      'zh' => '阿玛章 · $percent% · $detail',
      'ja' => 'ジュズ・アンマー · $percent% · $detail',
      'ur' => 'پارہ عم · $percent% · $detail',
      _ => 'Juz Amma · $percent% · $detail',
    };
  }

  static String getJuzAmmaLibraryCollapseHint(String language) {
    return switch (language) {
      'id' => 'Ciutkan program hafalan',
      'en' => 'Collapse memorization program',
      'zh' => '收起背诵计划',
      'ja' => '暗誦プログラムを折りたたむ',
      'ur' => 'حفظ کا پروگرام سمیٹیں',
      _ => 'Collapse memorization program',
    };
  }

  static String getJuzAmmaLibraryExpandHint(String language) {
    return switch (language) {
      'id' => 'Buka program hafalan',
      'en' => 'Expand memorization program',
      'zh' => '展开背诵计划',
      'ja' => '暗誦プログラムを展開',
      'ur' => 'حفظ کا پروگرام پھیلائیں',
      _ => 'Expand memorization program',
    };
  }

  static String getFridaySetoranBannerTitle(String language) {
    return switch (language) {
      'id' => 'Hari Jumat — waktunya setoran',
      'en' => 'Friday — time for setoran',
      'zh' => '周五 — 复习时间',
      'ja' => '金曜 — セットランの日',
      'ur' => 'جمعہ — سبق سنانے کا دن',
      _ => 'Friday — time for setoran',
    };
  }

  static String getFridaySetoranBannerBody(String language, int pending) {
    return switch (language) {
      'id' =>
        '$pending hafalan minggu ini belum disetor. Latihan mandiri — bukan pengganti guru.',
      'en' =>
        '$pending items from this week not yet setoran. Self-practice — not a substitute for a teacher.',
      'zh' => '本周还有 $pending 项未复习。自主练习，不能替代老师。',
      'ja' => '今週 $pending 件が未セットラン。自主練習であり、師匠の代わりにはなりません。',
      'ur' => 'اس ہفتے کے $pending حصے ابھی سنائے نہیں گئے۔ یہ ذاتی مشق ہے — استاد کا متبادل نہیں۔',
      _ => '$pending items pending setoran this week.',
    };
  }

  static String getFridaySetoranScreenTitle(String language) {
    return switch (language) {
      'id' => 'Setoran Jumat',
      'en' => 'Friday setoran',
      'zh' => '周五复习',
      'ja' => '金曜セットラン',
      'ur' => 'جمعہ کو سبق سنانا',
      _ => 'Friday setoran',
    };
  }

  static String getFridaySetoranQueueEmpty(String language) {
    return switch (language) {
      'id' =>
        'Belum ada hafalan untuk disetor. Tandai ayat yang sudah dihafal di daftar surah Juz Amma.',
      'en' =>
        'Nothing to setoran yet. Mark memorized ayahs on the Juz Amma surah list.',
      'zh' => '暂无可复习内容。请在 Juz Amma 列表中标记已背经文。',
      'ja' => 'セットランする項目がありません。Juz Amma で暗誦済みの節をマークしてください。',
      'ur' => 'ابھی سنانے کے لیے کچھ نہیں۔ پارہ عمّ کی سورتوں کی فہرست میں حفظ شدہ آیات نشان زد کریں۔',
      _ => 'Nothing to setoran yet. Mark memorized ayahs in Juz Amma.',
    };
  }

  static String getFridaySetoranQueueHint(String language) {
    return switch (language) {
      'id' =>
        'Ulang hafalan Sabtu–Kamis minggu ini. Tandai "sudah disetor" setelah latihan (catatan pribadi).',
      'en' =>
        'Review Sat–Thu memorization. Mark "setoran done" after practice (personal note).',
      'zh' => '复习本周六至周四内容。练习后可标记“已复习”（个人记录）。',
      'ja' => '土〜木曜の暗誦を復習。練習後に「済み」とマーク（個人メモ）。',
      'ur' => 'ہفتہ تا جمعرات کا حفظ دہرائیں۔ مشق کے بعد "سنا دیا" نشان زد کریں (ذاتی نوٹ)۔',
      _ => 'Review this week\'s units. Mark done after self-practice.',
    };
  }

  static String getFridaySetoranDone(String language) {
    return switch (language) {
      'id' => 'Sudah disetor',
      'en' => 'Setoran done',
      'zh' => '已复习',
      'ja' => 'セットラン済み',
      'ur' => 'سنا دیا',
      _ => 'Setoran done',
    };
  }

  static String getFridaySetoranMarkDone(String language) {
    return switch (language) {
      'id' => 'Tandai sudah disetor',
      'en' => 'Mark setoran done',
      'zh' => '标记已复习',
      'ja' => 'セットラン済みにする',
      'ur' => 'سنا دیا نشان زد کریں',
      _ => 'Mark setoran done',
    };
  }

  static String getFridaySetoranUnmark(String language) {
    return switch (language) {
      'id' => 'Batalkan tanda setoran',
      'en' => 'Undo setoran mark',
      'zh' => '取消复习标记',
      'ja' => 'マークを取り消す',
      'ur' => 'سنانے کا نشان ہٹائیں',
      _ => 'Undo setoran mark',
    };
  }

  static String getSetoranSessionTitle(String language) {
    return switch (language) {
      'id' => 'Mode setoran',
      'en' => 'Setoran mode',
      'zh' => '复习模式',
      'ja' => 'セットランモード',
      'ur' => 'سبق سنانے کا موڈ',
      _ => 'Setoran mode',
    };
  }

  static String getSetoranHideText(String language) {
    return switch (language) {
      'id' => 'Sembunyikan teks',
      'en' => 'Hide text',
      'zh' => '隐藏文字',
      'ja' => '文字を隠す',
      'ur' => 'متن چھپائیں',
      _ => 'Hide text',
    };
  }

  static String getSetoranShowText(String language) {
    return switch (language) {
      'id' => 'Tampilkan teks',
      'en' => 'Show text',
      'zh' => '显示文字',
      'ja' => '文字を表示',
      'ur' => 'متن دکھائیں',
      _ => 'Show text',
    };
  }

  static String getSetoranPlayAyah(String language) {
    return switch (language) {
      'id' => 'Putar audio ayat',
      'en' => 'Play ayah audio',
      'zh' => '播放经文音频',
      'ja' => '音節を再生',
      'ur' => 'آیت کی آڈیو چلائیں',
      _ => 'Play ayah audio',
    };
  }

  static String getSetoranNextAyah(String language) {
    return switch (language) {
      'id' => 'Ayat berikutnya',
      'en' => 'Next ayah',
      'zh' => '下一节',
      'ja' => '次の節',
      'ur' => 'اگلی آیت',
      _ => 'Next ayah',
    };
  }

  static String getSetoranPrevAyah(String language) {
    return switch (language) {
      'id' => 'Ayat sebelumnya',
      'en' => 'Previous ayah',
      'zh' => '上一节',
      'ja' => '前の節',
      'ur' => 'پچھلی آیت',
      _ => 'Previous ayah',
    };
  }

  static String getSetoranTeacherNote(String language) {
    return switch (language) {
      'id' =>
        'Catatan mandiri — setoran ke guru tetap dilakukan di luar aplikasi.',
      'en' =>
        'Self-practice only — setoran with a teacher happens outside the app.',
      'zh' => '自主练习记录，向老师复习请在应用外进行。',
      'ja' => '自主練習の記録です。師匠へのセットランはアプリ外で行ってください。',
      'ur' => 'صرف ذاتی مشق — استاد کو سبق سنانا ایپ سے باہر ہوتا ہے۔',
      _ => 'Self-practice note — teacher setoran is outside the app.',
    };
  }

  static String getSetoranFadeModeHint(String language) {
    return switch (language) {
      'id' =>
        'Baca dari hafalan — teks samar seperti sketsa. Ketuk Cek bacaan, baca ayat, lalu Selesai cek. Benar = tebal jelas; salah = merah.',
      'en' =>
        'Recite from memory — faint sketch text. Tap Check recitation, recite, then Finish check. Correct = bold; wrong = red.',
      'zh' => '凭记忆诵读 — 淡影文字。点核对诵读，诵读后点完成。正确加粗，错误变红。',
      'ja' => '暗誦で読む — 薄い文字。読みチェック→読む→完了。正しければ太字、誤りは赤。',
      'ur' => 'زبانی پڑھیں — متن ہلکا دکھایا گیا ہے۔ تلاوت جانچیں پر ٹیپ کریں، تلاوت کریں، پھر جانچ مکمل کریں۔ درست = گہرا؛ غلط = سرخ۔',
      _ =>
        'Recite from memory. Check recitation, then finish. Correct = bold; wrong = red.',
    };
  }

  static String getSetoranCheckOnlyHint(String language) {
    return switch (language) {
      'id' => 'Atau pakai Sudah benar / Perlu ulang jika tanpa internet',
      'en' => 'Or use Already correct / Need repeat when offline',
      'zh' => '无网络时可用手动标记',
      'ja' => 'オフライン時は手動で判定できます',
      'ur' => 'یا آف لائن ہونے پر "پہلے سے درست" / "دہرانا ہے" استعمال کریں',
      _ => 'Or mark manually when offline',
    };
  }

  static String getSetoranRecordingActiveHint(String language) {
    return switch (language) {
      'id' => 'Sedang merekam — ketuk Stop rekam saat selesai',
      'en' => 'Recording — tap Stop when finished',
      'zh' => '正在录音 — 完成后点停止',
      'ja' => '録音中 — 終わったら停止をタップ',
      'ur' => 'ریکارڈنگ جاری ہے — مکمل ہونے پر روکیں پر ٹیپ کریں',
      _ => 'Recording — tap Stop when finished',
    };
  }

  static String getSetoranRecordingSavedThenCheck(String language) {
    return switch (language) {
      'id' => 'Rekaman tersimpan — putar ulang atau ketuk Cek bacaan',
      'en' => 'Recording saved — replay or tap Check recitation',
      'zh' => '录音已保存 — 回放或点核对诵读',
      'ja' => '録音を保存 — 再生するか読みチェックをタップ',
      'ur' => 'ریکارڈنگ محفوظ ہو گئی — دوبارہ سنیں یا تلاوت جانچیں پر ٹیپ کریں',
      _ => 'Recording saved — replay or check recitation',
    };
  }

  static String getSetoranCheckRecitation(String language) {
    return switch (language) {
      'id' => 'Cek bacaan',
      'en' => 'Check recitation',
      'zh' => '核对诵读',
      'ja' => '読みをチェック',
      'ur' => 'تلاوت جانچیں',
      _ => 'Check recitation',
    };
  }

  static String getSetoranCheckListeningHint(String language) {
    return switch (language) {
      'id' =>
        'Baca ayat sekarang — teks akan tebal jika cocok, merah jika salah',
      'en' => 'Recite the ayah now — text turns bold if correct, red if wrong',
      'zh' => '请诵读本节 — 正确则加粗，错误则变红',
      'ja' => '節を読んでください — 正しければ太字、誤りは赤',
      'ur' => 'اب آیت کی تلاوت کریں — درست ہونے پر متن گہرا، غلط ہونے پر سرخ ہو جائے گا',
      _ => 'Recite now — bold if correct, red if wrong',
    };
  }

  static String getSetoranFinishCheck(String language) {
    return switch (language) {
      'id' => 'Selesai cek',
      'en' => 'Finish check',
      'zh' => '完成核对',
      'ja' => 'チェック完了',
      'ur' => 'جانچ مکمل کریں',
      _ => 'Finish check',
    };
  }

  static String formatSetoranHeardTranscript(String language, String text) {
    return switch (language) {
      'id' => 'Terdeteksi: $text',
      'en' => 'Heard: $text',
      'zh' => '识别到：$text',
      'ja' => '認識：$text',
      'ur' => 'سنا گیا: $text',
      _ => 'Heard: $text',
    };
  }

  static String formatSetoranMatchScore(String language, double score) {
    final pct = (score * 100).round();
    return switch (language) {
      'id' => 'Kemiripan: $pct%',
      'en' => 'Match: $pct%',
      'zh' => '匹配度：$pct%',
      'ja' => '一致度：$pct%',
      'ur' => 'مطابقت: $pct%',
      _ => 'Match: $pct%',
    };
  }

  static String getSetoranAfterPlaybackCheckHint(String language) {
    return switch (language) {
      'id' =>
        'Sudah dengar rekaman? Ketuk Cek bacaan dan baca ayat sekali lagi',
      'en' => 'Heard your recording? Tap Check recitation and recite once more',
      'zh' => '听完录音？点核对诵读并再读一遍',
      'ja' => '録音を聞き終えたら読みチェックで再度読んでください',
      'ur' => 'اپنی ریکارڈنگ سن لی؟ تلاوت جانچیں پر ٹیپ کریں اور ایک بار پھر تلاوت کریں',
      _ => 'Heard recording? Tap Check recitation and recite again',
    };
  }

  static String getSetoranSpeechChecking(String language) {
    return switch (language) {
      'id' => 'Memeriksa bacaan...',
      'en' => 'Checking recitation...',
      'zh' => '正在核对诵读...',
      'ja' => '読みを確認中...',
      'ur' => 'تلاوت جانچی جا رہی ہے...',
      _ => 'Checking recitation...',
    };
  }

  static String getSetoranSpeechCorrect(String language) {
    return switch (language) {
      'id' => 'Bacaan cocok — ayat menjadi jelas',
      'en' => 'Recitation matched — ayah revealed',
      'zh' => '诵读匹配 — 经文已显示',
      'ja' => '一致 — 節を表示しました',
      'ur' => 'تلاوت درست ہے — آیت ظاہر کر دی گئی',
      _ => 'Recitation matched — ayah revealed',
    };
  }

  static String getSetoranSpeechRetry(String language) {
    return switch (language) {
      'id' => 'Bacaan belum cocok — coba ulang',
      'en' => 'Recitation did not match — try again',
      'zh' => '诵读未匹配 — 请重试',
      'ja' => '一致しません — やり直してください',
      'ur' => 'تلاوت مطابق نہیں — دوبارہ کوشش کریں',
      _ => 'Recitation did not match — try again',
    };
  }

  static String getSetoranSpeechUncertain(String language) {
    return switch (language) {
      'id' => 'Suara tidak jelas — tandai manual atau rekam ulang',
      'en' => 'Could not hear clearly — mark manually or record again',
      'zh' => '听不清楚 — 请手动标记或重新录音',
      'ja' => '聞き取れません — 手動で判定するか再録音してください',
      'ur' => 'واضح طور پر سنائی نہیں دیا — خود نشان زد کریں یا دوبارہ ریکارڈ کریں',
      _ => 'Could not hear clearly — mark manually or record again',
    };
  }

  static String getSetoranSpeechUnavailable(String language) {
    return switch (language) {
      'id' => 'Pengenalan suara tidak tersedia — gunakan tandai manual',
      'en' => 'Speech recognition unavailable — use manual marking',
      'zh' => '语音识别不可用 — 请手动标记',
      'ja' => '音声認識が使えません — 手動で判定してください',
      'ur' => 'آواز کی شناخت دستیاب نہیں — خود نشان زد کریں',
      _ => 'Speech recognition unavailable — mark manually',
    };
  }

  static String getSetoranSpeechOnlineHint(String language) {
    return switch (language) {
      'id' =>
        'Cek bacaan pakai internet (Wi‑Fi/data). Arab offline tidak wajib di Pixel.',
      'en' =>
        'Check recitation needs internet (Wi‑Fi/data). Offline Arabic is optional on Pixel.',
      'zh' => '核对诵读需要网络。Pixel 上阿拉伯语离线包不是必需的。',
      'ja' => '読みチェックはインターネットが必要です。オフラインアラビア語は必須ではありません。',
      'ur' => 'تلاوت جانچنے کے لیے انٹرنیٹ (Wi‑Fi/ڈیٹا) درکار ہے۔ Pixel پر آف لائن عربی اختیاری ہے۔',
      _ => 'Check recitation needs internet. Offline Arabic pack is optional.',
    };
  }

  static String getSetoranSpeechArabicRequired(String language) {
    return switch (language) {
      'id' =>
        'Paket suara Arab belum terpasang. Tidak perlu ubah bahasa sistem — cukup tambah Arab di pengenalan suara Google (lihat petunjuk di atas). Atau gunakan Sudah benar / Perlu ulang.',
      'en' =>
        'Arabic voice pack is not installed. No need to change system language — add Arabic in Google voice input only, or mark manually.',
      'zh' => '未安装阿拉伯语语音包。无需更改系统语言 — 仅在 Google 语音输入中添加阿拉伯语，或手动标记。',
      'ja' =>
        'アラビア語の音声パックがありません。システム言語は変更不要 — Google 音声入力にアラビア語を追加するか、手動で判定してください。',
      'ur' => 'عربی وائس پیک انسٹال نہیں ہے۔ سسٹم کی زبان بدلنے کی ضرورت نہیں — صرف Google وائس ان پٹ میں عربی شامل کریں، یا خود نشان زد کریں۔',
      _ =>
        'Arabic voice pack is not installed. Add Arabic in voice input settings, or mark manually.',
    };
  }

  /// Shown when Arabic STT pack is missing — clarifies voice-only setup.
  static String getSetoranArabicVoiceSetupHint(String language) {
    return switch (language) {
      'id' =>
        'Arab sudah dipilih di Google voice typing? Cek bacaan pakai internet '
            '(Wi‑Fi/data) — paket offline Arab sering tidak ada di Pixel, itu normal.',
      'en' =>
        'Auto check needs an Arabic voice pack (not a system language change). '
            'New Gboard builds often hide Languages — use the steps below.',
      'zh' => '自动核对需要阿拉伯语语音包。新版 Gboard 可能没有 Languages 菜单 — 请按下方步骤操作。',
      'ja' => '自動チェックにはアラビア語音声パックが必要です。'
          '新しい Gboard では Languages がない場合があります — 下の手順を参照。',
      'ur' => 'خودکار جانچ کے لیے عربی وائس پیک درکار ہے (سسٹم کی زبان بدلنا نہیں)۔ '
          'نئے Gboard ورژنز میں اکثر Languages نظر نہیں آتا — نیچے دیے گئے مراحل دیکھیں۔',
      _ => 'Auto check needs Arabic voice input. See steps below.',
    };
  }

  static String getSetoranArabicVoiceSetupSteps(String language) {
    return switch (language) {
      'id' => 'Pixel & Samsung (tanpa ubah bahasa HP):\n\n'
          'A) Google voice typing (paling umum)\n'
          'Settings → System → Languages & input\n'
          '→ On-screen keyboard → Google voice typing\n'
          '→ Offline speech recognition → tab All\n'
          '→ centang Arabic (Saudi Arabia) / العربية (السعودية)\n'
          '  (paling cocok untuk bacaan Qur\'an; Egypt juga OK)\n\n'
          'Offline speech: Arab sering TIDAK ada di daftar download Pixel — '
          'abaikan, cukup langkah A + internet saat Cek bacaan.\n\n'
          'B) Lewat tile Google\n'
          'Settings → Google → All services\n'
          '→ Search, Assistant & Voice → Voice\n'
          '→ Offline speech recognition → Arabic\n\n'
          'C) Samsung khusus\n'
          'Settings → General management\n'
          '→ Keyboard list and default → Google voice typing\n'
          '→ Offline speech recognition / Add language\n\n'
          'D) Update dulu\n'
          'Play Store: update Google, Gboard, '
          'Speech Services by Google\n\n'
          'Setelah download: kembali ke app → ketuk Cek lagi.',
      'en' => 'Pixel & Samsung (no system language change):\n\n'
          'A) Google voice typing\n'
          'Settings → System → Languages & input\n'
          '→ On-screen keyboard → Google voice typing\n'
          '→ Offline speech recognition → All\n'
          '→ Arabic (Saudi Arabia) preferred for Qur\'an\n\n'
          'B) Google settings tile\n'
          'Settings → Google → Search, Assistant & Voice → Voice\n'
          '→ Offline speech recognition → Arabic\n\n'
          'C) Samsung\n'
          'Settings → General management → Keyboard list and default\n'
          '→ Google voice typing → Offline speech recognition\n\n'
          'D) Update Google, Gboard, Speech Services by Google\n\n'
          'Then return here and tap Check again.',
      'zh' => 'Pixel 与 Samsung：\n'
          '设置 → 系统 → 语言和输入法 → 屏幕键盘 → Google 语音输入\n'
          '→ 离线语音识别 → 全部 → 下载阿拉伯语\n\n'
          '或：设置 → Google → 语音 → 离线语音识别\n\n'
          '完成后返回应用点“重新检测”。',
      'ja' => 'Pixel / Samsung:\n'
          '設定 → システム → 言語と入力 → 画面キーボード\n'
          '→ Google 音声入力 → オフライン音声認識 → アラビア語\n\n'
          'または 設定 → Google → 音声 → オフライン音声認識\n\n'
          '戻って「再確認」をタップ。',
      'ur' => 'Pixel اور Samsung (سسٹم کی زبان بدلے بغیر):\n\n'
          'A) Google وائس ٹائپنگ\n'
          'Settings → System → Languages & input\n'
          '→ On-screen keyboard → Google voice typing\n'
          '→ Offline speech recognition → All\n'
          '→ قرآن کے لیے Arabic (Saudi Arabia) بہتر ہے\n\n'
          'B) Google ترتیبات\n'
          'Settings → Google → Search, Assistant & Voice → Voice\n'
          '→ Offline speech recognition → Arabic\n\n'
          'C) Samsung\n'
          'Settings → General management → Keyboard list and default\n'
          '→ Google voice typing → Offline speech recognition\n\n'
          'D) Google، Gboard اور Speech Services by Google اپ ڈیٹ کریں\n\n'
          'پھر یہاں واپس آ کر دوبارہ جانچیں پر ٹیپ کریں۔',
      _ => 'Settings → Languages & input → Google voice typing\n'
          '→ Offline speech recognition → Arabic',
    };
  }

  static String getSetoranArabicVoiceOpenSettings(String language) {
    return switch (language) {
      'id' => 'Buka pengaturan suara',
      'en' => 'Open voice settings',
      'zh' => '打开语音设置',
      'ja' => '音声設定を開く',
      'ur' => 'وائس ترتیبات کھولیں',
      _ => 'Open voice settings',
    };
  }

  static String getSetoranArabicVoiceRecheck(String language) {
    return switch (language) {
      'id' => 'Cek lagi',
      'en' => 'Check again',
      'zh' => '重新检测',
      'ja' => '再確認',
      'ur' => 'دوبارہ جانچیں',
      _ => 'Check again',
    };
  }

  static String getSetoranArabicVoiceReady(String language, String locale) {
    return switch (language) {
      'id' => 'Suara Arab siap ($locale) — Cek bacaan bisa dipakai',
      'en' => 'Arabic voice ready ($locale) — you can check recitation',
      'zh' => '阿拉伯语语音已就绪（$locale）— 可以核对诵读',
      'ja' => 'アラビア語音声の準備完了（$locale）',
      'ur' => 'عربی آواز تیار ہے ($locale) — آپ تلاوت جانچ سکتے ہیں',
      _ => 'Arabic voice ready ($locale)',
    };
  }

  static String getSetoranArabicVoiceRecheckOk(String language, String locale) {
    return switch (language) {
      'id' => 'Terdeteksi: $locale — silakan Cek bacaan',
      'en' => 'Detected: $locale — tap Check recitation',
      'zh' => '已检测到：$locale — 请点核对诵读',
      'ja' => '検出：$locale — 読みチェックをタップ',
      'ur' => 'شناخت ہوئی: $locale — تلاوت جانچیں پر ٹیپ کریں',
      _ => 'Detected: $locale',
    };
  }

  static String getSetoranArabicVoiceRecheckFail(String language) {
    return switch (language) {
      'id' =>
        'Belum terdeteksi — tambah Arabic (Saudi Arabia) di Google voice typing, lalu Cek lagi',
      'en' =>
        'Not detected yet — add Arabic (Saudi Arabia) in Google voice typing, then Check again',
      'zh' => '未检测到 — 请在 Google 语音输入中添加阿拉伯语后重新检测',
      'ja' => '未検出 — Google 音声入力でアラビア語を追加して再確認',
      'ur' => 'ابھی شناخت نہیں ہوئی — Google وائس ٹائپنگ میں Arabic (Saudi Arabia) شامل کریں، پھر دوبارہ جانچیں',
      _ => 'Arabic voice not detected yet',
    };
  }

  static String getSetoranArabicVoiceBlockedTitle(String language) {
    return switch (language) {
      'id' => 'Suara Arab belum siap',
      'en' => 'Arabic voice not ready',
      'zh' => '阿拉伯语语音未就绪',
      'ja' => 'アラビア語音声が未設定',
      'ur' => 'عربی آواز تیار نہیں',
      _ => 'Arabic voice not ready',
    };
  }

  static String getSetoranArabicVoiceBlockedBody(String language) {
    return switch (language) {
      'id' => 'HP belum mendeteksi bahasa Arab untuk pengenalan suara. '
          'Pasang dulu di Google voice typing (Arabic Saudi Arabia), ketuk Cek lagi, '
          'baru pakai Cek bacaan. Atau gunakan Sudah benar / Perlu ulang manual.',
      'en' => 'This device has not registered Arabic for speech recognition. '
          'Add Arabic (Saudi Arabia) in Google voice typing, tap Check again, '
          'then use Check recitation — or mark manually.',
      'zh' => '设备尚未注册阿拉伯语语音识别。请先添加阿拉伯语并重新检测，或手动标记。',
      'ja' => '端末がアラビア語音声認識を検出していません。設定後に再確認するか、手動で判定してください。',
      'ur' => 'اس ڈیوائس نے آواز کی شناخت کے لیے عربی رجسٹر نہیں کی۔ '
          'Google وائس ٹائپنگ میں Arabic (Saudi Arabia) شامل کریں، دوبارہ جانچیں پر ٹیپ کریں، '
          'پھر تلاوت جانچیں استعمال کریں — یا خود نشان زد کریں۔',
      _ => 'Add Arabic voice input first, or mark manually.',
    };
  }

  static String getSetoranArabicVoiceShowSteps(String language) {
    return switch (language) {
      'id' => 'Lihat langkah',
      'en' => 'See steps',
      'zh' => '查看步骤',
      'ja' => '手順を見る',
      'ur' => 'مراحل دیکھیں',
      _ => 'See steps',
    };
  }

  static String getSetoranTajwidClean(String language) {
    return switch (language) {
      'id' => 'Tajwid: tidak ada catatan khusus',
      'en' => 'Tajweed: no specific notes',
      'zh' => '塔吉维德：无特别说明',
      'ja' => 'タジウィード：特記事項なし',
      'ur' => 'تجوید: کوئی خاص نوٹ نہیں',
      _ => 'Tajweed: no specific notes',
    };
  }

  static String formatSetoranTajwidIssueCount(String language, int count) {
    return switch (language) {
      'id' => '$count catatan tajwid — ketuk untuk detail',
      'en' => '$count tajweed notes — tap for details',
      'zh' => '$count 条塔吉维德说明 — 点击查看',
      'ja' => 'タジウィードの注意 $count 件 — タップで詳細',
      'ur' => 'تجوید کے $count نوٹ — تفصیل کے لیے ٹیپ کریں',
      _ => '$count tajweed notes — tap for details',
    };
  }

  static String getSetoranTajwidPerWord(String language) {
    return switch (language) {
      'id' => 'Per kata',
      'en' => 'Per word',
      'zh' => '逐词',
      'ja' => '単語ごと',
      'ur' => 'ہر لفظ',
      _ => 'Per word',
    };
  }

  static String getSetoranTajwidLaamShams(String language) {
    return switch (language) {
      'id' => 'Lam Syamsiyah',
      'en' => 'Lam shamsiyah',
      'zh' => '太阳 Lam',
      'ja' => '太陽のラーム',
      'ur' => 'لام شمسیہ',
      _ => 'Lam shamsiyah',
    };
  }

  static String getSetoranTajwidGhunnah(String language) {
    return switch (language) {
      'id' => 'Ghunnah',
      'en' => 'Ghunnah',
      'zh' => '鼻音',
      'ja' => 'グンナ',
      'ur' => 'غنہ',
      _ => 'Ghunnah',
    };
  }

  static String getSetoranTajwidMajor(String language) {
    return switch (language) {
      'id' => 'Utama',
      'en' => 'Major',
      'zh' => '主要',
      'ja' => '重要',
      'ur' => 'اہم',
      _ => 'Major',
    };
  }

  static String getSetoranTajwidMinor(String language) {
    return switch (language) {
      'id' => 'Ringan',
      'en' => 'Minor',
      'zh' => '次要',
      'ja' => '軽微',
      'ur' => 'معمولی',
      _ => 'Minor',
    };
  }

  static String getSetoranTajwidExpected(String language) {
    return switch (language) {
      'id' => 'Diharapkan',
      'en' => 'Expected',
      'zh' => '期望',
      'ja' => '期待',
      'ur' => 'متوقع',
      _ => 'Expected',
    };
  }

  static String getSetoranTajwidHeard(String language) {
    return switch (language) {
      'id' => 'Terdengar',
      'en' => 'Heard',
      'zh' => '听到',
      'ja' => '認識',
      'ur' => 'سنا گیا',
      _ => 'Heard',
    };
  }

  static String getSetoranTajwidMadLazimRush(String language) {
    return switch (language) {
      'id' =>
        'Bacaan mungkin terlalu cepat. Mad lazim wajib 6 harakat — lebih panjang dari mad lainnya.',
      'en' =>
        'Recitation may be too fast. Madd lazim requires 6 counts — longer than other madd.',
      'zh' => '诵读可能过快。必要长音需 6 拍。',
      'ja' => '読みが速すぎる可能性があります。ラズムは6拍必要です。',
      'ur' => 'تلاوت شاید بہت تیز ہے۔ مدِ لازم میں 6 حرکات درکار ہیں — دوسری مدوں سے لمبا۔',
      _ => 'Recitation may be too fast for madd lazim.',
    };
  }

  static String getSurahHeaderQulPreviewBadge(String language) {
    return switch (language) {
      'id' => 'Mockup QUL',
      'en' => 'QUL preview',
      'zh' => 'QUL 预览',
      'ja' => 'QULプレビュー',
      'ur' => 'QUL پیش نظارہ',
      _ => 'QUL preview',
    };
  }

  static String getSurahHeaderAboutSurah(String language) {
    return switch (language) {
      'id' => 'Tentang surat',
      'en' => 'About this surah',
      'zh' => '关于此章',
      'ja' => 'このスーラについて',
      'ur' => 'اس سورہ کے بارے میں',
      _ => 'About this surah',
    };
  }

  static String getSurahHeaderLangEnglish(String language) {
    return switch (language) {
      'id' => 'Bahasa Inggris',
      'en' => 'English',
      'zh' => '英语',
      'ja' => '英語',
      'ur' => 'انگریزی',
      _ => 'English',
    };
  }

  static String getSurahHeaderLangUrdu(String language) {
    return switch (language) {
      'id' => 'Bahasa Urdu',
      'en' => 'Urdu',
      'zh' => '乌尔都语',
      'ja' => 'ウルドゥー語',
      'ur' => 'اردو',
      _ => 'Urdu',
    };
  }

  static String getSurahHeaderLangIndonesian(String language) {
    return switch (language) {
      'id' => 'Bahasa Indonesia',
      'en' => 'Indonesian',
      'zh' => '印尼语',
      'ja' => 'インドネシア語',
      'ur' => 'انڈونیشیائی',
      _ => 'Indonesian',
    };
  }

  static String getSurahHeaderQulInfoError(String language) {
    return switch (language) {
      'id' => 'Gagal memuat info surat QUL.',
      'en' => 'Could not load QUL surah info.',
      'zh' => '无法加载 QUL 章节信息。',
      'ja' => 'QULのスーラ情報を読み込めませんでした。',
      'ur' => 'QUL سے سورہ کی معلومات لوڈ نہیں ہو سکیں۔',
      _ => 'Could not load QUL surah info.',
    };
  }

  static String getSurahHeaderQulInfoMissing(String language) {
    return switch (language) {
      'id' => 'Info surat belum tersedia untuk surat ini.',
      'en' => 'Surah info not available for this surah.',
      'zh' => '此章信息不可用。',
      'ja' => 'このスーラの情報はありません。',
      'ur' => 'اس سورہ کی معلومات دستیاب نہیں۔',
      _ => 'Surah info not available.',
    };
  }

  static String getSurahMetaMeccan(String language) {
    return switch (language) {
      'id' => 'Makkiyah',
      'en' => 'Meccan',
      'zh' => '麦加章',
      'ja' => 'マッカ',
      'ur' => 'مکی',
      _ => 'Meccan',
    };
  }

  static String getSurahMetaMedinan(String language) {
    return switch (language) {
      'id' => 'Madaniyah',
      'en' => 'Medinan',
      'zh' => '麦地那章',
      'ja' => 'マディーナ',
      'ur' => 'مدنی',
      _ => 'Medinan',
    };
  }

  static String formatSurahVerseCount(String language, int count) {
    return switch (language) {
      'id' => '$count ayat',
      'en' => '$count verses',
      'zh' => '$count 节',
      'ja' => '$count 節',
      'ur' => '$count آیات',
      _ => '$count verses',
    };
  }

  static String getSetoranSummaryTitle(String language) {
    return switch (language) {
      'id' => 'Ringkasan setoran',
      'en' => 'Recitation summary',
      'zh' => '诵读总结',
      'ja' => 'セットラン要約',
      'ur' => 'تلاوت کا خلاصہ',
      _ => 'Recitation summary',
    };
  }

  static String getSetoranSummaryReady(String language) {
    return switch (language) {
      'id' => 'Siap disetor',
      'en' => 'Ready to submit',
      'zh' => '可以提交',
      'ja' => '提出可能',
      'ur' => 'سنانے کے لیے تیار',
      _ => 'Ready to submit',
    };
  }

  static String getSetoranSummaryNeedsWork(String language) {
    return switch (language) {
      'id' => 'Perlu perbaikan',
      'en' => 'Needs improvement',
      'zh' => '需要改进',
      'ja' => '要改善',
      'ur' => 'بہتری درکار ہے',
      _ => 'Needs improvement',
    };
  }

  static String getSetoranSummaryAyahProgress(String language) {
    return switch (language) {
      'id' => 'Ayat selesai',
      'en' => 'Ayahs done',
      'zh' => '已完成经文',
      'ja' => '完了した節',
      'ur' => 'مکمل آیات',
      _ => 'Ayahs done',
    };
  }

  static String getSetoranSummaryTextScore(String language) {
    return switch (language) {
      'id' => 'Teks',
      'en' => 'Text',
      'zh' => '文本',
      'ja' => 'テキスト',
      'ur' => 'متن',
      _ => 'Text',
    };
  }

  static String getSetoranSummaryTajwidScore(String language) {
    return switch (language) {
      'id' => 'Tajwid',
      'en' => 'Tajweed',
      'zh' => '塔吉维德',
      'ja' => 'タジウィード',
      'ur' => 'تجوید',
      _ => 'Tajweed',
    };
  }

  static String getSetoranSummaryMainNotes(String language) {
    return switch (language) {
      'id' => 'Catatan tajwid utama',
      'en' => 'Main tajweed notes',
      'zh' => '主要塔吉维德说明',
      'ja' => '主なタジウィードの注意',
      'ur' => 'تجوید کے اہم نوٹ',
      _ => 'Main tajweed notes',
    };
  }

  static String getSetoranSummaryRetryAyahs(String language) {
    return switch (language) {
      'id' => 'Ayat perlu diulang',
      'en' => 'Ayahs to retry',
      'zh' => '需重试的经文',
      'ja' => 'やり直す節',
      'ur' => 'دوبارہ پڑھنے والی آیات',
      _ => 'Ayahs to retry',
    };
  }

  static String formatSetoranSummaryErrorCount(String language, int count) {
    return switch (language) {
      'id' => '$count ayat belum benar — gunakan Coba lagi',
      'en' => '$count ayah(s) not correct — use Try again',
      'zh' => '$count 节尚未正确 — 请重试',
      'ja' => '未達成の節 $count — もう一度お試しください',
      'ur' => '$count آیات درست نہیں — دوبارہ کوشش کریں استعمال کریں',
      _ => '$count ayah(s) not correct',
    };
  }

  static String getSetoranSummaryReviewHint(String language) {
    return switch (language) {
      'id' =>
        'Beberapa ayat sudah benar tetapi masih ada catatan tajwid. Kamu boleh lanjut menandai setoran atau ulang ayat lemah.',
      'en' =>
        'Some ayahs are correct but tajweed notes remain. You may mark done or retry weaker ayahs.',
      'zh' => '部分经文已正确但仍有塔吉维德说明。可提交或重试薄弱经文。',
      'ja' => '正解の節もありますがタジウィードの注意があります。提出するか弱い節をやり直せます。',
      'ur' => 'کچھ آیات درست ہیں لیکن تجوید کے نوٹ باقی ہیں۔ آپ مکمل نشان زد کر سکتے ہیں یا کمزور آیات دوبارہ پڑھ سکتے ہیں۔',
      _ => 'You may mark done or retry weaker ayahs.',
    };
  }

  static String getSetoranSummaryTryAgain(String language) {
    return switch (language) {
      'id' => 'Coba lagi',
      'en' => 'Try again',
      'zh' => '再试',
      'ja' => 'もう一度',
      'ur' => 'دوبارہ کوشش کریں',
      _ => 'Try again',
    };
  }

  static String getSetoranSummaryOpen(String language) {
    return switch (language) {
      'id' => 'Lihat ringkasan',
      'en' => 'View summary',
      'zh' => '查看总结',
      'ja' => '要約を見る',
      'ur' => 'خلاصہ دیکھیں',
      _ => 'View summary',
    };
  }

  static String getSetoranSummaryBannerBody(
    String language,
    int done,
    int total,
    int noteCount,
  ) {
    return switch (language) {
      'id' => 'Kamu menyelesaikan $done dari $total ayat. '
          '${noteCount > 0 ? 'Ada $noteCount catatan tajwid untuk dipelajari.' : 'Tidak ada catatan tajwid khusus.'}',
      'en' => 'You completed $done of $total ayahs. '
          '${noteCount > 0 ? 'There are $noteCount tajweed notes to review.' : 'No specific tajweed notes.'}',
      'zh' => '已完成 $done/$total 节。'
          '${noteCount > 0 ? '有 $noteCount 条塔吉维德说明可供复习。' : '无特别塔吉维德说明。'}',
      'ja' => '$total 節中 $done 節を完了しました。'
          '${noteCount > 0 ? 'タジウィードの注意が $noteCount 件あります。' : '特記事項はありません。'}',
      'ur' => 'آپ نے $total میں سے $done آیات مکمل کیں۔ '
          '${noteCount > 0 ? 'تجوید کے $noteCount نوٹ دیکھنے باقی ہیں۔' : 'تجوید کا کوئی خاص نوٹ نہیں۔'}',
      _ => 'Completed $done of $total ayahs.',
    };
  }

  static String formatSetoranSummaryAyahLabel(String language, int ayahNo) {
    return switch (language) {
      'id' => 'Ayat $ayahNo',
      'en' => 'Ayah $ayahNo',
      'zh' => '第 $ayahNo 节',
      'ja' => '第 $ayahNo 節',
      'ur' => 'آیت $ayahNo',
      _ => 'Ayah $ayahNo',
    };
  }

  static String getSetoranTajwidScoreLabel(String language) {
    return switch (language) {
      'id' => 'Skor tajwid:',
      'en' => 'Tajweed score:',
      'zh' => '塔吉维德得分：',
      'ja' => 'タジウィードスコア：',
      'ur' => 'تجوید اسکور:',
      _ => 'Tajweed score:',
    };
  }

  static String getSetoranSpeechWrongLanguage(String language) {
    return switch (language) {
      'id' =>
        'Bukan bahasa Arab — pasang bahasa Arab di pengenalan suara, atau gunakan Sudah benar / Perlu ulang',
      'en' =>
        'Not Arabic — install Arabic speech recognition or use manual buttons',
      'zh' => '非阿拉伯语识别 — 请安装阿拉伯语或手动标记',
      'ja' => 'アラビア語ではありません — 手動で判定してください',
      'ur' => 'عربی نہیں — عربی آواز کی شناخت انسٹال کریں یا دستی بٹن استعمال کریں',
      _ => 'Not recognized as Arabic',
    };
  }

  static String getSetoranRecordingEmpty(String language) {
    return switch (language) {
      'id' => 'Rekaman kosong — coba rekam lagi lebih dekat ke mic',
      'en' => 'Recording is empty — try again closer to the mic',
      'zh' => '录音为空 — 请靠近麦克风重试',
      'ja' => '録音が空です — マイクに近づけて再試行してください',
      'ur' => 'ریکارڈنگ خالی ہے — مائیک کے قریب ہو کر دوبارہ کوشش کریں',
      _ => 'Recording is empty — try again',
    };
  }

  static String getSetoranPlaybackFailed(String language) {
    return switch (language) {
      'id' => 'Gagal memutar rekaman — coba rekam ulang',
      'en' => 'Could not play recording — try recording again',
      'zh' => '无法播放录音 — 请重新录制',
      'ja' => '再生できません — 再録音してください',
      'ur' => 'ریکارڈنگ نہیں چل سکی — دوبارہ ریکارڈ کریں',
      _ => 'Playback failed',
    };
  }

  static String getSetoranPlaybackRerecordHint(String language) {
    return switch (language) {
      'id' =>
        'Rekaman lama tidak bisa diputar — ketuk mic, rekam ulang, lalu Putar rekaman',
      'en' =>
        'Old recording cannot play — tap mic, record again, then Play recording',
      'zh' => '旧录音无法播放 — 请重新录制后再播放',
      'ja' => '古い録音は再生できません — 再録音してください',
      'ur' => 'پرانی ریکارڈنگ نہیں چل سکتی — مائیک پر ٹیپ کریں، دوبارہ ریکارڈ کریں، پھر ریکارڈنگ چلائیں',
      _ => 'Please record again, then play',
    };
  }

  static String getSetoranAyahCorrect(String language) {
    return switch (language) {
      'id' => 'Sudah benar',
      'en' => 'Correct',
      'zh' => '读对了',
      'ja' => '正しい',
      'ur' => 'درست',
      _ => 'Correct',
    };
  }

  static String getSetoranAyahRetry(String language) {
    return switch (language) {
      'id' => 'Perlu ulang',
      'en' => 'Try again',
      'zh' => '需要重读',
      'ja' => 'やり直す',
      'ur' => 'دوبارہ کوشش کریں',
      _ => 'Try again',
    };
  }

  static String getSetoranAyahReset(String language) {
    return switch (language) {
      'id' => 'Ulangi ayat',
      'en' => 'Retry ayah',
      'zh' => '重读本节',
      'ja' => '再読',
      'ur' => 'آیت دوبارہ پڑھیں',
      _ => 'Retry ayah',
    };
  }

  static String getSetoranRecordAyah(String language) {
    return switch (language) {
      'id' => 'Rekam bacaan',
      'en' => 'Record recitation',
      'zh' => '录音诵读',
      'ja' => '録音する',
      'ur' => 'تلاوت ریکارڈ کریں',
      _ => 'Record recitation',
    };
  }

  static String getSetoranStopRecording(String language) {
    return switch (language) {
      'id' => 'Stop rekam',
      'en' => 'Stop recording',
      'zh' => '停止录音',
      'ja' => '録音停止',
      'ur' => 'ریکارڈنگ روکیں',
      _ => 'Stop recording',
    };
  }

  static String getSetoranPlayRecording(String language) {
    return switch (language) {
      'id' => 'Putar rekaman',
      'en' => 'Play recording',
      'zh' => '播放录音',
      'ja' => '録音を再生',
      'ur' => 'ریکارڈنگ چلائیں',
      _ => 'Play recording',
    };
  }

  static String getSetoranStopPlayback(String language) {
    return switch (language) {
      'id' => 'Stop putar',
      'en' => 'Stop playback',
      'zh' => '停止播放',
      'ja' => '再生停止',
      'ur' => 'پلے بیک روکیں',
      _ => 'Stop playback',
    };
  }

  static String getSetoranRecordingSaved(String language) {
    return switch (language) {
      'id' => 'Rekaman tersimpan',
      'en' => 'Recording saved',
      'zh' => '录音已保存',
      'ja' => '録音を保存しました',
      'ur' => 'ریکارڈنگ محفوظ ہو گئی',
      _ => 'Recording saved',
    };
  }

  static String getSetoranMicPermissionDenied(String language) {
    return switch (language) {
      'id' => 'Izin mikrofon ditolak — aktifkan di pengaturan perangkat',
      'en' => 'Microphone permission denied — enable it in device settings',
      'zh' => '麦克风权限被拒绝 — 请在设备设置中开启',
      'ja' => 'マイクの許可がありません — 設定で有効にしてください',
      'ur' => 'مائیکروفون کی اجازت نہیں ملی — ڈیوائس کی ترتیبات میں اسے فعال کریں',
      _ => 'Microphone permission denied',
    };
  }

  static String getSetoranRevealAllHint(String language, int done, int total) {
    return switch (language) {
      'id' => 'Ayat jelas: $done / $total — selesaikan semua untuk setoran.',
      'en' =>
        'Revealed: $done / $total — complete all ayahs to finish setoran.',
      'zh' => '已显示：$done / $total — 完成所有节后标记复习。',
      'ja' => '表示済み：$done / $total — 全節で完了。',
      'ur' => 'ظاہر شدہ: $done / $total — سبق سنانا مکمل کرنے کے لیے تمام آیات مکمل کریں۔',
      _ => 'Revealed: $done / $total ayahs.',
    };
  }

  static String getJuzAmmaMemorizedLabel(String language) {
    return switch (language) {
      'id' => 'Ayat dihafal',
      'en' => 'Ayahs memorized',
      'zh' => '已背经文',
      'ja' => '暗誦した節',
      'ur' => 'حفظ شدہ آیات',
      _ => 'Ayahs memorized',
    };
  }

  static String getJuzAmmaMarkMemorized(String language) {
    return switch (language) {
      'id' => 'Tandai dihafal',
      'en' => 'Mark memorized',
      'zh' => '标记已背',
      'ja' => '暗誦済みにする',
      'ur' => 'حفظ شدہ نشان زد کریں',
      _ => 'Mark memorized',
    };
  }

  static String formatJuzAmmaAyahRef(
    int surah,
    int from,
    int to,
    String language,
  ) {
    final ref = from == to ? '$surah:$from' : '$surah:$from–$to';
    return switch (language) {
      'id' => 'QS. $ref',
      'en' => 'Q. $ref',
      'zh' => '第 $ref 节',
      'ja' => 'クルアーン $ref',
      'ur' => 'قرآن $ref',
      _ => 'Q. $ref',
    };
  }

  static String getAsmaEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada entri Asmaul Husna.',
      'en' => 'No Names of Allah entries yet.',
      'zh' => '尚无真主美名条目。',
      'ja' => 'アッラーの美名の項目がありません。',
      'ur' => 'ابھی اسماء الحسنیٰ کا کوئی اندراج نہیں۔',
      _ => 'No Names of Allah entries yet.',
    };
  }

  static String getDuaProphetName(String key, String language) {
    return switch (key) {
      'adam' => switch (language) {
          'id' => 'Nabi Adam',
          'zh' => '先知阿丹',
          'ja' => 'アダム',
          'ur' => 'حضرت آدمؑ',
          _ => 'Prophet Adam',
        },
      'nuh' => switch (language) {
          'id' => 'Nabi Nuh',
          'zh' => '先知努哈',
          'ja' => 'ヌーフ',
          'ur' => 'حضرت نوحؑ',
          _ => 'Prophet Nuh',
        },
      'hud' => switch (language) {
          'id' => 'Nabi Hud',
          'zh' => '先知呼德',
          'ja' => 'フード',
          'ur' => 'حضرت ہودؑ',
          _ => 'Prophet Hud',
        },
      'ibrahim' => switch (language) {
          'id' => 'Nabi Ibrahim',
          'zh' => '先知易卜拉欣',
          'ja' => 'イブラーヒーム',
          'ur' => 'حضرت ابراہیمؑ',
          _ => 'Prophet Ibrahim',
        },
      'lut' => switch (language) {
          'id' => 'Nabi Lut',
          'zh' => '先知鲁特',
          'ja' => 'ルート',
          'ur' => 'حضرت لوطؑ',
          _ => 'Prophet Lut',
        },
      'yusuf' => switch (language) {
          'id' => 'Nabi Yusuf',
          'zh' => '先知优素福',
          'ja' => 'ユースフ',
          'ur' => 'حضرت یوسفؑ',
          _ => 'Prophet Yusuf',
        },
      'ayyub' => switch (language) {
          'id' => 'Nabi Ayyub',
          'zh' => '先知艾优卜',
          'ja' => 'アイユーブ',
          'ur' => 'حضرت ایوبؑ',
          _ => 'Prophet Ayyub',
        },
      'syuaib' => switch (language) {
          'id' => 'Nabi Syu\'aib',
          'zh' => '先知舒阿卜',
          'ja' => 'シュアイブ',
          'ur' => 'حضرت شعیبؑ',
          _ => 'Prophet Shu\'ayb',
        },
      'musa' => switch (language) {
          'id' => 'Nabi Musa',
          'zh' => '先知穆萨',
          'ja' => 'ムーサー',
          'ur' => 'حضرت موسیٰؑ',
          _ => 'Prophet Musa',
        },
      'sulaiman' => switch (language) {
          'id' => 'Nabi Sulaiman',
          'zh' => '先知苏莱曼',
          'ja' => 'スライマーン',
          'ur' => 'حضرت سلیمانؑ',
          _ => 'Prophet Sulaiman',
        },
      'yunus' => switch (language) {
          'id' => 'Nabi Yunus',
          'zh' => '先知优努斯',
          'ja' => 'ユーヌス',
          'ur' => 'حضرت یونسؑ',
          _ => 'Prophet Yunus',
        },
      'zakaria' => switch (language) {
          'id' => 'Nabi Zakaria',
          'zh' => '先知宰凯里雅',
          'ja' => 'ザカリーヤー',
          'ur' => 'حضرت زکریاؑ',
          _ => 'Prophet Zakariyya',
        },
      'isa' => switch (language) {
          'id' => 'Nabi Isa',
          'zh' => '先知尔萨',
          'ja' => 'イーサー',
          'ur' => 'حضرت عیسیٰؑ',
          _ => 'Prophet Isa',
        },
      'muhammad' => switch (language) {
          'id' => 'Nabi Muhammad',
          'zh' => '先知穆罕默德',
          'ja' => 'ムハンマド',
          'ur' => 'حضرت محمد ﷺ',
          _ => 'Prophet Muhammad',
        },
      _ => key,
    };
  }

  static String getDuaProphetCount(int count, String language) {
    return switch (language) {
      'id' => '$count doa',
      'zh' => '$count 则祈祷',
      'ja' => '祈り $count 件',
      'ur' => '$count دعائیں',
      _ => '$count prayers',
    };
  }

  static String formatDuaAyahRef(int surah, int from, int to, String language) {
    final range = from == to ? '$from' : '$from-$to';
    return switch (language) {
      'id' => 'QS $surah:$range',
      'zh' => '第$surah章 $range节',
      'ja' => '第$surah章 $range節',
      'ur' => 'سورہ $surah:$range',
      _ => 'Surah $surah:$range',
    };
  }

  static String getDuaOpenInReader(String language) {
    return switch (language) {
      'id' => 'Buka di Reader',
      'en' => 'Open in Reader',
      'zh' => '在阅读器中打开',
      'ja' => 'リーダーで開く',
      'ur' => 'ریڈر میں کھولیں',
      _ => 'Open in Reader',
    };
  }

  static String getExploreChooseAyah(String language) {
    return switch (language) {
      'id' => 'Pilih ayat',
      'en' => 'Choose ayah',
      'zh' => '选择经文',
      'ja' => '节を選ぶ',
      'ur' => 'آیت منتخب کریں',
      _ => 'Choose ayah',
    };
  }

  static String getDuaLoadError(String language) {
    return switch (language) {
      'id' => 'Katalog doa tidak dapat dimuat.',
      'en' => 'Could not load the dua catalog.',
      'zh' => '无法加载祈祷目录。',
      'ja' => '祈りの目録を読み込めませんでした。',
      'ur' => 'دعاؤں کا مجموعہ لوڈ نہیں ہو سکا۔',
      _ => 'Could not load the dua catalog.',
    };
  }

  static String getDuaEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada doa dalam kategori ini.',
      'en' => 'No duas in this category yet.',
      'zh' => '此类别暂无祈祷。',
      'ja' => 'このカテゴリにはまだ祈りがありません。',
      'ur' => 'اس زمرے میں ابھی کوئی دعا نہیں۔',
      _ => 'No duas in this category yet.',
    };
  }

  static String getDuaVerseUnavailable(String language) {
    return switch (language) {
      'id' => 'Teks ayat tidak tersedia.',
      'en' => 'Verse text is unavailable.',
      'zh' => '节文不可用。',
      'ja' => '節のテキストを利用できません。',
      'ur' => 'آیت کا متن دستیاب نہیں۔',
      _ => 'Verse text is unavailable.',
    };
  }

  /// Get localized text for "Read Juz" button
  static String getReadJuz(String language) {
    return switch (language) {
      'id' => 'Baca Juz',
      'en' => 'Read Juz',
      'zh' => '阅读章节',
      'ja' => 'ジュズを読む',
      'ur' => 'پارہ پڑھیں',
      _ => 'Read Juz',
    };
  }

  /// Get localized text for "Read Page" button
  static String getReadPage(String language) {
    return switch (language) {
      'id' => 'Baca Halaman',
      'en' => 'Read Page',
      'zh' => '阅读页',
      'ja' => 'ページを読む',
      'ur' => 'صفحہ پڑھیں',
      _ => 'Read Page',
    };
  }

  /// Get localized text for "Last Read"
  static String getLastRead(String language) {
    return switch (language) {
      'id' => 'Terakhir Dibaca',
      'en' => 'Last Read',
      'zh' => '最后阅读',
      'ja' => '最後に読んだ',
      'ur' => 'آخری بار پڑھا',
      _ => 'Last Read',
    };
  }

  /// Get localized text for "Continue reading"
  static String getContinueReading(String language) {
    return switch (language) {
      'id' => 'Lanjutkan membaca',
      'en' => 'Continue reading',
      'zh' => '继续阅读',
      'ja' => '読み続ける',
      'ur' => 'پڑھنا جاری رکھیں',
      _ => 'Continue reading',
    };
  }

  /// Get localized text for "Page X" format
  static String getPageText(int pageNo, String language) {
    final pageLabel = _getPage(language);
    return '$pageLabel $pageNo';
  }

  /// Get localized text for "Mushaf - Page X" format
  static String getMushafPageText(int pageNo, String language) {
    final mushafLabel = _getMushaf(language);
    final pageLabel = _getPage(language);
    return '$mushafLabel - $pageLabel $pageNo';
  }

  /// Localized ascending page range, e.g. "Halaman 3–4" / "Pages 3–4".
  static String formatMushafPageRange(
    int first,
    int last,
    String language,
  ) {
    if (first == last) return getPageText(first, language);
    return switch (language) {
      'id' => 'Halaman $first–$last',
      'zh' => '第 $first–$last 页',
      'ja' => '$first–$last ページ',
      'ur' => 'صفحات $first–$last',
      _ => 'Pages $first–$last',
    };
  }

  /// Compact framed Mushaf AppBar title: "Mushaf · Halaman 603–604".
  static String getMushafFramedTitle(int first, int last, String language) {
    return '${_getMushaf(language)} · '
        '${formatMushafPageRange(first, last, language)}';
  }

  /// Muted juz label next to the framed title: "Juz 30" / "Juz 29–30".
  static String formatMushafJuzLabel(int first, int last, String language) {
    final range = first == last ? '$first' : '$first–$last';
    return switch (language) {
      'zh' => '第$range卷',
      'ja' => '第$rangeジュズ',
      'ur' => '${_getJuz(language)} $range',
      _ => '${_getJuz(language)} $range',
    };
  }

  /// "Mushaf - Halaman 3–4" for a two page spread.
  static String getMushafSpreadPageText(
    int first,
    int last,
    String language,
  ) {
    final mushafLabel = _getMushaf(language);
    return '$mushafLabel - ${formatMushafPageRange(first, last, language)}';
  }

  /// Subtitle under "Mushaf - Page N" in mushaf reader AppBar.
  static String formatMushafReaderSubtitle(
    String language,
    String firstSurahName, {
    String? lastSurahName,
  }) {
    final last = lastSurahName ?? firstSurahName;
    if (last == firstSurahName) {
      return switch (language) {
        'id' => 'Surah $firstSurahName',
        'zh' => '苏拉 $firstSurahName',
        'ja' => 'スーラ $firstSurahName',
        'ur' => 'سورہ $firstSurahName',
        _ => 'Surah $firstSurahName',
      };
    }
    return switch (language) {
      'id' => 'Surah $firstSurahName — Surah $last',
      'zh' => '苏拉 $firstSurahName — $last',
      'ja' => 'スーラ $firstSurahName — $last',
      'ur' => 'سورہ $firstSurahName — سورہ $last',
      _ => 'Surah $firstSurahName — Surah $last',
    };
  }

  static String getMushafGestureHint(String language) {
    return switch (language) {
      'id' => 'Ketuk ayat untuk putar. Tahan untuk arti & penanda.',
      'en' => 'Tap a verse to play. Long-press for meaning & bookmark.',
      'zh' => '点按播放经文。长按查看释义与书签。',
      'ja' => 'タップで再生。長押しで意味とブックマーク。',
      'ur' => 'چلانے کے لیے آیت پر ٹیپ کریں۔ معنی اور بُک مارک کے لیے دیر تک دبائیں۔',
      _ => 'Tap a verse to play. Long-press for meaning & bookmark.',
    };
  }

  static String supportTooltip(String language) {
    return switch (language) {
      'id' => 'Dukung aplikasi',
      'en' => 'Support the app',
      'zh' => '支持应用',
      'ja' => 'アプリを支援',
      'ur' => 'ایپ کی مدد کریں',
      _ => 'Support the app',
    };
  }

  static String supportSettingsTitle(String language) {
    return switch (language) {
      'id' => 'Dukung aplikasi ini',
      'en' => 'Support this app',
      'zh' => '支持这个应用',
      'ja' => 'このアプリを支援',
      'ur' => 'اس ایپ کی مدد کریں',
      _ => 'Support this app',
    };
  }

  static String supportSettingsSubtitle(String language) {
    return switch (language) {
      'id' => 'Lewat Google Play, untuk pengembangan dan perawatan',
      'en' => 'Through Google Play, for development and upkeep',
      'zh' => '通过 Google Play，用于开发和维护',
      'ja' => 'Google Play 経由。開発と維持のため',
      'ur' => 'Google Play کے ذریعے، ترقی اور دیکھ بھال کے لیے',
      _ => 'Through Google Play, for development and upkeep',
    };
  }

  static String supportSheetTitle(String language) {
    return switch (language) {
      'id' => 'Dukung Quran Offline',
      'en' => 'Support Quran Offline',
      'zh' => '支持 Quran Offline',
      'ja' => 'Quran Offline を支援',
      'ur' => 'Quran Offline کی مدد کریں',
      _ => 'Support Quran Offline',
    };
  }

  static String supportSheetBody(String language) {
    return switch (language) {
      'id' =>
        'Gratis, tanpa iklan, tanpa akun. Dukunganmu dipakai untuk pengembangan fitur dan perawatan aplikasi.',
      'en' =>
        'Free, with no ads and no account. Your support goes to new features and keeping the app running.',
      'zh' => '免费、无广告、无需账户。你的支持用于功能开发和日常维护。',
      'ja' => '無料、広告なし、アカウント不要。支援は機能の開発とアプリの維持に使われます。',
      'ur' => 'مفت، بغیر اشتہارات اور بغیر اکاؤنٹ۔ آپ کی مدد نئی خصوصیات اور ایپ کو چلائے رکھنے پر خرچ ہوتی ہے۔',
      _ =>
        'Free, with no ads and no account. Your support goes to new features and keeping the app running.',
    };
  }

  static String supportTierLabel(String language, String productId) {
    return switch (productId) {
      'support_10k' => switch (language) {
          'id' => 'Segelas kopi',
          'en' => 'A cup of coffee',
          'zh' => '一杯咖啡',
          'ja' => '一杯のコーヒー',
          'ur' => 'ایک کپ کافی',
          _ => 'A cup of coffee',
        },
      'support_50k' => switch (language) {
          'id' => 'Dukung penuh',
          'en' => 'Full support',
          'zh' => '全力支持',
          'ja' => 'フルサポート',
          'ur' => 'مکمل مدد',
          _ => 'Full support',
        },
      _ => switch (language) {
          'id' => 'Makan siang',
          'en' => 'Lunch',
          'zh' => '一顿午餐',
          'ja' => 'ランチ',
          'ur' => 'دوپہر کا کھانا',
          _ => 'Lunch',
        },
    };
  }

  static String supportQuantityHint(String language) {
    return switch (language) {
      'id' =>
        'Ingin memberi lebih? Kamu bisa memilih jumlah di layar Google Play.',
      'en' =>
        'Want to give more? You can choose a quantity on the Google Play screen.',
      'zh' => '想多支持一些？你可以在 Google Play 页面选择数量。',
      'ja' => 'もっと支援しますか？数量は Google Play の画面で選べます。',
      'ur' => 'مزید دینا چاہتے ہیں؟ آپ Google Play کی اسکرین پر مقدار منتخب کر سکتے ہیں۔',
      _ =>
        'Want to give more? You can choose a quantity on the Google Play screen.',
    };
  }

  static String supportContinuePlay(String language) {
    return switch (language) {
      'id' => 'Lanjut ke Google Play',
      'en' => 'Continue to Google Play',
      'zh' => '继续前往 Google Play',
      'ja' => 'Google Play に進む',
      'ur' => 'Google Play پر جاری رکھیں',
      _ => 'Continue to Google Play',
    };
  }

  static String supportFootnote(String language) {
    return switch (language) {
      'id' =>
        'Pembayaran lewat Google Play. Tidak membuka fitur apa pun — semua fitur tetap gratis untuk semua orang.',
      'en' =>
        'Payment through Google Play. This does not unlock anything — every feature stays free for everyone.',
      'zh' => '通过 Google Play 付款。不会解锁任何功能——所有功能对所有人保持免费。',
      'ja' => '支払いは Google Play 経由です。機能は解放されません。すべての機能は、すべての人に無料のままです。',
      'ur' => 'ادائیگی Google Play کے ذریعے۔ اس سے کچھ بھی اَن لاک نہیں ہوتا — ہر خصوصیت سب کے لیے مفت رہتی ہے۔',
      _ =>
        'Payment through Google Play. This does not unlock anything — every feature stays free for everyone.',
    };
  }

  static String supportPaymentPending(String language) {
    return switch (language) {
      'id' => 'Pembayaran sedang diproses',
      'en' => 'Payment is processing',
      'zh' => '付款处理中',
      'ja' => '支払いを処理しています',
      'ur' => 'ادائیگی پر کارروائی ہو رہی ہے',
      _ => 'Payment is processing',
    };
  }

  static String supportUnavailable(String language) {
    return switch (language) {
      'id' => 'Belum tersedia di perangkat ini',
      'en' => 'Not available on this device yet',
      'zh' => '此设备上暂不可用',
      'ja' => 'この端末ではまだ利用できません',
      'ur' => 'اس ڈیوائس پر ابھی دستیاب نہیں',
      _ => 'Not available on this device yet',
    };
  }

  static String supportPurchaseError(String language) {
    return switch (language) {
      'id' => 'Pembayaran tidak selesai',
      'en' => 'Payment did not finish',
      'zh' => '付款未完成',
      'ja' => '支払いが完了しませんでした',
      'ur' => 'ادائیگی مکمل نہیں ہوئی',
      _ => 'Payment did not finish',
    };
  }

  static String supportThanksTitle(String language) {
    return switch (language) {
      'ur' => 'جزاک اللہ خیراً',
      _ => 'Jazakallahu khairan',
    };
  }

  static String supportThanksBody(String language) {
    return switch (language) {
      'id' =>
        'Terima kasih sudah mendukung Quran Offline. Semoga menjadi kebaikan untukmu.',
      'en' =>
        'Thank you for supporting Quran Offline. May it be a good deed for you.',
      'zh' => '感谢你支持 Quran Offline。愿这成为你的善行。',
      'ja' => 'Quran Offline を支えてくれてありがとう。あなたにとっての善い行いとなりますように。',
      'ur' => 'Quran Offline کی مدد کرنے کا شکریہ۔ یہ آپ کے لیے نیکی کا باعث بنے۔',
      _ =>
        'Thank you for supporting Quran Offline. May it be a good deed for you.',
    };
  }

  static String supportClose(String language) {
    return switch (language) {
      'id' => 'Tutup',
      'en' => 'Close',
      'zh' => '关闭',
      'ja' => '閉じる',
      'ur' => 'بند کریں',
      _ => 'Close',
    };
  }

  static String supportAlhamdulillah(String language) {
    return switch (language) {
      'ur' => 'الحمدللہ',
      _ => 'Alhamdulillah',
    };
  }

  static String supportMilestoneTitle(
      String language, ReadingMilestone milestone) {
    return switch (milestone.kind) {
      ReadingMilestoneKind.khatam => switch (language) {
          'id' => 'Khatam 30 juz',
          'en' => 'Khatam, all 30 juz',
          'zh' => '30卷诵读完成',
          'ja' => '30ジュズを読み終えました',
          'ur' => 'ختم، تمام 30 پارے',
          _ => 'Khatam, all 30 juz',
        },
      ReadingMilestoneKind.ten || ReadingMilestoneKind.twenty => switch (
            language) {
          'id' => '${milestone.completedJuz} juz selesai dibaca',
          'en' => '${milestone.completedJuz} juz read',
          'zh' => '已读完${milestone.completedJuz}卷',
          'ja' => '${milestone.completedJuz}ジュズを読み終えました',
          'ur' => '${milestone.completedJuz} پارے پڑھ لیے',
          _ => '${milestone.completedJuz} juz read',
        },
      ReadingMilestoneKind.juz => switch (language) {
          'id' => 'Juz ${milestone.juzNumber} selesai dibaca',
          'en' => 'Juz ${milestone.juzNumber} finished',
          'zh' => '第${milestone.juzNumber}卷已读完',
          'ja' => '第${milestone.juzNumber}ジュズを読み終えました',
          'ur' => 'پارہ ${milestone.juzNumber} مکمل',
          _ => 'Juz ${milestone.juzNumber} finished',
        },
    };
  }

  static String supportMilestoneSubtitle(String language, int completed) {
    return switch (language) {
      'id' => '$completed dari 30 juz · siklus khatam ini',
      'en' => '$completed of 30 juz · this khatam cycle',
      'zh' => '本轮诵读 $completed/30 卷',
      'ja' => 'このキータム周期 · 30ジュズ中$completed',
      'ur' => '30 میں سے $completed پارے · یہ ختم کا دور',
      _ => '$completed of 30 juz · this khatam cycle',
    };
  }

  static String supportAskBody(String language) {
    return switch (language) {
      'id' =>
        'Kalau Quran Offline menemani bacaanmu, kamu bisa ikut mendukung pengembangannya.',
      'en' =>
        'If Quran Offline has kept you company, you can help support its development.',
      'zh' => '如果 Quran Offline 陪伴了你的诵读，你可以一起支持它的开发。',
      'ja' => 'Quran Offline が読みの伴になっているなら、開発を支えることができます。',
      'ur' => 'اگر Quran Offline آپ کا ساتھی رہا ہے، تو آپ اس کی ترقی میں مدد کر سکتے ہیں۔',
      _ =>
        'If Quran Offline has kept you company, you can help support its development.',
    };
  }

  static String supportAskButton(String language) {
    return switch (language) {
      'id' => 'Dukung',
      'en' => 'Support',
      'zh' => '支持',
      'ja' => '支援する',
      'ur' => 'مدد کریں',
      _ => 'Support',
    };
  }

  static String getMushafAudioHint(String language) {
    return switch (language) {
      'id' => 'Unduh audio untuk putar offline.',
      'en' => 'Download audio for offline playback.',
      'zh' => '下载音频以离线播放。',
      'ja' => 'オフライン再生用に音声をダウンロード。',
      'ur' => 'آف لائن سننے کے لیے آڈیو ڈاؤن لوڈ کریں۔',
      _ => 'Download audio for offline playback.',
    };
  }

  static String getMushafSaveSurahAction(String language,
      {bool plural = false}) {
    return switch (language) {
      'id' => plural ? 'Unduh surah' : 'Unduh surah',
      'en' => plural ? 'Download surahs' : 'Download surah',
      'zh' => plural ? '下载章节' : '下载章节',
      'ja' => plural ? '章をDL' : '章をDL',
      'ur' => plural ? 'سورتیں ڈاؤن لوڈ کریں' : 'سورہ ڈاؤن لوڈ کریں',
      _ => plural ? 'Download surahs' : 'Download surah',
    };
  }

  /// Get localized text for AppBar subtitles based on language code
  static String getSubtitleText(String key, String language) {
    return switch (key) {
      'settings_subtitle' => _getSettingsSubtitle(language),
      'about_subtitle' => _getAboutSubtitle(language),
      'home_subtitle' => _getHomeSubtitle(language),
      'read_subtitle' => _getReadSubtitle(language),
      'read_title' => _getReadTitle(language),
      'bookmarks_subtitle' => _getBookmarksSubtitle(language),
      'bookmarks_empty' => _getBookmarksEmpty(language),
      'search_subtitle' => _getSearchSubtitle(language),
      'quick_search_hint' => _getQuickSearchHint(language),
      'quick_search_no_results' => _getQuickSearchNoResults(language),
      'notes_subtitle' => _getNotesSubtitle(language),
      'notes_search_hint' => _getNotesSearchHint(language),
      'notes_empty' => _getNotesEmpty(language),
      'notes_no_results' => _getNotesNoResults(language),
      'highlights_search_hint' => _getHighlightsSearchHint(language),
      'highlights_empty' => _getHighlightsEmpty(language),
      'highlights_no_results' => _getHighlightsNoResults(language),
      'library_subtitle' => _getLibrarySubtitle(language),
      'dua_subtitle' => _getDuaSubtitle(language),
      'library_search_hint' => _getLibrarySearchHint(language),
      'library_no_results' => _getLibraryNoResults(language),
      _ => key,
    };
  }

  static String _getHome(String language) {
    return switch (language) {
      'id' => 'Beranda',
      'en' => 'Home',
      'zh' => '首页',
      'ja' => 'ホーム',
      'ur' => 'سرورق',
      _ => 'Home',
    };
  }

  static String _getRead(String language) {
    return switch (language) {
      'id' => 'Baca',
      'en' => 'Read',
      'zh' => '阅读',
      'ja' => '読む',
      'ur' => 'پڑھیں',
      _ => 'Read',
    };
  }

  static String _getHafalan(String language) {
    return switch (language) {
      'id' => 'Hafalan',
      'en' => 'Memorize',
      'zh' => '背诵',
      'ja' => '暗誦',
      'ur' => 'حفظ',
      _ => 'Memorize',
    };
  }

  static String _getHafalanNav(String language) {
    return _getHafalan(language);
  }

  static String _getSearch(String language) {
    return switch (language) {
      'id' => 'Cari',
      'en' => 'Search',
      'zh' => '搜索',
      'ja' => '検索',
      'ur' => 'تلاش',
      _ => 'Search',
    };
  }

  static String _getBookmarks(String language) {
    return switch (language) {
      'id' => 'Penanda',
      'en' => 'Bookmarks',
      'zh' => '书签',
      'ja' => 'ブックマーク',
      'ur' => 'بُک مارکس',
      _ => 'Bookmarks',
    };
  }

  static String _getSettings(String language) {
    return switch (language) {
      'id' => 'Pengaturan',
      'en' => 'Settings',
      'zh' => '设置',
      'ja' => '設定',
      'ur' => 'ترتیبات',
      _ => 'Settings',
    };
  }

  static String _getSurah(String language) {
    return switch (language) {
      'ur' => 'سورہ',
      _ => 'Surah',
    };
  }

  static String _getJuz(String language) {
    return switch (language) {
      'ur' => 'پارہ',
      _ => 'Juz',
    };
  }

  static String _getMushaf(String language) {
    return switch (language) {
      'ur' => 'مصحف',
      _ => 'Mushaf',
    };
  }

  static String _getPage(String language) {
    return switch (language) {
      'id' => 'Halaman',
      'en' => 'Page',
      'zh' => '页',
      'ja' => 'ページ',
      'ur' => 'صفحہ',
      _ => 'Page',
    };
  }

  static String _getSettingsSubtitle(String language) {
    return switch (language) {
      'id' => 'Preferensi & tampilan',
      'en' => 'Preferences & display',
      'zh' => '偏好和显示',
      'ja' => '設定と表示',
      'ur' => 'ترجیحات اور ڈسپلے',
      _ => 'Preferences & display',
    };
  }

  static String _getAboutSubtitle(String language) {
    return switch (language) {
      'id' => 'Versi, dukungan & legal',
      'en' => 'Version, support & legal',
      'zh' => '版本、支持与条款',
      'ja' => 'バージョン・サポート・法的情報',
      'ur' => 'ورژن، مدد اور قانونی معلومات',
      _ => 'Version, support & legal',
    };
  }

  static String _getHomeSubtitle(String language) => getHomeTagline(language);

  static String _getReadSubtitle(String language) {
    return switch (language) {
      'id' => 'Surah, juz, atau mushaf — pilih cara baca kamu',
      'en' => 'Surah, juz, or mushaf — choose how you read',
      'zh' => 'Surah、Juz 或 Mushaf — 选择您的阅读方式',
      'ja' => 'Surah、Juz、Mushaf — 読み方を選びましょう',
      'ur' => 'سورہ، پارہ یا مصحف — منتخب کریں کہ آپ کیسے پڑھیں',
      _ => 'Surah, juz, or mushaf — choose how you read',
    };
  }

  static String _getReadTitle(String language) {
    return switch (language) {
      'id' => 'Al-Qur\'an',
      'en' => 'Al-Qur\'an',
      'zh' => '古兰经',
      'ja' => 'アル・クルアーン',
      'ur' => 'القرآن',
      _ => 'Al-Qur\'an',
    };
  }

  static String getHomeActivityTitle(String language) {
    return switch (language) {
      'id' => 'Aktivitas kamu',
      'en' => 'Your activity',
      'zh' => '您的活动',
      'ja' => 'あなたの活動',
      'ur' => 'آپ کی سرگرمی',
      _ => 'Your activity',
    };
  }

  static String getHomeViewAllInLibrary(String language) {
    return switch (language) {
      'id' => 'Lihat semua di Koleksi',
      'en' => 'View all in Library',
      'zh' => '在收藏中查看全部',
      'ja' => 'ライブラリですべて表示',
      'ur' => 'مجموعے میں سب دیکھیں',
      _ => 'View all in Library',
    };
  }

  static String getHomeActivityEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada penanda, catatan, atau sorotan.',
      'en' => 'No bookmarks, notes, or highlights yet.',
      'zh' => '尚无书签、笔记或高亮。',
      'ja' => 'ブックマーク、メモ、ハイライトはまだありません。',
      'ur' => 'ابھی کوئی بُک مارک، نوٹ یا ہائی لائٹ نہیں۔',
      _ => 'No bookmarks, notes, or highlights yet.',
    };
  }

  static String getHomeHafalanPlaceholder(String language) {
    return switch (language) {
      'id' => 'Program hafalan Juz Amma akan hadir di sini.',
      'en' => 'Juz Amma memorization will appear here.',
      'zh' => '朱兹阿迈背诵计划将在此显示。',
      'ja' => 'ジュズ・アンマーの暗誦プログラムはここに表示されます。',
      'ur' => 'پارہ عمّ کا حفظ یہاں دکھائی دے گا۔',
      _ => 'Juz Amma memorization will appear here.',
    };
  }

  static const String homeWelcomeArabic = 'ٱلسَّلَامُ';

  static String getHomeWelcomeTransliteration(String language) {
    return switch (language) {
      'id' => 'Assalamu\'alaikum',
      'en' => 'Assalamu\'alaikum',
      'zh' => 'Assalamu\'alaikum',
      'ja' => 'Assalamu\'alaikum',
      'ur' => 'Assalamu\'alaikum',
      _ => 'Assalamu\'alaikum',
    };
  }

  /// Compact home eyebrow: Hijri weekday + date, e.g.
  /// `MALAM MINGGU · 21 JUMADIL AWAL 1448` (Latin locales are uppercased).
  static String getHomeGreetingEyebrow({
    required String language,
    required int weekday,
    required HijriDate hijri,
    int? clockHour,
    String? occasionBadgeKey,
  }) {
    final headline = getHijriHeadline(
      language: language,
      weekday: weekday,
      hijri: hijri,
      clockHour: clockHour,
      occasionBadgeKey: occasionBadgeKey,
    );
    final dotted = headline.replaceFirst(', ', ' · ');
    return switch (language) {
      'id' || 'en' => dotted.toUpperCase(),
      _ => dotted,
    };
  }

  static String getHomeTagline(String language) {
    return homeTaglinePool(language).first.text;
  }

  /// Daily hero taglines. `period` is `morning`, `evening`, or null (any).
  static List<({String text, String? period})> homeTaglinePool(
    String language,
  ) {
    return switch (language) {
      'id' => const [
          (text: 'Qur\'an di genggaman, ketenangan di hati.', period: null),
          (text: 'Pagi yang tenang bersama ayat-Nya.', period: 'morning'),
          (text: 'Sedikit bacaan, hati lebih lapang.', period: null),
          (text: 'Malam yang lembut untuk mengingat-Nya.', period: 'evening'),
          (text: 'Satu ayat cukup untuk hari ini.', period: null),
          (text: 'Hati yang tenang dekat dengan Qur\'an.', period: null),
        ],
      'zh' => const [
          (text: '古兰在握，心安于内。', period: null),
          (text: '清晨与经文同在。', period: 'morning'),
          (text: '少许诵读，心地更宽。', period: null),
          (text: '夜晚轻柔地记念。', period: 'evening'),
          (text: '今日一节经文已足够。', period: null),
          (text: '平静的心贴近古兰。', period: null),
        ],
      'ja' => const [
          (text: 'クルアーンを手に、心に安らぎを。', period: null),
          (text: '朝の静けさを御言葉とともに。', period: 'morning'),
          (text: '少しの読誦で、心が広がる。', period: null),
          (text: '夜は穏やかに御方を想う。', period: 'evening'),
          (text: '今日は一節で足りる。', period: null),
          (text: '穏やかな心はクルアーンのそばに。', period: null),
        ],
      'ur' => const [(text: 'قرآن آپ کے ہاتھوں میں، سکون آپ کے دل میں۔', period: null), (text: 'اس کے کلام کے ساتھ ایک پُرسکون صبح۔', period: 'morning'), (text: 'تھوڑی سی تلاوت، کشادہ دل۔', period: null), (text: 'اسے یاد کرنے کے لیے ایک نرم شام۔', period: 'evening'), (text: 'آج ایک آیت بھی کافی ہو سکتی ہے۔', period: null), (text: 'پُرسکون دل قرآن کے قریب رہتا ہے۔', period: null),],
      _ => const [
          (
            text: 'The Qur\'an in your hands, peace in your heart.',
            period: null
          ),
          (text: 'A quiet morning with His words.', period: 'morning'),
          (text: 'A little recitation, a wider heart.', period: null),
          (text: 'A gentle evening to remember Him.', period: 'evening'),
          (text: 'One verse can be enough today.', period: null),
          (text: 'A calm heart stays near the Qur\'an.', period: null),
        ],
    };
  }

  static String? getFridayHint(String language, int weekday) {
    if (weekday != DateTime.friday) return null;
    return switch (language) {
      'id' => 'Hari Jumat — renungan Al-Kahfi menanti',
      'en' => 'Friday — Al-Kahf reflection awaits',
      'zh' => '周五 — 洞穴章默想等你',
      'ja' => '金曜日 — カーフの黙想が待っています',
      'ur' => 'جمعہ — الکہف پر غور و فکر آپ کا منتظر ہے',
      _ => 'Friday — Al-Kahf reflection awaits',
    };
  }

  static String getGregorianWeekdayName(int weekday, String language) {
    final names = switch (language) {
      'id' => const [
          'Senin',
          'Selasa',
          'Rabu',
          'Kamis',
          'Jumat',
          'Sabtu',
          'Minggu',
        ],
      'zh' => const [
          '星期一',
          '星期二',
          '星期三',
          '星期四',
          '星期五',
          '星期六',
          '星期日',
        ],
      'ja' => const [
          '月曜日',
          '火曜日',
          '水曜日',
          '木曜日',
          '金曜日',
          '土曜日',
          '日曜日',
        ],
      'ur' => const ['پیر', 'منگل', 'بدھ', 'جمعرات', 'جمعہ', 'ہفتہ', 'اتوار',],
      _ => const [
          'Monday',
          'Tuesday',
          'Wednesday',
          'Thursday',
          'Friday',
          'Saturday',
          'Sunday',
        ],
    };
    if (weekday < DateTime.monday || weekday > DateTime.sunday) {
      return names[DateTime.monday - 1];
    }
    return names[weekday - 1];
  }

  static String getHijriMonthName(int month, String language) {
    final names = switch (language) {
      'id' => const [
          'Muharram',
          'Safar',
          'Rabiul Awal',
          'Rabiul Akhir',
          'Jumadil Awal',
          'Jumadil Akhir',
          'Rajab',
          'Sya\'ban',
          'Ramadan',
          'Syawal',
          'Dzulkaidah',
          'Dzulhijjah',
        ],
      'zh' => const [
          '穆哈兰姆',
          '色法尔',
          '赖比尔·敖外鲁',
          '赖比尔·阿色尼',
          '主马达·敖外鲁',
          '主马达·阿色尼',
          '赖哲卜',
          '舍尔邦',
          '莱麦丹',
          '闪瓦勒',
          '都尔喀尔德',
          '都尔黑哲',
        ],
      'ja' => const [
          'ムハッラム',
          'サファル',
          'ラビーウ・アル＝アウワル',
          'ラビーウ・アッ＝サーニー',
          'ジュマーダー・アル＝ウーラー',
          'ジュマーダー・アッ＝サーニア',
          'ラジャブ',
          'シャアバーン',
          'ラマダーン',
          'シャウワール',
          'ズー・アル＝カアダ',
          'ズー・アル＝ヒッジャ',
        ],
      'ur' => const ['محرم', 'صفر', 'ربیع الاول', 'ربیع الثانی', 'جمادی الاول', 'جمادی الثانی', 'رجب', 'شعبان', 'رمضان', 'شوال', 'ذوالقعدہ', 'ذوالحجہ',],
      _ => const [
          'Muharram',
          'Safar',
          'Rabi\' al-Awwal',
          'Rabi\' al-Thani',
          'Jumada al-Ula',
          'Jumada al-Thani',
          'Rajab',
          'Sha\'ban',
          'Ramadan',
          'Shawwal',
          'Dhu al-Qa\'dah',
          'Dhu al-Hijjah',
        ],
    };
    if (month < 1 || month > 12) return names[0];
    return names[month - 1];
  }

  static String getHijriHeadline({
    required String language,
    required int weekday,
    required HijriDate hijri,
    int? clockHour,
    String? occasionBadgeKey,
  }) {
    final weekdayName = _headlineWeekdayName(
      language: language,
      weekday: weekday,
      clockHour: clockHour,
    );
    final monthName = getHijriMonthName(hijri.month, language);
    final text = '$weekdayName, ${hijri.day} $monthName ${hijri.year}';
    switch (occasionBadgeKey) {
      case 'ramadan':
        return '$text — ${getReflectionBadge('ramadan', language)}';
      case 'hijrah':
        return '$text — ${getReflectionBadge('hijrah', language)}';
      default:
        return text;
    }
  }

  static String _headlineWeekdayName({
    required String language,
    required int weekday,
    int? clockHour,
  }) {
    final name = getGregorianWeekdayName(weekday, language);
    final afterMaghrib = clockHour != null && clockHour >= kMaghribRolloverHour;
    if (!afterMaghrib) return name;
    return switch (language) {
      'id' => 'Malam $name',
      'zh' => '$name前夜',
      'ja' => '$nameの前夜',
      'ur' => 'شبِ $name',
      _ => 'Eve of $name',
    };
  }

  static String getWeeklyReminderNotifTitleNotRead(String language) {
    return switch (language) {
      'id' => 'Sudah baca Qur\'an minggu ini?',
      'en' => 'Have you read the Qur\'an this week?',
      'zh' => '本周读过古兰经了吗？',
      'ja' => '今週クルアーンを読みましたか？',
      'ur' => 'کیا آپ نے اس ہفتے قرآن پڑھا؟',
      _ => 'Have you read the Qur\'an this week?',
    };
  }

  static String getWeeklyReminderNotifBodyNotRead(String language) {
    return switch (language) {
      'id' => 'Luangkan waktu sore ini — lanjutkan dari posisi terakhir.',
      'en' =>
        'Take a moment this afternoon — continue from where you left off.',
      'zh' => '今天下午抽空继续阅读，从上次位置接着读。',
      'ja' => '午後の時間に、前回の続きから読みましょう。',
      'ur' => 'آج سہ پہر کچھ وقت نکالیں — جہاں چھوڑا تھا وہیں سے جاری رکھیں۔',
      _ => 'Take a moment this afternoon — continue from where you left off.',
    };
  }

  static String getWeeklyReminderNotifTitleRead(String language) {
    return switch (language) {
      'id' => 'Alhamdulillah, sudah membaca minggu ini',
      'en' => 'Alhamdulillah — you\'ve read this week',
      'zh' => 'Alhamdulillah — 本周已阅读',
      'ja' => 'Alhamdulillah — 今週は読みました',
      'ur' => 'الحمدللہ — آپ نے اس ہفتے پڑھ لیا',
      _ => 'Alhamdulillah — you\'ve read this week',
    };
  }

  static String getWeeklyReminderNotifBodyRead(String language) {
    return switch (language) {
      'id' => 'Hari Jumat — renungan Al-Kahfi menanti di Beranda.',
      'en' => 'Friday — Al-Kahf reflection awaits on Home.',
      'zh' => '周五 — 首页有洞穴章默想等你。',
      'ja' => '金曜日 — ホームでカーフの黙想が待っています。',
      'ur' => 'جمعہ — سرورق پر الکہف پر غور و فکر آپ کا منتظر ہے۔',
      _ => 'Friday — Al-Kahf reflection awaits on Home.',
    };
  }

  static String getWeeklyReminderChannelName(String language) {
    return switch (language) {
      'id' => 'Pengingat baca mingguan',
      'en' => 'Weekly reading reminders',
      'zh' => '每周阅读提醒',
      'ja' => '週間読書リマインダー',
      'ur' => 'ہفتہ وار تلاوت کی یاد دہانیاں',
      _ => 'Weekly reading reminders',
    };
  }

  static String getHomeContinueCta(String language) {
    return switch (language) {
      'id' => 'Lanjutkan membaca',
      'en' => 'Continue reading',
      'zh' => '继续阅读',
      'ja' => '読み続ける',
      'ur' => 'پڑھنا جاری رکھیں',
      _ => 'Continue reading',
    };
  }

  static String getHomeContinuePill(String language) {
    return switch (language) {
      'id' => 'Lanjutkan baca',
      'en' => 'Continue',
      'zh' => '继续阅读',
      'ja' => '続きを読む',
      'ur' => 'جاری رکھیں',
      _ => 'Continue',
    };
  }

  static String getHomeContinueButton(String language) {
    return switch (language) {
      'id' => 'Lanjutkan',
      'en' => 'Continue',
      'zh' => '继续',
      'ja' => '続ける',
      'ur' => 'جاری رکھیں',
      _ => 'Continue',
    };
  }

  static String getHomeStartPill(String language) {
    return switch (language) {
      'id' => 'Mulai baca',
      'en' => 'Start reading',
      'zh' => '开始阅读',
      'ja' => '読み始める',
      'ur' => 'پڑھنا شروع کریں',
      _ => 'Start reading',
    };
  }

  static String getHomeStartButton(String language) {
    return switch (language) {
      'id' => 'Mulai',
      'en' => 'Start',
      'zh' => '开始',
      'ja' => '始める',
      'ur' => 'شروع کریں',
      _ => 'Start',
    };
  }

  static String getHomeProgressScopeLabel(String scope, String language) {
    return switch (scope) {
      'surah' => switch (language) {
          'id' => 'Progress surah',
          'en' => 'Surah progress',
          'zh' => '章节进度',
          'ja' => 'スーラの進捗',
          'ur' => 'سورہ کی پیش رفت',
          _ => 'Surah progress',
        },
      'juz' => switch (language) {
          'id' => 'Progress juz',
          'en' => 'Juz progress',
          'zh' => '卷进度',
          'ja' => 'ジュズの進捗',
          'ur' => 'پارے کی پیش رفت',
          _ => 'Juz progress',
        },
      'page' => switch (language) {
          'id' => 'Progress mushaf',
          'en' => 'Mushaf progress',
          'zh' => '穆沙夫进度',
          'ja' => 'ムシャフの進捗',
          'ur' => 'مصحف کی پیش رفت',
          _ => 'Mushaf progress',
        },
      _ => switch (language) {
          'id' => 'Progress',
          'en' => 'Progress',
          'zh' => '进度',
          'ja' => '進捗',
          'ur' => 'پیش رفت',
          _ => 'Progress',
        },
    };
  }

  /// Location line on the Continue card, e.g. "Ayah 153" or "Page 23 · Juz 2".
  static String formatContinuePosition({
    required String language,
    int? ayahNo,
    int? pageNo,
    int? juzNo,
  }) {
    final parts = <String>[
      if (pageNo != null)
        getPageText(pageNo, language)
      else if (ayahNo != null)
        '${getAyahLabel(language)} $ayahNo',
      if (juzNo != null) '${getMenuText('juz', language)} $juzNo',
    ];
    return parts.join(' · ');
  }

  /// Position line with progress detail, e.g.
  /// "Ayah 153 dari 286 · Juz 2".
  static String formatContinueProgressLine({
    required String language,
    required String scope,
    required int current,
    required int total,
    int? juzNo,
  }) {
    final unit = scope == 'page'
        ? getPageText(current, language)
        : '${getAyahLabel(language)} $current';
    final of = switch (language) {
      'id' => 'dari',
      'zh' || 'ja' || 'ur' => '/',
      _ => 'of',
    };
    final position = '$unit $of $total';
    if (juzNo == null) return position;
    return '$position · ${getMenuText('juz', language)} $juzNo';
  }

  /// Juz card line: the actual surah ayah plus the position inside the juz.
  static String formatContinueJuzLine({
    required String language,
    required String surahName,
    required int ayahNo,
    required int indexInJuz,
    required int juzTotal,
  }) {
    return switch (language) {
      'id' => '$surahName ayat $ayahNo · $indexInJuz dari $juzTotal ayat',
      'en' => '$surahName ayah $ayahNo · $indexInJuz of $juzTotal ayahs',
      'zh' => '$surahName 第 $ayahNo 节 · 第 $indexInJuz / $juzTotal 节',
      'ja' => '$surahName $ayahNo 節 · $indexInJuz / $juzTotal 節',
      'ur' => '$surahName آیت $ayahNo · $juzTotal آیات میں سے $indexInJuz',
      _ => '$surahName ayah $ayahNo · $indexInJuz of $juzTotal ayahs',
    };
  }

  /// Continue-card title for a juz, with the Juz Amma alias for Juz 30.
  static String formatJuzTitle({
    required String language,
    required int juzNo,
  }) {
    if (juzNo == 30) {
      return switch (language) {
        'id' || 'en' => 'Juz 30 (Juz Amma)',
        'zh' => '第 30 卷（阿玛章）',
        'ja' => '第 30 ジュズ（ジュズ・アンマー）',
        'ur' => 'پارہ 30 (پارہ عمّ)',
        _ => 'Juz 30 (Juz Amma)',
      };
    }
    return switch (language) {
      'id' || 'en' => 'Juz $juzNo',
      'zh' => '第 $juzNo 卷',
      'ja' => '第 $juzNo ジュズ',
      'ur' => 'پارہ $juzNo',
      _ => 'Juz $juzNo',
    };
  }

  /// Mushaf card line: surah, juz, and the page position inside the juz.
  static String formatContinueMushafLine({
    required String language,
    required String? surahName,
    required int? juzNo,
    int? pageInJuz,
    int? juzPages,
  }) {
    final parts = <String>[
      if (surahName != null && surahName.isNotEmpty) surahName,
      if (juzNo != null) '${getMenuText('juz', language)} $juzNo',
    ];
    if (pageInJuz != null && juzPages != null && juzPages > 0) {
      parts.add(switch (language) {
        'id' => 'hal. $pageInJuz dari $juzPages',
        'en' => 'p. $pageInJuz of $juzPages',
        'zh' => '第 $pageInJuz / $juzPages 页',
        'ja' => '$pageInJuz / $juzPages ページ',
        'ur' => '$juzPages میں سے صفحہ $pageInJuz',
        _ => 'p. $pageInJuz of $juzPages',
      });
    }
    return parts.join(' · ');
  }

  /// Screen-reader label for the percentage ring.
  static String formatContinueProgressSemantics({
    required String language,
    required String scope,
    required int percent,
  }) {
    return '${getHomeProgressScopeLabel(scope, language)}, $percent%';
  }

  /// Completed-state title for the Continue card.
  static String formatContinueCompletedTitle({
    required String language,
    required String kind,
    String? surahName,
    int? juzNo,
  }) {
    final unit = kind == 'surah'
        ? (surahName ?? getMenuText('surah', language))
        : '${getMenuText('juz', language)} ${juzNo ?? ''}'.trim();
    return switch (language) {
      'id' => 'Alhamdulillah, $unit selesai',
      'en' => 'Alhamdulillah, $unit complete',
      'zh' => 'Alhamdulillah，$unit 已完成',
      'ja' => 'Alhamdulillah、$unit を読了しました',
      'ur' => 'الحمدللہ، $unit مکمل',
      _ => 'Alhamdulillah, $unit complete',
    };
  }

  /// Subtitle for the unit that comes after the completed one.
  static String formatContinueNextUnit({
    required String language,
    required String kind,
    String? surahName,
    int? juzNo,
    int? pageNo,
  }) {
    final target = switch (kind) {
      'surah' => surahName ?? getMenuText('surah', language),
      'juz' => '${getMenuText('juz', language)} ${juzNo ?? ''}'.trim(),
      'page' => getPageText(pageNo ?? 1, language),
      _ => '',
    };
    return switch (language) {
      'id' => 'Lanjut ke $target',
      'en' => 'Continue to $target',
      'zh' => '继续到 $target',
      'ja' => '$target に進む',
      'ur' => '$target پر جاری رکھیں',
      _ => 'Continue to $target',
    };
  }

  static String getContinueKhatamTitle(String language) {
    return switch (language) {
      'id' => 'Alhamdulillah, khatam Al-Qur\'an',
      'en' => 'Alhamdulillah, you have completed the Qur\'an',
      'zh' => 'Alhamdulillah，你已完成古兰经',
      'ja' => 'Alhamdulillah、クルアーンを読了しました',
      'ur' => 'الحمدللہ، آپ نے قرآن مکمل کر لیا',
      _ => 'Alhamdulillah, you have completed the Qur\'an',
    };
  }

  static String getContinueKhatamNext(String language) {
    return switch (language) {
      'id' => 'Mulai lagi dari Al-Fatihah',
      'en' => 'Start again from Al-Fatihah',
      'zh' => '从 Al-Fatihah 重新开始',
      'ja' => 'Al-Fatihah からやり直す',
      'ur' => 'الفاتحہ سے دوبارہ شروع کریں',
      _ => 'Start again from Al-Fatihah',
    };
  }

  static String getContinueCompletedLabel(String language) {
    return switch (language) {
      'id' => 'Selesai',
      'en' => 'Completed',
      'zh' => '已完成',
      'ja' => '読了',
      'ur' => 'مکمل',
      _ => 'Completed',
    };
  }

  static String formatHomeReadProgressPercent(
      int percent, String scope, String language) {
    return switch (scope) {
      'surah' => switch (language) {
          'id' => '$percent% surah ini',
          'en' => '$percent% of this surah',
          'zh' => '本章 $percent%',
          'ja' => 'このスーラ $percent%',
          'ur' => 'اس سورہ کا $percent%',
          _ => '$percent% of this surah',
        },
      'juz' => switch (language) {
          'id' => '$percent% juz ini',
          'en' => '$percent% of this juz',
          'zh' => '本卷 $percent%',
          'ja' => 'このジュズ $percent%',
          'ur' => 'اس پارے کا $percent%',
          _ => '$percent% of this juz',
        },
      'page' => switch (language) {
          'id' => '$percent% mushaf',
          'en' => '$percent% of mushaf',
          'zh' => '穆沙夫 $percent%',
          'ja' => 'ムシャフ $percent%',
          'ur' => 'مصحف کا $percent%',
          _ => '$percent% of mushaf',
        },
      _ => '$percent%',
    };
  }

  static String getHomeStartReadingTitle(String language) {
    return switch (language) {
      'id' => 'Mulai membaca Qur\'an',
      'en' => 'Start reading the Qur\'an',
      'zh' => '开始阅读古兰经',
      'ja' => 'クルアーンを読み始める',
      'ur' => 'قرآن پڑھنا شروع کریں',
      _ => 'Start reading the Qur\'an',
    };
  }

  static String getHomeStartReadingBody(String language) {
    return switch (language) {
      'id' => 'Pilih surah dan mulai perjalanan kamu.',
      'en' => 'Pick a surah and begin your journey.',
      'zh' => '选择章节，开始您的旅程。',
      'ja' => 'スーラを選んで旅を始めましょう。',
      'ur' => 'ایک سورہ منتخب کریں اور اپنا سفر شروع کریں۔',
      _ => 'Pick a surah and begin your journey.',
    };
  }

  static String getHomeSearchSectionTitle(String language) {
    return switch (language) {
      'id' => 'TEMUKAN DI AL-QUR\'AN',
      'en' => 'FIND IN THE QUR\'AN',
      'zh' => '在古兰经中寻找',
      'ja' => 'クルアーンで探す',
      'ur' => 'قرآن میں تلاش کریں',
      _ => 'FIND IN THE QUR\'AN',
    };
  }

  static String getHomeSearchPlaceholder(String language) {
    return switch (language) {
      'id' => 'Apa yang sedang kamu rasakan?',
      'en' => 'What are you going through?',
      'zh' => '你正在经历什么？',
      'ja' => '今、どんな気持ちですか？',
      'ur' => 'آپ کس حال سے گزر رہے ہیں؟',
      _ => 'What are you going through?',
    };
  }

  static String getHomeSearchChipLabel(String key, String language) {
    return switch (key) {
      'sabar' => switch (language) {
          'id' => 'Sabar',
          'en' => 'Patience',
          'zh' => '忍耐',
          'ja' => '忍耐',
          'ur' => 'صبر',
          _ => 'Patience',
        },
      'syukur' => switch (language) {
          'id' => 'Bersyukur',
          'en' => 'Gratitude',
          'zh' => '感恩',
          'ja' => '感謝',
          'ur' => 'شکر',
          _ => 'Gratitude',
        },
      'rezeki' => switch (language) {
          'id' => 'Rezeki',
          'en' => 'Provision',
          'zh' => '给养',
          'ja' => '糧',
          'ur' => 'رزق',
          _ => 'Provision',
        },
      'orangtua' => switch (language) {
          'id' => 'Orang tua',
          'en' => 'Parents',
          'zh' => '父母',
          'ja' => '両親',
          'ur' => 'والدین',
          _ => 'Parents',
        },
      _ => key,
    };
  }

  static String getHomeSearchChipQuery(String key, String language) {
    return switch (key) {
      'sabar' => switch (language) {
          'id' => 'sabar',
          'en' => 'patience',
          'zh' => '忍耐',
          'ja' => '忍耐',
          'ur' => 'صبر',
          _ => 'patience',
        },
      'syukur' => switch (language) {
          'id' => 'syukur',
          'en' => 'grateful',
          'zh' => '感恩',
          'ja' => '感謝',
          'ur' => 'شکر',
          _ => 'grateful',
        },
      'rezeki' => switch (language) {
          'id' => 'rezeki',
          'en' => 'provision',
          'zh' => '给养',
          'ja' => '糧',
          'ur' => 'رزق',
          _ => 'provision',
        },
      'orangtua' => switch (language) {
          'id' => 'orang tua',
          'en' => 'parents',
          'zh' => '父母',
          'ja' => '両親',
          'ur' => 'والدین',
          _ => 'parents',
        },
      _ => key,
    };
  }

  static String getHomeReflectionReadAyah(String language) {
    return switch (language) {
      'id' => 'Baca ayatnya',
      'en' => 'Read the verse',
      'zh' => '阅读经文',
      'ja' => '節を読む',
      'ur' => 'آیت پڑھیں',
      _ => 'Read the verse',
    };
  }

  // --- What's new card (Beranda) ---

  static String getWhatsNewLabel(String language) {
    return switch (language) {
      'id' => 'Pembaruan aplikasi',
      'en' => 'App update',
      'zh' => '应用更新',
      'ja' => 'アプリの更新',
      'ur' => 'ایپ اپ ڈیٹ',
      _ => 'App update',
    };
  }

  /// [featureVersion] is major.minor, e.g. '1.3'.
  static String getWhatsNewTitle(String featureVersion, String language) {
    return switch (language) {
      'id' => 'Yang baru di $featureVersion',
      'en' => "What's new in $featureVersion",
      'zh' => '$featureVersion 版新功能',
      'ja' => '$featureVersion の新機能',
      'ur' => '$featureVersion میں نیا کیا ہے',
      _ => "What's new in $featureVersion",
    };
  }

  static String getWhatsNewClose(String language) {
    return switch (language) {
      'id' => 'Tutup',
      'en' => 'Close',
      'zh' => '关闭',
      'ja' => '閉じる',
      'ur' => 'بند کریں',
      _ => 'Close',
    };
  }

  /// Feature notes of the current minor version (max 3, one or two short
  /// lines each). A feature release (x.y.0) replaces them and the `id` list
  /// must equal docs/store/whatsnew/whatsnew-id without the "- " prefix
  /// (test/whats_new_test.dart checks it); a fix release leaves them as is.
  static List<String> getWhatsNewNotes(String language) {
    return switch (language) {
      'id' => const [
          'Tema hidup: 14 tema baru dan 2 kelompok baru',
          'Halaman Mushaf tidak lagi tampil terbalik saat berganti di sebagian HP',
          'Pilihan efek halaman kini muat satu baris di layar kecil',
        ],
      'zh' => const [
          '生活主题：新增 14 个主题和 2 个分组',
          '部分手机翻页时，Mushaf 页面不再上下颠倒',
          '小屏幕上的翻页效果选项现在排成一行',
        ],
      'ja' => const [
          '生活のテーマ：14のテーマと2つのグループを追加',
          '一部の端末で、ページをめくる間ムスハフが上下逆になる問題を修正',
          '小さい画面でもページめくりの選択肢が1行に収まるようになりました',
        ],
      'ur' => const [
          'زندگی کے موضوعات: 14 نئے موضوعات اور 2 نئے گروپ',
          'کچھ فونز پر صفحہ پلٹتے وقت مصحف اب الٹا نظر نہیں آتا',
          'صفحہ پلٹنے کے انتخاب اب چھوٹی اسکرین پر ایک قطار میں آتے ہیں',
        ],
      _ => const [
          'Life themes: 14 new themes and 2 new groups',
          'Turning pages no longer show upside down on some phones',
          'Page-turn choices now fit on one row on small screens',
        ],
    };
  }


  static String getContinueOpenLastPage(String language) {
    return switch (language) {
      'id' => 'Buka halaman terakhir',
      'en' => 'Open last page',
      'zh' => '打开上次阅读的页面',
      'ja' => '前回のページを開く',
      'ur' => 'آخری صفحہ کھولیں',
      _ => 'Open last page',
    };
  }

  static String formatContinueStartSurah(String surahName, String language) {
    return switch (language) {
      'id' => 'Mulai $surahName',
      'en' => 'Start $surahName',
      'zh' => '开始阅读 $surahName',
      'ja' => '$surahName を開始',
      'ur' => '$surahName شروع کریں',
      _ => 'Start $surahName',
    };
  }

  static String formatContinueStartJuz(int juzNo, String language) {
    return switch (language) {
      'id' => 'Mulai Juz $juzNo',
      'en' => 'Start Juz $juzNo',
      'zh' => '开始第 $juzNo 卷',
      'ja' => 'ジュズ $juzNo を開始',
      'ur' => 'پارہ $juzNo شروع کریں',
      _ => 'Start Juz $juzNo',
    };
  }

  static String formatContinueStartPage(int pageNo, String language) {
    return switch (language) {
      'id' => 'Mulai Halaman $pageNo',
      'en' => 'Start page $pageNo',
      'zh' => '开始第 $pageNo 页',
      'ja' => '$pageNo ページを開始',
      'ur' => 'صفحہ $pageNo شروع کریں',
      _ => 'Start page $pageNo',
    };
  }

  static String getHomeActivitySubtitle(String language) {
    return switch (language) {
      'id' => 'Terbaru dari Koleksi',
      'en' => 'Recent from Library',
      'zh' => '收藏中的最新',
      'ja' => 'ライブラリの最新',
      'ur' => 'مجموعے سے حالیہ',
      _ => 'Recent from Library',
    };
  }

  static String getHomeReflectionCta(String language) {
    return switch (language) {
      'id' => 'Buka renungan',
      'en' => 'Open reflection',
      'zh' => '打开默想',
      'ja' => '黙想を開く',
      'ur' => 'غور و فکر کھولیں',
      _ => 'Open reflection',
    };
  }

  static String getHomeRecentSectionTitle(String language) {
    return switch (language) {
      'id' => 'TERBARU',
      'en' => 'RECENT',
      'zh' => '最近',
      'ja' => '最近',
      'ur' => 'حالیہ',
      _ => 'RECENT',
    };
  }

  static String getHomeCollectionSectionTitle(String language) {
    return switch (language) {
      'id' => 'KOLEKSI',
      'en' => 'COLLECTION',
      'zh' => '收藏',
      'ja' => 'コレクション',
      'ur' => 'مجموعہ',
      _ => 'COLLECTION',
    };
  }

  /// Header link from Home KOLEKSI to the Koleksi screen.
  static String getHomeSeeAllLink(String language) {
    return switch (language) {
      'id' => 'Lihat semua',
      'en' => 'See all',
      'zh' => '查看全部',
      'ja' => 'すべて見る',
      'ur' => 'سب دیکھیں',
      _ => 'See all',
    };
  }

  /// Home KOLEKSI when there are no notes, bookmarks or highlights yet.
  static String getHomeCollectionEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada catatan, penanda, atau sorotan. Simpan saat kamu membaca.',
      'en' => 'No notes, bookmarks or highlights yet. Save them while you read.',
      'zh' => '尚无笔记、书签或高亮。阅读时即可保存。',
      'ja' => 'メモ、ブックマーク、ハイライトはまだありません。読みながら保存できます。',
      'ur' => 'ابھی کوئی نوٹ، بُک مارک یا ہائی لائٹ نہیں۔ پڑھتے ہوئے انہیں محفوظ کریں۔',
      _ => 'No notes, bookmarks or highlights yet. Save them while you read.',
    };
  }

  /// Home KOLEKSI count chip: "2 catatan", "4 penanda", "1 sorotan".
  /// [kind] is `note`, `bookmark` or `highlight`.
  static String formatHomeCollectionCount(
    String kind,
    int count,
    String language,
  ) {
    return switch ((language, kind)) {
      ('id', 'note') => '$count catatan',
      ('id', 'bookmark') => '$count penanda',
      ('id', 'highlight') => '$count sorotan',
      ('zh', 'note') => '$count 条笔记',
      ('zh', 'bookmark') => '$count 个书签',
      ('zh', 'highlight') => '$count 处高亮',
      ('ja', 'note') => 'メモ $count',
      ('ja', 'bookmark') => 'ブックマーク $count',
      ('ja', 'highlight') => 'ハイライト $count',
      ('ur', 'note') => '$count نوٹس',
      ('ur', 'bookmark') => '$count بک مارکس',
      ('ur', 'highlight') => '$count ہائی لائٹس',
      (_, 'note') => count == 1 ? '1 note' : '$count notes',
      (_, 'bookmark') => count == 1 ? '1 bookmark' : '$count bookmarks',
      (_, _) => count == 1 ? '1 highlight' : '$count highlights',
    };
  }

  static String getHomeOpenLink(String language) {
    return switch (language) {
      'id' => 'Buka',
      'en' => 'Open',
      'zh' => '打开',
      'ja' => '開く',
      'ur' => 'کھولیں',
      _ => 'Open',
    };
  }

  static String getHomeLibraryLink(String language) {
    return switch (language) {
      'id' => 'Koleksi',
      'en' => 'Library',
      'zh' => '收藏',
      'ja' => 'ライブラリ',
      'ur' => 'مجموعہ',
      _ => 'Library',
    };
  }

  static String formatHomeRelativeTime(DateTime at, String language) {
    final diff = DateTime.now().difference(at);
    if (diff.inMinutes < 1) {
      return switch (language) {
        'id' => 'baru',
        'zh' => '刚刚',
        'ja' => 'たった今',
        'ur' => 'ابھی',
        _ => 'now',
      };
    }
    if (diff.inHours < 1) {
      final m = diff.inMinutes;
      return switch (language) {
        'id' => '${m}m',
        'zh' => '${m}分钟',
        'ja' => '${m}分',
        'ur' => '$m منٹ',
        _ => '${m}m',
      };
    }
    if (diff.inHours < 24) {
      final h = diff.inHours;
      return switch (language) {
        'id' => '${h}j',
        'zh' => '${h}小时',
        'ja' => '${h}時間',
        'ur' => '$h گھنٹے',
        _ => '${h}h',
      };
    }
    if (diff.inDays < 7) {
      final d = diff.inDays;
      return switch (language) {
        'id' => '${d}hr',
        'zh' => '${d}天',
        'ja' => '${d}日',
        'ur' => '$d دن',
        _ => '${d}d',
      };
    }
    return switch (language) {
      'id' => '${at.day}/${at.month}',
      'en' => '${at.month}/${at.day}',
      'zh' => '${at.month}/${at.day}',
      'ja' => '${at.month}/${at.day}',
      'ur' => '${at.month}/${at.day}',
      _ => '${at.month}/${at.day}',
    };
  }

  static String formatHomeCollectionStats({
    required int bookmarks,
    required int notes,
    required int highlights,
    required String language,
  }) {
    final b = switch (language) {
      'id' => '$bookmarks penanda',
      'zh' => '$bookmarks 个书签',
      'ja' => 'ブックマーク $bookmarks',
      'ur' => '$bookmarks بُک مارکس',
      _ => '$bookmarks bookmarks',
    };
    final n = switch (language) {
      'id' => '$notes catatan',
      'zh' => '$notes 条笔记',
      'ja' => 'メモ $notes',
      'ur' => '$notes نوٹس',
      _ => '$notes notes',
    };
    final h = switch (language) {
      'id' => '$highlights sorotan',
      'zh' => '$highlights 处高亮',
      'ja' => 'ハイライト $highlights',
      'ur' => '$highlights ہائی لائٹس',
      _ => '$highlights highlights',
    };
    return '$b · $n · $h';
  }

  static String _getBookmarksSubtitle(String language) {
    return switch (language) {
      'id' => 'Disimpan untuk nanti',
      'en' => 'Saved for later',
      'zh' => '稍后保存',
      'ja' => '後で保存',
      'ur' => 'بعد کے لیے محفوظ',
      _ => 'Saved for later',
    };
  }

  static String _getBookmarksEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada penanda',
      'en' => 'No bookmarks yet',
      'zh' => '还没有书签',
      'ja' => 'ブックマークがまだありません',
      'ur' => 'ابھی کوئی بُک مارک نہیں',
      _ => 'No bookmarks yet',
    };
  }

  static String _getSearchSubtitle(String language) {
    return switch (language) {
      'id' => 'Cari di seluruh Al-Qur\'an',
      'en' => 'Search across the Qur\'an',
      'zh' => '搜索古兰经',
      'ja' => 'コーラン全体を検索',
      'ur' => 'پورے قرآن میں تلاش کریں',
      _ => 'Search across the Qur\'an',
    };
  }

  static String _getQuickSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari Surah, Juz, atau Halaman...',
      'en' => 'Search Surah, Juz, or Page...',
      'zh' => '搜索章节、卷或页...',
      'ja' => 'スーラ、ジュズ、またはページを検索...',
      'ur' => 'سورہ، پارہ یا صفحہ تلاش کریں...',
      _ => 'Search Surah, Juz, or Page...',
    };
  }

  static String _getQuickSearchNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil ditemukan',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      'ur' => 'کوئی نتیجہ نہیں ملا',
      _ => 'No results found',
    };
  }

  /// Get localized text for search screen content
  static String getSearchText(String key, String language) {
    return switch (key) {
      'search_placeholder' => _getSearchPlaceholder(language),
      'search_title' => _getSearchTitle(language),
      'search_by_label' => _getSearchByLabel(language),
      'surah_example' => _getSurahExample(language),
      'juz_example' => _getJuzExample(language),
      'page_example' => _getPageExample(language),
      'verse_example' => _getVerseExample(language),
      'verse_label' => _getVerseLabel(language),
      'translation_example' => _getTranslationExample(language),
      'translation_label' => _getTranslationLabel(language),
      'no_results' => _getNoResults(language),
      'search_show_all_filter' => _getSearchShowAllFilter(language),
      'results_heading' => _getResultsHeading(language),
      'arabic_label' => _getArabicSearchLabel(language),
      'arabic_example' => _getArabicSearchExample(language),
      _ => key,
    };
  }

  /// Empty-state hint when a type filter hides all matches.
  static String getSearchNoResultsForFilter(
    String language,
    String filter, {
    bool tanyaEnabled = false,
  }) {
    final allLabel = tanyaEnabled
        ? getAiSearchHeading(language)
        : switch (language) {
            'id' => 'Semua',
            'zh' => '全部',
            'ja' => 'すべて',
            'ur' => 'سب',
            _ => 'All',
          };
    return switch (filter) {
      'surah' => switch (language) {
          'id' =>
            'Tidak ada surat pada filter ini. Coba "$allLabel" atau nama surat lain.',
          'en' =>
            'No surah matches this filter. Try $allLabel or another surah name.',
          'zh' => '此筛选下没有章节。请尝试“$allLabel”或其他章节名。',
          'ja' => 'このフィルターに該当するスーラはありません。「$allLabel」や別の名前をお試しください。',
          'ur' => 'اس فلٹر سے کوئی سورہ نہیں ملی۔ $allLabel یا کسی اور سورہ کا نام آزمائیں۔',
          _ =>
            'No surah matches this filter. Try $allLabel or another surah name.',
        },
      'juz' => switch (language) {
          'id' =>
            'Tidak ada juz pada filter ini. Coba angka 1–30 atau filter "$allLabel".',
          'en' =>
            'No juz matches this filter. Try 1–30 or the $allLabel filter.',
          'zh' => '此筛选下没有卷。请尝试 1–30 或“$allLabel”。',
          'ja' => 'このフィルターに該当するジュズはありません。1–30 または「$allLabel」をお試しください。',
          'ur' => 'اس فلٹر سے کوئی پارہ نہیں ملا۔ 1–30 یا $allLabel فلٹر آزمائیں۔',
          _ => 'No juz matches this filter. Try 1–30 or the $allLabel filter.',
        },
      'page' => switch (language) {
          'id' =>
            'Tidak ada halaman pada filter ini. Coba nomor halaman atau "$allLabel".',
          'en' =>
            'No page matches this filter. Try a page number or $allLabel.',
          'zh' => '此筛选下没有页。请尝试页码或“$allLabel”。',
          'ja' => 'このフィルターに該当するページはありません。ページ番号または「$allLabel」をお試しください。',
          'ur' => 'اس فلٹر سے کوئی صفحہ نہیں ملا۔ صفحہ نمبر یا $allLabel آزمائیں۔',
          _ => 'No page matches this filter. Try a page number or $allLabel.',
        },
      'ayat' => switch (language) {
          'id' =>
            'Tidak ada ayat pada filter ini. Coba format 2:255, teks Arab ayat, atau filter "$allLabel".',
          'en' =>
            'No verse matches this filter. Try 2:255, Arabic verse text, or $allLabel.',
          'zh' => '此筛选下没有经文。请尝试 2:255、阿拉伯文经文或“$allLabel”。',
          'ja' => 'このフィルターに該当する節はありません。2:255、アラビア語、または「$allLabel」をお試しください。',
          'ur' => 'اس فلٹر سے کوئی آیت نہیں ملی۔ 2:255، عربی آیت کا متن، یا $allLabel آزمائیں۔',
          _ =>
            'No verse matches this filter. Try 2:255, Arabic verse text, or $allLabel.',
        },
      'terjemahan' => switch (language) {
          'id' =>
            'Tidak ada terjemahan pada filter ini. Coba kata dalam teks terjemahan atau filter "$allLabel".',
          'en' =>
            'No translation matches this filter. Try a word from the translation or $allLabel.',
          'zh' => '此筛选下没有翻译结果。请尝试译文中的词或“$allLabel”。',
          'ja' => 'このフィルターに該当する翻訳はありません。訳文の語句または「$allLabel」をお試しください。',
          'ur' => 'اس فلٹر سے کوئی ترجمہ نہیں ملا۔ ترجمے کا کوئی لفظ یا $allLabel آزمائیں۔',
          _ =>
            'No translation matches this filter. Try a word from the translation or $allLabel.',
        },
      _ => switch (language) {
          'id' =>
            'Tidak ada hasil untuk filter ini. Coba filter "$allLabel" atau kata kunci lain.',
          'en' =>
            'No results for this filter. Try $allLabel or a different keyword.',
          'zh' => '此筛选下没有结果。请尝试“$allLabel”或其他关键词。',
          'ja' => 'このフィルターに結果はありません。「$allLabel」や別のキーワードをお試しください。',
          'ur' => 'اس فلٹر کے لیے کوئی نتیجہ نہیں۔ $allLabel یا کوئی اور لفظ آزمائیں۔',
          _ =>
            'No results for this filter. Try $allLabel or a different keyword.',
        },
    };
  }

  static String _getResultsHeading(String language) {
    return switch (language) {
      'id' => 'Hasil',
      'en' => 'Results',
      'zh' => '结果',
      'ja' => '検索結果',
      'ur' => 'نتائج',
      _ => 'Results',
    };
  }

  static String _getSearchPlaceholder(String language) {
    return switch (language) {
      'id' => 'Surah, Juz, halaman, 2:255, teks Arab, atau terjemahan...',
      'en' => 'Surah, Juz, page, 2:255, Arabic text, or translation...',
      'zh' => '章节、卷、页、2:255、阿拉伯文或翻译...',
      'ja' => '章、ジュズ、ページ、2:255、阿拉伯文または翻訳...',
      'ur' => 'سورہ، پارہ، صفحہ، 2:255، عربی متن، یا ترجمہ...',
      _ => 'Surah, Juz, page, 2:255, Arabic text, or translation...',
    };
  }

  static String _getSearchTitle(String language) {
    return switch (language) {
      'id' => 'Cari Al-Qur\'an',
      'en' => 'Search the Qur\'an',
      'zh' => '搜索古兰经',
      'ja' => 'コーランを検索',
      'ur' => 'قرآن میں تلاش کریں',
      _ => 'Search the Qur\'an',
    };
  }

  static String _getSearchByLabel(String language) {
    return switch (language) {
      'id' => 'Kamu dapat mencari berdasarkan:',
      'en' => 'You can search by:',
      'zh' => '您可以按以下方式搜索：',
      'ja' => '次の方法で検索できます：',
      'ur' => 'آپ ان طریقوں سے تلاش کر سکتے ہیں:',
      _ => 'You can search by:',
    };
  }

  static String _getSurahExample(String language) {
    return switch (language) {
      'id' => 'Al-Fatihah, Al-Baqarah, dll.',
      'en' => 'Al-Fatihah, Al-Baqarah, etc.',
      'zh' => '开端章、黄牛章等',
      'ja' => 'アル・ファーティハ、アル・バカラなど',
      'ur' => 'Al-Fatihah, Al-Baqarah، وغیرہ',
      _ => 'Al-Fatihah, Al-Baqarah, etc.',
    };
  }

  static String _getJuzExample(String language) {
    final juzLabel = _getJuz(language);
    return switch (language) {
      'id' => '$juzLabel 1, $juzLabel 2, dll.',
      'en' => '$juzLabel 1, $juzLabel 2, etc.',
      'zh' => '$juzLabel 1、$juzLabel 2 等',
      'ja' => '$juzLabel 1、$juzLabel 2 など',
      'ur' => '$juzLabel 1، $juzLabel 2، وغیرہ',
      _ => '$juzLabel 1, $juzLabel 2, etc.',
    };
  }

  static String _getPageExample(String language) {
    final pageLabel = _getPage(language);
    return switch (language) {
      'id' => '$pageLabel 604, $pageLabel 1, dll.',
      'en' => '$pageLabel 604, $pageLabel 1, etc.',
      'zh' => '$pageLabel 604、$pageLabel 1 等',
      'ja' => '$pageLabel 604、$pageLabel 1 など',
      'ur' => '$pageLabel 604، $pageLabel 1، وغیرہ',
      _ => '$pageLabel 604, $pageLabel 1, etc.',
    };
  }

  static String _getVerseExample(String language) {
    return switch (language) {
      'id' => '2:255, 3:190, dll.',
      'en' => '2:255, 3:190, etc.',
      'zh' => '2:255、3:190 等',
      'ja' => '2:255、3:190 など',
      'ur' => '2:255، 3:190، وغیرہ',
      _ => '2:255, 3:190, etc.',
    };
  }

  static String _getTranslationExample(String language) {
    return switch (language) {
      'id' => 'Kata apa pun dalam teks terjemahan',
      'en' => 'Any word in translation text',
      'zh' => '翻译文本中的任何单词',
      'ja' => '翻訳テキスト内の任意の単語',
      'ur' => 'ترجمے کے متن کا کوئی بھی لفظ',
      _ => 'Any word in translation text',
    };
  }

  static String _getVerseLabel(String language) {
    return switch (language) {
      'id' => 'Ayat',
      'en' => 'Verse',
      'zh' => '经文',
      'ja' => '節',
      'ur' => 'آیت',
      _ => 'Verse',
    };
  }

  static String _getTranslationLabel(String language) {
    return switch (language) {
      'id' => 'Terjemahan',
      'en' => 'Translation',
      'zh' => '翻译',
      'ja' => '翻訳',
      'ur' => 'ترجمہ',
      _ => 'Translation',
    };
  }

  static String _getArabicSearchLabel(String language) {
    return switch (language) {
      'id' => 'Teks Arab ayat',
      'en' => 'Arabic verse text',
      'zh' => '阿拉伯文经文',
      'ja' => 'アラビア語の節',
      'ur' => 'عربی آیت کا متن',
      _ => 'Arabic verse text',
    };
  }

  static String _getArabicSearchExample(String language) {
    return switch (language) {
      'id' => 'Fragmen seperti الرحمن (tanpa harakat juga bisa)',
      'en' => 'A fragment such as الرحمن (works without diacritics too)',
      'zh' => '例如 الرحمن（可无音标）',
      'ja' => '例: الرحمن（短音符なしでも可）',
      'ur' => 'کوئی ٹکڑا جیسے الرحمن (اعراب کے بغیر بھی چلتا ہے)',
      _ => 'A fragment such as الرحمن (works without diacritics too)',
    };
  }

  /// Short query filled into the search field when a category hint is tapped.
  static String getSearchSampleQuery(String kind, String language) {
    return switch (kind) {
      'surah' => 'Al-Fatihah',
      'juz' => '1',
      'page' => '1',
      'ayat' => '2:255',
      'terjemahan' => switch (language) {
          'id' => 'rahmat',
          'en' => 'mercy',
          'zh' => '慈悲',
          'ja' => '慈悲',
          'ur' => 'رحمت',
          _ => 'mercy',
        },
      'arabic' => 'الرحمن',
      _ => '',
    };
  }

  static String _getNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil ditemukan',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      'ur' => 'کوئی نتیجہ نہیں ملا',
      _ => 'No results found',
    };
  }

  static String _getSearchShowAllFilter(String language) {
    return switch (language) {
      'id' => 'Tampilkan semua hasil',
      'en' => 'Show all results',
      'zh' => '显示全部结果',
      'ja' => 'すべての結果を表示',
      'ur' => 'تمام نتائج دکھائیں',
      _ => 'Show all results',
    };
  }

  static String getAiSearchHeading(String language) {
    return switch (language) {
      'id' => 'Temukan di Al-Qur\'an',
      'en' => 'Find in the Qur\'an',
      'zh' => '在古兰经中查找',
      'ja' => 'クルアーンで見つける',
      'ur' => 'قرآن میں تلاش کریں',
      _ => 'Find in the Qur\'an',
    };
  }

  static String getAiSearchScreenSubtitle(String language) {
    return switch (language) {
      'id' => 'Dari ayat, tafsir, doa, dan Asmaul Husna',
      'en' => 'From verses, tafsir, dua, and the Names of Allah',
      'zh' => '来自经文、经注、祈祷和真主的美名',
      'ja' => '節、タフスィール、祈り、アッラーの美名から',
      'ur' => 'آیات، تفسیر، دعا، اور اللہ کے ناموں سے',
      _ => 'From verses, tafsir, dua, and the Names of Allah',
    };
  }

  static String getAiSearchPlaceholder(String language) {
    return switch (language) {
      'id' => 'Cari sabar, rezeki, atau 2:255',
      'en' => 'Search patience, provision, or 2:255',
      'zh' => '搜索忍耐、供养或 2:255',
      'ja' => '忍耐、糧、または 2:255 を検索',
      'ur' => 'صبر، رزق، یا 2:255 تلاش کریں',
      _ => 'Search patience, provision, or 2:255',
    };
  }

  static String getAiSearchTryLabel(String language) {
    return switch (language) {
      'id' => 'Coba',
      'en' => 'Try',
      'zh' => '试试',
      'ja' => '試す',
      'ur' => 'آزمائیں',
      _ => 'Try',
    };
  }

  static String getAiSearchLandingHint(String language) {
    return switch (language) {
      'id' => 'Bisa juga ketik 2:255, juz 30, halaman 5, atau teks Arab.',
      'en' => 'You can also type 2:255, juz 30, page 5, or Arabic text.',
      'zh' => '也可以输入 2:255、juz 30、第 5 页或阿拉伯文。',
      'ja' => '2:255、juz 30、5ページ、アラビア語も入力できます。',
      'ur' => 'آپ 2:255، juz 30، page 5، یا عربی متن بھی لکھ سکتے ہیں۔',
      _ => 'You can also type 2:255, juz 30, page 5, or Arabic text.',
    };
  }

  static String getAiSearchTypeHintLabel(String language) {
    return switch (language) {
      'id' => 'Cara ketik',
      'en' => 'How to type',
      'zh' => '输入方式',
      'ja' => '入力の仕方',
      'ur' => 'کیسے لکھیں',
      _ => 'How to type',
    };
  }

  static List<({String sample, String caption, String query})>
      getAiSearchTypeHints(String language) {
    return switch (language) {
      'id' => const [
          (sample: '2:255', caption: 'Langsung ke ayat', query: '2:255'),
          (sample: 'juz 30', caption: 'Buka juz', query: 'juz 30'),
          (sample: 'halaman 5', caption: 'Buka halaman', query: 'halaman 5'),
        ],
      'zh' => const [
          (sample: '2:255', caption: '直达经文', query: '2:255'),
          (sample: 'juz 30', caption: '打开卷', query: 'juz 30'),
          (sample: '第 5 页', caption: '打开页', query: 'page 5'),
        ],
      'ja' => const [
          (sample: '2:255', caption: '節へ移動', query: '2:255'),
          (sample: 'juz 30', caption: 'ジュズを開く', query: 'juz 30'),
          (sample: '5ページ', caption: 'ページを開く', query: 'page 5'),
        ],
      'ur' => const [
          (sample: '2:255', caption: 'آیت پر جائیں', query: '2:255'),
          (sample: 'juz 30', caption: 'پارہ کھولیں', query: 'juz 30'),
          (sample: 'page 5', caption: 'صفحہ کھولیں', query: 'page 5'),
          ],
      _ => const [
          (sample: '2:255', caption: 'Go to a verse', query: '2:255'),
          (sample: 'juz 30', caption: 'Open a juz', query: 'juz 30'),
          (sample: 'page 5', caption: 'Open a page', query: 'page 5'),
        ],
    };
  }

  static String getAiSearchDirectGroup(String language) {
    return switch (language) {
      'id' => 'Langsung ke',
      'en' => 'Go directly',
      'zh' => '直接前往',
      'ja' => '直接移動',
      'ur' => 'براہ راست جائیں',
      _ => 'Go directly',
    };
  }

  static String getAiSearchArabicGroup(String language) {
    return switch (language) {
      'id' => 'Teks Arab',
      'en' => 'Arabic text',
      'zh' => '阿拉伯文',
      'ja' => 'アラビア語',
      'ur' => 'عربی متن',
      _ => 'Arabic text',
    };
  }

  static String getAiSearchSeeTranslations(String language) {
    return switch (language) {
      'id' => 'Lihat hasil terjemahan',
      'en' => 'See translation results',
      'zh' => '查看译文结果',
      'ja' => '翻訳結果を見る',
      'ur' => 'ترجمے کے نتائج دیکھیں',
      _ => 'See translation results',
    };
  }

  static List<String> getAiSearchExampleQueries(String language) {
    return switch (language) {
      'id' => const [
          'sabar',
          'rezeki',
          'doa untuk orang tua',
          'hati gelisah',
        ],
      'zh' => const ['忍耐', '供养', '为父母祈祷', '内心不安'],
      'ja' => const ['忍耐', '糧', '両親のための祈り', '落ち着かない心'],
      'ur' => const [
          'صبر',
          'رزق',
          'والدین کے لیے دعا',
          'بے چین دل',
          ],
      _ => const [
          'patience',
          'provision',
          'dua for parents',
          'restless heart',
        ],
    };
  }

  static String getAiSearchEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ditemukan',
      'en' => 'Nothing found',
      'zh' => '尚未找到',
      'ja' => 'まだ見つかりません',
      'ur' => 'کچھ نہیں ملا',
      _ => 'Nothing found',
    };
  }

  static String getAiSearchSeeAll(String language) {
    return switch (language) {
      'id' => 'Lihat semua',
      'en' => 'See all',
      'zh' => '查看全部',
      'ja' => 'すべて見る',
      'ur' => 'سب دیکھیں',
      _ => 'See all',
    };
  }

  static String getAiSearchTranslationJump(String language, int count) {
    return switch (language) {
      'id' => 'Hasil terjemahan ($count)',
      'en' => 'Translation results ($count)',
      'zh' => '译文结果 ($count)',
      'ja' => '翻訳結果 ($count)',
      'ur' => 'ترجمے کے نتائج ($count)',
      _ => 'Translation results ($count)',
    };
  }

  static String getAiSearchKurasiBadge(String language) {
    return switch (language) {
      'id' => 'Penjelasan kurasi',
      'en' => 'Curated explanation',
      'zh' => '编辑说明',
      'ja' => '編集による解説',
      'ur' => 'منتخب وضاحت',
      _ => 'Curated explanation',
    };
  }

  static String getAiSearchTypeLabel(String type, String language) {
    return switch (type) {
      'ayah' => switch (language) {
          'id' => 'Ayat',
          'zh' => '经文',
          'ja' => '節',
          'ur' => 'آیت',
          _ => 'Verse',
        },
      'tafsir' => getTafsirPanelTitle(language),
      'surah_info' => getSurahHeaderAboutSurah(language),
      'dua' => switch (language) {
          'id' => 'Doa Nabi',
          'zh' => '先知祈祷',
          'ja' => '預言者の祈り',
          'ur' => 'مسنون دعا',
          _ => 'Prophetic dua',
        },
      'quran_dua' => switch (language) {
          'id' => 'Doa dari Al-Qur\'an',
          'en' => 'Dua from the Qur\'an',
          'zh' => '古兰经中的祈祷',
          'ja' => 'クルアーンの祈り',
          'ur' => 'قرآنی دعا',
          _ => 'Dua from the Qur\'an',
        },
      'asma' => getDuaCategoryLabel('asma', language),
      'science' => getDuaCategoryLabel('science', language),
      'theme' => getDuaCategoryLabel('life_theme', language),
      _ => type,
    };
  }

  static String getAiSearchTafsirSource(String language, int surah, int ayah) {
    final author = switch (language) {
      'id' => 'As-Sa\'di',
      'zh' => 'Mokhtasar',
      'ja' => 'Mokhtasar',
      'ur' => 'Ibn Kathir',
      _ => 'Ibn Kathir',
    };
    return 'Tafsir $author $surah:$ayah';
  }

  static String getAiSearchAsmaSource(String language, String number) {
    return '${getDuaCategoryLabel('asma', language)} #$number';
  }

  static String getAiSearchSurahSource(String language, int surah) {
    return switch (language) {
      'id' => 'QS $surah',
      'zh' => '第$surah章',
      'ja' => '第$surah章',
      'ur' => 'سورہ $surah',
      _ => 'Surah $surah',
    };
  }

  static String getDoaNeedTitle(String language) {
    return switch (language) {
      'id' => 'Doa sesuai kebutuhan',
      'en' => 'Dua for your need',
      'zh' => '按需要查找祈祷',
      'ja' => '必要に応じた祈り',
      'ur' => 'آپ کی ضرورت کے لیے دعا',
      _ => 'Dua for your need',
    };
  }

  static String getDoaNeedEntryLabel(String language) {
    return getDoaNeedTitle(language);
  }

  static String getDoaNeedPrompt(String language) {
    return switch (language) {
      'id' => 'Apa yang sedang kamu butuhkan?',
      'en' => 'What do you need right now?',
      'zh' => '您现在需要什么？',
      'ja' => '今、何が必要ですか？',
      'ur' => 'آپ کو اس وقت کس چیز کی ضرورت ہے؟',
      _ => 'What do you need right now?',
    };
  }

  static String getDoaNeedTier1Header(String language) {
    return getAiSearchTypeLabel('dua', language);
  }

  static String getDoaNeedTier2Header(String language) {
    return getAiSearchTypeLabel('quran_dua', language);
  }

  static String getDoaNeedTier3Header(String language) {
    return switch (language) {
      'id' => 'Ayat terkait — bukan lafaz doa',
      'en' => 'Related verses — not a dua formula',
      'zh' => '相关经文 — 不是祈祷文',
      'ja' => '関連する節 — 祈り文言ではない',
      'ur' => 'متعلقہ آیات — دعا کے الفاظ نہیں',
      _ => 'Related verses — not a dua formula',
    };
  }

  static String getDoaNeedTier3bHeader(String language) {
    return switch (language) {
      'id' => 'Asmaul Husna terkait',
      'en' => 'Related Names of Allah',
      'zh' => '相关的真主美名',
      'ja' => '関連するアッラーの美名',
      'ur' => 'اللہ کے متعلقہ نام',
      _ => 'Related Names of Allah',
    };
  }

  static String getDoaNeedEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ditemukan doa untuk kebutuhan ini',
      'en' => 'No dua found for this need yet',
      'zh' => '尚未找到符合此需要的祈祷',
      'ja' => 'この必要に合う祈りはまだ見つかりません',
      'ur' => 'اس ضرورت کے لیے ابھی کوئی دعا نہیں ملی',
      _ => 'No dua found for this need yet',
    };
  }

  static String getRelatedContentTitle(String language) {
    return switch (language) {
      'id' => 'Jelajah terkait',
      'en' => 'Related content',
      'zh' => '相关内容',
      'ja' => '関連コンテンツ',
      'ur' => 'متعلقہ مواد',
      _ => 'Related content',
    };
  }

  static String getRelatedContentEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada konten terkait',
      'en' => 'No related content yet',
      'zh' => '暂无相关内容',
      'ja' => '関連コンテンツはまだありません',
      'ur' => 'ابھی کوئی متعلقہ مواد نہیں',
      _ => 'No related content yet',
    };
  }

  static String getDoaNeedEmptyLink(String language) {
    return switch (language) {
      'id' => 'Lihat Doa Nabi',
      'en' => 'See prophetic duas',
      'zh' => '查看先知祈祷',
      'ja' => '預言者の祈りを見る',
      'ur' => 'مسنون دعائیں دیکھیں',
      _ => 'See prophetic duas',
    };
  }

  /// Get localized text for settings screen
  static String getSettingsText(String key, String language) {
    return switch (key) {
      'settings_title' => _getSettingsTitle(language),
      'quran_settings_header' => _getQuranSettingsHeader(language),
      'language_title' => _getLanguageTitle(language),
      'language_subtitle' => _getLanguageSubtitle(language),
      'translation_language_title' => _getTranslationLanguageTitle(language),
      'translation_language_subtitle' =>
        _getTranslationLanguageSubtitle(language),
      'show_transliteration_title' => _getShowTransliterationTitle(language),
      'show_transliteration_subtitle' =>
        _getShowTransliterationSubtitle(language),
      'show_translation_title' => _getShowTranslationTitle(language),
      'show_translation_subtitle' => _getShowTranslationSubtitle(language),
      'show_tafsir_title' => _getShowTafsirTitle(language),
      'show_tafsir_subtitle' => _getShowTafsirSubtitle(language),
      'app_settings_header' => _getAppSettingsHeader(language),
      'reminders_header' => _getRemindersHeader(language),
      'weekly_reminder_title' => _getWeeklyReminderTitle(language),
      'weekly_reminder_subtitle' => _getWeeklyReminderSubtitle(language),
      'weekly_reminder_time_title' => _getWeeklyReminderTimeTitle(language),
      'weekly_reminder_time_hint' => _getWeeklyReminderTimeHint(language),
      'weekly_reminder_permission_denied' =>
        _getWeeklyReminderPermissionDenied(language),
      'app_language_title' => _getAppLanguageTitle(language),
      'app_language_subtitle' => _getAppLanguageSubtitle(language),
      'theme_title' => _getThemeTitle(language),
      'theme_subtitle' => _getThemeSubtitle(language),
      'language_indonesian_desc' => _getLanguageIndonesianDesc(language),
      'language_english_desc' => _getLanguageEnglishDesc(language),
      'language_chinese_desc' => _getLanguageChineseDesc(language),
      'language_japanese_desc' => _getLanguageJapaneseDesc(language),
      'language_urdu_desc' => _getLanguageUrduDesc(language),
      'app_language_indonesian_desc' => _getAppLanguageIndonesianDesc(language),
      'app_language_english_desc' => _getAppLanguageEnglishDesc(language),
      'app_language_chinese_desc' => _getAppLanguageChineseDesc(language),
      'app_language_japanese_desc' => _getAppLanguageJapaneseDesc(language),
      'theme_system_desc' => _getThemeSystemDesc(language),
      'theme_light_desc' => _getThemeLightDesc(language),
      'theme_dark_desc' => _getThemeDarkDesc(language),
      'about_header' => _getAboutHeader(language),
      'version_title' => _getVersionTitle(language),
      'support_title' => _getSupportTitle(language),
      'support_subtitle' => _getSupportSubtitle(language),
      'privacy_title' => _getPrivacyTitle(language),
      'privacy_subtitle' => _getPrivacySubtitle(language),
      'terms_title' => _getTermsTitle(language),
      'terms_subtitle' => _getTermsSubtitle(language),
      'rate_app_title' => _getRateAppTitle(language),
      'rate_app_subtitle' => _getRateAppSubtitle(language),
      'share_app_title' => _getShareAppTitle(language),
      'share_app_subtitle' => _getShareAppSubtitle(language),
      'about_app_section' => _getAboutAppSection(language),
      'ramadan_promo_badge_days' => _getRamadanPromoBadgeDays(language),
      'ramadan_promo_badge_today' => _getRamadanPromoBadgeToday(language),
      'ramadan_promo_badge_active' => _getRamadanPromoBadgeActive(language),
      'ramadan_promo_title' => _getRamadanPromoTitle(language),
      'ramadan_promo_body' => _getRamadanPromoBody(language),
      'ramadan_promo_cta_try' => _getRamadanPromoCtaTry(language),
      'ramadan_promo_cta_open' => _getRamadanPromoCtaOpen(language),
      'about_support_section' => _getAboutSupportSection(language),
      'about_legal_section' => _getAboutLegalSection(language),
      'about_feedback_section' => _getAboutFeedbackSection(language),
      'data_sources_title' => _getDataSourcesTitle(language),
      'data_sources_subtitle' => _getDataSourcesSubtitle(language),
      'credits_intro' => _getCreditsIntro(language),
      'credits_section_main' => _getCreditsSectionMain(language),
      'credits_section_mushaf' => _getCreditsSectionMushaf(language),
      'credits_section_translations' => _getCreditsSectionTranslations(language),
      'credits_section_tafsir' => _getCreditsSectionTafsir(language),
      'credits_section_surah_info' => _getCreditsSectionSurahInfo(language),
      'credits_section_audio' => _getCreditsSectionAudio(language),
      'credits_section_fonts' => _getCreditsSectionFonts(language),
      'credits_section_icons' => _getCreditsSectionIcons(language),
      'credits_section_software' => _getCreditsSectionSoftware(language),
      'credits_licenses_title' => _getCreditsLicensesTitle(language),
      'credits_licenses_subtitle' => _getCreditsLicensesSubtitle(language),
      'select_theme_dialog' => _getSelectThemeDialog(language),
      'theme_system' => _getThemeSystem(language),
      'theme_light' => _getThemeLight(language),
      'theme_dark' => _getThemeDark(language),
      'support_dialog_title' => _getSupportDialogTitle(language),
      'support_dialog_content' => _getSupportDialogContent(language),
      'suggest_feature_title' => _getSuggestFeatureTitle(language),
      'suggest_feature_subtitle' => _getSuggestFeatureSubtitle(language),
      'report_bug_title' => _getReportBugTitle(language),
      'report_bug_subtitle' => _getReportBugSubtitle(language),
      'report_problem_action' => _getReportProblemAction(language),
      'feedback_form_title_feature' => _getFeedbackFormTitleFeature(language),
      'feedback_form_title_bug' => _getFeedbackFormTitleBug(language),
      'feedback_title_label' => _getFeedbackTitleLabel(language),
      'feedback_title_hint_feature' => _getFeedbackTitleHintFeature(language),
      'feedback_title_hint_bug' => _getFeedbackTitleHintBug(language),
      'feedback_description_label' => _getFeedbackDescriptionLabel(language),
      'feedback_description_hint' => _getFeedbackDescriptionHint(language),
      'feedback_submit' => _getFeedbackSubmit(language),
      'feedback_submitting' => _getFeedbackSubmitting(language),
      'feedback_success' => _getFeedbackSuccess(language),
      'feedback_success_email_fallback' =>
        _getFeedbackSuccessEmailFallback(language),
      'feedback_error' => _getFeedbackError(language),
      'feedback_error_rate_limited' => _getFeedbackErrorRateLimited(language),
      'feedback_title_required' => _getFeedbackTitleRequired(language),
      'feedback_description_required' =>
        _getFeedbackDescriptionRequired(language),
      'feedback_body_verse' => _getFeedbackBodyVerse(language),
      'feedback_body_reference' => _getFeedbackBodyReference(language),
      'feedback_body_arabic' => _getFeedbackBodyArabic(language),
      'feedback_body_meta' => _getFeedbackBodyMeta(language),
      'feedback_email_subject_bug_verse' =>
        _getFeedbackEmailSubjectBugVerse(language),
      'feedback_email_subject_bug' => _getFeedbackEmailSubjectBug(language),
      'feedback_email_subject_feature' =>
        _getFeedbackEmailSubjectFeature(language),
      'feedback_email_header_feature' =>
        _getFeedbackEmailHeaderFeature(language),
      'feedback_email_header_bug' => _getFeedbackEmailHeaderBug(language),
      'feedback_email_failed' => _getFeedbackEmailFailed(language),
      // Highlight Guide
      'highlight_guide_title' => _getHighlightGuideTitle(language),
      'highlight_guide_intro' => _getHighlightGuideIntro(language),
      'highlight_guide_closing' => _getHighlightGuideClosing(language),
      'highlight_guide_got_it' => _getHighlightGuideGotIt(language),
      'highlight_color_yellow' => _getHighlightColorYellow(language),
      'highlight_color_yellow_desc' => _getHighlightColorYellowDesc(language),
      'highlight_color_orange' => _getHighlightColorOrange(language),
      'highlight_color_orange_desc' => _getHighlightColorOrangeDesc(language),
      'highlight_color_pink' => _getHighlightColorPink(language),
      'highlight_color_pink_desc' => _getHighlightColorPinkDesc(language),
      'highlight_color_red' => _getHighlightColorRed(language),
      'highlight_color_red_desc' => _getHighlightColorRedDesc(language),
      'highlight_color_purple' => _getHighlightColorPurple(language),
      'highlight_color_purple_desc' => _getHighlightColorPurpleDesc(language),
      'highlight_color_blue' => _getHighlightColorBlue(language),
      'highlight_color_blue_desc' => _getHighlightColorBlueDesc(language),
      'highlight_color_cyan' => _getHighlightColorCyan(language),
      'highlight_color_cyan_desc' => _getHighlightColorCyanDesc(language),
      'highlight_color_green' => _getHighlightColorGreen(language),
      'highlight_color_green_desc' => _getHighlightColorGreenDesc(language),
      'highlight_color_teal' => _getHighlightColorTeal(language),
      'highlight_color_teal_desc' => _getHighlightColorTealDesc(language),
      'highlight_color_other' => _getHighlightColorOther(language),
      'highlight_color_other_desc' => _getHighlightColorOtherDesc(language),
      'selected' => _getSelected(language),
      // Notes & Highlights
      'note_title' => _getNoteTitle(language),
      'note_hint' => _getNoteHint(language),
      'delete_note_title' => _getDeleteNoteTitle(language),
      'delete_note_message' => _getDeleteNoteMessage(language),
      'highlight_title' => _getHighlightTitle(language),
      'remove_highlight' => _getRemoveHighlight(language),
      'save' => _getSave(language),
      'cancel' => _getCancel(language),
      'delete' => _getDelete(language),
      // Bookmark Organization
      'bookmark_folder' => _getBookmarkFolder(language),
      'bookmark_tag' => _getBookmarkTag(language),
      'bookmark_color' => _getBookmarkColor(language),
      'bookmark_note' => _getBookmarkNote(language),
      'bookmark_organize' => _getBookmarkOrganize(language),
      'sort_by' => _getSortBy(language),
      'filter_by' => _getFilterBy(language),
      'sort_date' => _getSortDate(language),
      'sort_surah' => _getSortSurah(language),
      'sort_category' => _getSortCategory(language),
      'filter_all' => _getFilterAll(language),
      'filter_folder' => _getFilterFolder(language),
      'filter_tag' => _getFilterTag(language),
      // Text Settings Dialog
      'text_settings_title' => _getTextSettingsTitle(language),
      'text_settings_arabic_size' => _getTextSettingsArabicSize(language),
      'text_settings_translation_size' =>
        _getTextSettingsTranslationSize(language),
      'text_settings_size_label' => _getTextSettingsSizeLabel(language),
      'text_settings_script' => _getTextSettingsScript(language),
      'text_settings_script_subtitle' =>
        _getTextSettingsScriptSubtitle(language),
      'script_uthmani' => _getScriptUthmani(language),
      'script_indopak' => _getScriptIndopak(language),
      'mushaf_two_page_title' => _getMushafTwoPageTitle(language),
      'mushaf_two_page_subtitle' => _getMushafTwoPageSubtitle(language),
      'mushaf_display_title' => _getMushafDisplayTitle(language),
      'page_turn_title' => _getPageTurnTitle(language),
      'page_turn_subtitle' => _getPageTurnSubtitle(language),
      'page_turn_curl' => _getPageTurnCurl(language),
      'page_turn_slide' => _getPageTurnSlide(language),
      'page_turn_none' => _getPageTurnNone(language),
      'page_turn_hint_curl' => _getPageTurnHintCurl(language),
      'page_turn_hint_slide' => _getPageTurnHintSlide(language),
      'page_turn_hint_none' => _getPageTurnHintNone(language),
      'apply' => _getApply(language),
      'transliteration_style_title' => _getTransliterationStyleTitle(language),
      'transliteration_style_original' =>
        _getTransliterationStyleOriginal(language),
      'transliteration_style_readable' =>
        _getTransliterationStyleReadable(language),
      'transliteration_source_title' =>
        _getTransliterationSourceTitle(language),
      'transliteration_source_tajweed' =>
        _getTransliterationSourceTajweed(language),
      'transliteration_source_tajweed_sub' =>
        _getTransliterationSourceTajweedSub(language),
      'transliteration_source_simple' =>
        _getTransliterationSourceSimple(language),
      'transliteration_source_simple_sub' =>
        _getTransliterationSourceSimpleSub(language),
      'transliteration_source_original' =>
        _getTransliterationSourceOriginal(language),
      'transliteration_choice_title' =>
        _getTransliterationChoiceTitle(language),
      'transliteration_style_raw' => _getTransliterationStyleRaw(language),
      'language_name_indonesian' => _getLanguageNameIndonesian(language),
      'language_name_english' => _getLanguageNameEnglish(language),
      'language_name_chinese' => _getLanguageNameChinese(language),
      'language_name_japanese' => _getLanguageNameJapanese(language),
      'language_name_urdu' => _getLanguageNameUrdu(language),
      _ => key,
    };
  }

  static String _getSettingsTitle(String language) {
    return switch (language) {
      'id' => 'Pengaturan',
      'en' => 'Settings',
      'zh' => '设置',
      'ja' => '設定',
      'ur' => 'ترتیبات',
      _ => 'Settings',
    };
  }

  static String _getQuranSettingsHeader(String language) {
    return switch (language) {
      'id' => 'Pengaturan Al-Qur\'an',
      'en' => 'Qur\'an Settings',
      'zh' => '古兰经设置',
      'ja' => 'コーラン設定',
      'ur' => 'قرآن کی ترتیبات',
      _ => 'Qur\'an Settings',
    };
  }

  static String _getLanguageTitle(String language) {
    return switch (language) {
      'id' => 'Bahasa',
      'en' => 'Language',
      'zh' => '语言',
      'ja' => '言語',
      'ur' => 'زبان',
      _ => 'Language',
    };
  }

  static String _getLanguageSubtitle(String language) {
    return switch (language) {
      'id' => 'Menu, terjemahan, tafsir, dan info surat mengikuti bahasa ini.',
      'en' =>
        'Menus, translation, tafsir, and surah info follow this language.',
      'zh' => '菜单、翻译、注释和章节信息均使用此语言。',
      'ja' => 'メニュー、翻訳、タフスィール、スーラ情報はこの言語に従います。',
      'ur' => 'مینو، ترجمہ، تفسیر، اور سورہ کا تعارف اسی زبان میں ہوں گے۔',
      _ => 'Menus, translation, tafsir, and surah info follow this language.',
    };
  }

  static String _getTranslationLanguageTitle(String language) {
    return switch (language) {
      'id' => 'Bahasa Terjemahan',
      'en' => 'Translation Language',
      'zh' => '翻译语言',
      'ja' => '翻訳言語',
      'ur' => 'ترجمے کی زبان',
      _ => 'Translation Language',
    };
  }

  static String _getTranslationLanguageSubtitle(String language) {
    return switch (language) {
      'id' => 'Bahasa yang digunakan untuk teks terjemahan Al-Qur\'an.',
      'en' => 'Language used for Qur\'an translation text.',
      'zh' => '用于古兰经翻译文本的语言。',
      'ja' => 'コーラン翻訳テキストに使用される言語。',
      'ur' => 'قرآن کے ترجمے کے متن کی زبان۔',
      _ => 'Language used for Qur\'an translation text.',
    };
  }

  static String _getShowTransliterationTitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan Transliterasi',
      'en' => 'Show Transliteration',
      'zh' => '显示音译',
      'ja' => '音訳を表示',
      'ur' => 'لاطینی تلفظ دکھائیں',
      _ => 'Show Transliteration',
    };
  }

  static String _getShowTransliterationSubtitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan transliterasi Latin di bawah ayat Arab.',
      'en' => 'Show Latin transliteration under Arabic verses.',
      'zh' => '在阿拉伯经文下方显示拉丁音译。',
      'ja' => 'アラビア語の節の下にラテン音訳を表示。',
      'ur' => 'عربی آیات کے نیچے لاطینی تلفظ دکھائیں۔',
      _ => 'Show Latin transliteration under Arabic verses.',
    };
  }

  static String _getShowTranslationTitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan Terjemahan',
      'en' => 'Show Translation',
      'zh' => '显示翻译',
      'ja' => '翻訳を表示',
      'ur' => 'ترجمہ دکھائیں',
      _ => 'Show Translation',
    };
  }

  static String _getShowTranslationSubtitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan terjemahan untuk setiap ayat',
      'en' => 'Show translation for each verse',
      'zh' => '显示每节经文的翻译',
      'ja' => '各節の翻訳を表示',
      'ur' => 'ہر آیت کا ترجمہ دکھائیں',
      _ => 'Show translation for each verse',
    };
  }

  static String _getShowTafsirTitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan tafsir',
      'en' => 'Show tafsir',
      'zh' => '显示经注',
      'ja' => 'タフスィールを表示',
      'ur' => 'تفسیر دکھائیں',
      _ => 'Show tafsir',
    };
  }

  static String _getShowTafsirSubtitle(String language) {
    return switch (language) {
      'id' =>
        'Penjelasan ayat mengikuti bahasa terjemahan (As-Sa\'di, Ibn Kathir, dll.). Tidak tampil di Mushaf.',
      'en' =>
        'Verse commentary follows translation language (As-Sa\'di, Ibn Kathir, etc.). Hidden in Mushaf mode.',
      'zh' => '经注随翻译语言显示。穆沙夫模式不显示。',
      'ja' => '翻訳言語に合わせたタフスィール。ムスハフでは非表示。',
      'ur' => 'آیت کی تفسیر ترجمے کی زبان کے مطابق ہوتی ہے (As-Sa\'di، Ibn Kathir، وغیرہ)۔ مصحف موڈ میں چھپی رہتی ہے۔',
      _ =>
        'Verse commentary follows translation language. Hidden in Mushaf mode.',
    };
  }

  /// Hint chip copy for the closest reading boundary.
  static String formatResumeHint({
    required String language,
    required ResumeBoundaryKind kind,
    required int remaining,
    int? juzNo,
  }) {
    final count = '$remaining';
    final ayah = remaining == 1 ? 'ayah' : 'ayahs';
    final page = remaining == 1 ? 'page' : 'pages';
    final juz = juzNo ?? '';
    return switch (kind) {
      ResumeBoundaryKind.surahEnd => switch (language) {
          'id' => '$count ayat lagi sampai akhir surah',
          'en' => '$count $ayah until the end of the surah',
          'zh' => '距离本章结束还有 $count 节',
          'ja' => 'このスーラの終わりまであと $count 節',
          'ur' => 'سورہ کے اختتام تک $count آیات',
          _ => '$count $ayah until the end of the surah',
        },
      ResumeBoundaryKind.juzEndAyahs => switch (language) {
          'id' => '$count ayat lagi sampai akhir Juz $juz',
          'en' => '$count $ayah until the end of Juz $juz',
          'zh' => '距离第 $juz 卷结束还有 $count 节',
          'ja' => 'ジュズ $juz の終わりまであと $count 節',
          'ur' => 'پارہ $juz کے اختتام تک $count آیات',
          _ => '$count $ayah until the end of Juz $juz',
        },
      ResumeBoundaryKind.juzEndPages => switch (language) {
          'id' => '$count halaman lagi sampai akhir Juz $juz',
          'en' => '$count $page until the end of Juz $juz',
          'zh' => '距离第 $juz 卷结束还有 $count 页',
          'ja' => 'ジュズ $juz の終わりまであと $count ページ',
          'ur' => 'پارہ $juz کے اختتام تک $count صفحات',
          _ => '$count $page until the end of Juz $juz',
        },
    };
  }

  static String getTafsirPanelTitle(String language) {
    return switch (language) {
      'id' => 'Tafsir',
      'en' => 'Tafsir',
      'zh' => '经注',
      'ja' => 'タフスィール',
      'ur' => 'تفسیر',
      _ => 'Tafsir',
    };
  }

  static String getTafsirReadAction(String language) {
    return switch (language) {
      'id' => 'Baca tafsir ayat ini',
      'en' => 'Read tafsir for this verse',
      'zh' => '阅读本节经注',
      'ja' => 'この節のタフスィールを読む',
      'ur' => 'اس آیت کی تفسیر پڑھیں',
      _ => 'Read tafsir for this verse',
    };
  }

  static String getTafsirSheetTitle(String language, int surahId, int ayahNo) {
    final ref = '$surahId:$ayahNo';
    return switch (language) {
      'id' => 'Tafsir ayat $ref',
      'en' => 'Tafsir for $ref',
      'zh' => '经注 $ref',
      'ja' => 'タフスィール $ref',
      'ur' => '$ref کی تفسیر',
      _ => 'Tafsir for $ref',
    };
  }

  static String getTafsirRangeLabel(String language, String range) {
    return switch (language) {
      'id' => 'Mencakup ayat $range',
      'en' => 'Covers verses $range',
      'zh' => '涵盖经文 $range',
      'ja' => '対象: $range',
      'ur' => 'آیات $range پر مشتمل',
      _ => 'Covers verses $range',
    };
  }

  static String getTafsirUnavailable(String language) {
    return switch (language) {
      'id' => 'Tafsir tidak tersedia untuk ayat ini.',
      'en' => 'Tafsir not available for this verse.',
      'zh' => '此节暂无经注。',
      'ja' => 'この節のタフスィールはありません。',
      'ur' => 'اس آیت کی تفسیر دستیاب نہیں۔',
      _ => 'Tafsir not available for this verse.',
    };
  }

  /// Makkiyah / Madaniyah labels from tafsir metadata.
  static String getTafsirRevelationLabel(
      String language, String revelationType) {
    final isMadani = revelationType.toLowerCase().startsWith('mad');
    return switch (language) {
      'id' => isMadani ? 'Madaniyah' : 'Makkiyah',
      'en' => isMadani ? 'Madaniyah' : 'Makkiyah',
      'zh' => isMadani ? '麦地那章' : '麦加章',
      'ja' => isMadani ? 'マディーナ啓示' : 'マッカ啓示',
      'ur' => isMadani ? 'مدنی' : 'مکی',
      _ => isMadani ? 'Madaniyah' : 'Makkiyah',
    };
  }

  static String _getAppSettingsHeader(String language) {
    return switch (language) {
      'id' => 'Pengaturan Aplikasi',
      'en' => 'App Settings',
      'zh' => '应用设置',
      'ja' => 'アプリ設定',
      'ur' => 'ایپ کی ترتیبات',
      _ => 'App Settings',
    };
  }

  static String _getRemindersHeader(String language) {
    return switch (language) {
      'id' => 'Pengingat',
      'en' => 'Reminders',
      'zh' => '提醒',
      'ja' => 'リマインダー',
      'ur' => 'یاد دہانیاں',
      _ => 'Reminders',
    };
  }

  static String _getWeeklyReminderTitle(String language) {
    return switch (language) {
      'id' => 'Pengingat baca mingguan',
      'en' => 'Weekly reading reminder',
      'zh' => '每周阅读提醒',
      'ja' => '週間読書リマインダー',
      'ur' => 'ہفتہ وار پڑھنے کی یاد دہانی',
      _ => 'Weekly reading reminder',
    };
  }

  static String _getWeeklyReminderSubtitle(String language) {
    return switch (language) {
      'id' => 'Setiap Jumat sore — cek apakah kamu sudah membaca minggu ini.',
      'en' => 'Every Friday afternoon — check if you\'ve read this week.',
      'zh' => '每周五下午 — 检查本周是否已阅读。',
      'ja' => '毎週金曜午後 — 今週読んだか確認します。',
      'ur' => 'ہر جمعہ کی سہ پہر — دیکھیں کہ آپ نے اس ہفتے پڑھا یا نہیں۔',
      _ => 'Every Friday afternoon — check if you\'ve read this week.',
    };
  }

  static String _getWeeklyReminderTimeTitle(String language) {
    return switch (language) {
      'id' => 'Waktu pengingat',
      'en' => 'Reminder time',
      'zh' => '提醒时间',
      'ja' => 'リマインダー時刻',
      'ur' => 'یاد دہانی کا وقت',
      _ => 'Reminder time',
    };
  }

  static String _getWeeklyReminderTimeHint(String language) {
    return switch (language) {
      'id' => 'Waktu Ashar bervariasi — sesuaikan jika perlu.',
      'en' => 'Asr time varies — adjust if needed.',
      'zh' => '晡礼时间因地区而异 — 可按需调整。',
      'ja' => 'アスルの時間は地域により異なります — 必要に応じて調整してください。',
      'ur' => 'عصر کا وقت بدلتا رہتا ہے — ضرورت ہو تو تبدیل کریں۔',
      _ => 'Asr time varies — adjust if needed.',
    };
  }

  static String _getWeeklyReminderPermissionDenied(String language) {
    return switch (language) {
      'id' =>
        'Izin notifikasi ditolak. Aktifkan di pengaturan perangkat untuk menerima pengingat.',
      'en' =>
        'Notification permission denied. Enable it in device settings to receive reminders.',
      'zh' => '通知权限被拒绝。请在设备设置中启用以接收提醒。',
      'ja' => '通知の許可が拒否されました。リマインダーを受け取るには端末設定で有効にしてください。',
      'ur' => 'اطلاع کی اجازت نہیں دی گئی۔ یاد دہانیاں پانے کے لیے ڈیوائس کی ترتیبات میں اسے فعال کریں۔',
      _ =>
        'Notification permission denied. Enable it in device settings to receive reminders.',
    };
  }

  static String _getAppLanguageTitle(String language) {
    return switch (language) {
      'id' => 'Bahasa Aplikasi',
      'en' => 'App Language',
      'zh' => '应用语言',
      'ja' => 'アプリ言語',
      'ur' => 'ایپ کی زبان',
      _ => 'App Language',
    };
  }

  static String _getAppLanguageSubtitle(String language) {
    return switch (language) {
      'id' => 'Bahasa untuk menu dan antarmuka aplikasi.',
      'en' => 'Language for menus and app interface.',
      'zh' => '菜单和应用界面的语言。',
      'ja' => 'メニューとアプリインターフェースの言語。',
      'ur' => 'مینو اور ایپ انٹرفیس کی زبان۔',
      _ => 'Language for menus and app interface.',
    };
  }

  static String _getThemeTitle(String language) {
    return switch (language) {
      'id' => 'Tema',
      'en' => 'Theme',
      'zh' => '主题',
      'ja' => 'テーマ',
      'ur' => 'تھیم',
      _ => 'Theme',
    };
  }

  static String _getThemeSubtitle(String language) {
    return switch (language) {
      'id' => 'Pilih Terang, Gelap, atau default Sistem.',
      'en' => 'Choose Light, Dark, or System default.',
      'zh' => '选择浅色、深色或系统默认。',
      'ja' => 'ライト、ダーク、またはシステムデフォルトを選択。',
      'ur' => 'ہلکا، گہرا، یا سسٹم ڈیفالٹ منتخب کریں۔',
      _ => 'Choose Light, Dark, or System default.',
    };
  }

  // Language option descriptions
  static String _getLanguageIndonesianDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Indonesia',
      'en' => 'Menu and content in Indonesian',
      'zh' => '菜单和内容使用印尼语',
      'ja' => 'メニューとコンテンツはインドネシア語',
      'ur' => 'مینو اور مواد انڈونیشیائی میں',
      _ => 'Menu and content in Indonesian',
    };
  }

  static String _getLanguageEnglishDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Inggris',
      'en' => 'Menu and content in English',
      'zh' => '菜单和内容使用英语',
      'ja' => 'メニューとコンテンツは英語',
      'ur' => 'مینو اور مواد انگریزی میں',
      _ => 'Menu and content in English',
    };
  }

  static String _getLanguageChineseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Mandarin',
      'en' => 'Menu and content in Chinese',
      'zh' => '菜单和内容使用中文',
      'ja' => 'メニューとコンテンツは中国語',
      'ur' => 'مینو اور مواد چینی میں',
      _ => 'Menu and content in Chinese',
    };
  }

  static String _getLanguageUrduDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Urdu',
      'en' => 'Menu and content in Urdu',
      'zh' => '菜单和内容使用乌尔都语',
      'ja' => 'メニューとコンテンツはウルドゥー語',
      'ur' => 'مینو اور مواد اردو میں',
      _ => 'Menu and content in Urdu',
    };
  }

  static String _getLanguageJapaneseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Jepang',
      'en' => 'Menu and content in Japanese',
      'zh' => '菜单和内容使用日语',
      'ja' => 'メニューとコンテンツは日本語',
      'ur' => 'مینو اور مواد جاپانی میں',
      _ => 'Menu and content in Japanese',
    };
  }

  // App language option descriptions (different from translation language)
  static String _getAppLanguageIndonesianDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Indonesia',
      'en' => 'Menu and interface in Indonesian',
      'zh' => '菜单和界面使用印尼语',
      'ja' => 'メニューとインターフェースはインドネシア語',
      'ur' => 'مینو اور انٹرفیس انڈونیشیائی میں',
      _ => 'Menu and interface in Indonesian',
    };
  }

  static String _getAppLanguageEnglishDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Inggris',
      'en' => 'Menu and interface in English',
      'zh' => '菜单和界面使用英语',
      'ja' => 'メニューとインターフェースは英語',
      'ur' => 'مینو اور انٹرفیس انگریزی میں',
      _ => 'Menu and interface in English',
    };
  }

  static String _getAppLanguageChineseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Mandarin',
      'en' => 'Menu and interface in Chinese',
      'zh' => '菜单和界面使用中文',
      'ja' => 'メニューとインターフェースは中国語',
      'ur' => 'مینو اور انٹرفیس چینی میں',
      _ => 'Menu and interface in Chinese',
    };
  }

  static String _getAppLanguageJapaneseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Jepang',
      'en' => 'Menu and interface in Japanese',
      'zh' => '菜单和界面使用日语',
      'ja' => 'メニューとインターフェースは日本語',
      'ur' => 'مینو اور انٹرفیس جاپانی میں',
      _ => 'Menu and interface in Japanese',
    };
  }

  // Theme option descriptions
  static String _getThemeSystemDesc(String language) {
    return switch (language) {
      'id' => 'Mengikuti pengaturan tema sistem perangkat',
      'en' => 'Follow device system theme settings',
      'zh' => '跟随设备系统主题设置',
      'ja' => 'デバイスのシステムテーマ設定に従う',
      'ur' => 'ڈیوائس کی سسٹم تھیم کی ترتیبات اپنائیں',
      _ => 'Follow device system theme settings',
    };
  }

  static String _getThemeLightDesc(String language) {
    return switch (language) {
      'id' => 'Tema terang untuk penggunaan di siang hari',
      'en' => 'Light theme for daytime use',
      'zh' => '浅色主题，适合白天使用',
      'ja' => '昼間の使用に適したライトテーマ',
      'ur' => 'دن کے وقت کے لیے ہلکا تھیم',
      _ => 'Light theme for daytime use',
    };
  }

  static String _getThemeDarkDesc(String language) {
    return switch (language) {
      'id' => 'Tema gelap untuk penggunaan di malam hari',
      'en' => 'Dark theme for nighttime use',
      'zh' => '深色主题，适合夜间使用',
      'ja' => '夜間の使用に適したダークテーマ',
      'ur' => 'رات کے وقت کے لیے گہرا تھیم',
      _ => 'Dark theme for nighttime use',
    };
  }

  static String _getAboutHeader(String language) {
    return switch (language) {
      'id' => 'Tentang',
      'en' => 'About',
      'zh' => '关于',
      'ja' => 'について',
      'ur' => 'تعارف',
      _ => 'About',
    };
  }

  static String _getVersionTitle(String language) {
    return switch (language) {
      'id' => 'Versi aplikasi',
      'en' => 'Version',
      'zh' => '版本',
      'ja' => 'バージョン',
      'ur' => 'ورژن',
      _ => 'Version',
    };
  }

  static String _getSupportTitle(String language) {
    return switch (language) {
      'id' => 'Dukung Quran Offline',
      'en' => 'Support Quran Offline',
      'zh' => '支持 Quran Offline',
      'ja' => 'Quran Offline をサポート',
      'ur' => 'Quran Offline کی مدد کریں',
      _ => 'Support Quran Offline',
    };
  }

  static String _getSupportSubtitle(String language) {
    return switch (language) {
      'id' => 'Donasi opsional — bantu app tetap gratis & tanpa iklan',
      'en' => 'Optional donation — keep the app free & ad-free',
      'zh' => '可选捐赠 — 帮助应用保持免费且无广告',
      'ja' => '任意の寄付 — 無料・広告なしのまま維持',
      'ur' => 'اختیاری عطیہ — ایپ کو مفت اور اشتہارات سے پاک رکھیں',
      _ => 'Optional donation — keep the app free & ad-free',
    };
  }

  static String _getPrivacyTitle(String language) {
    return switch (language) {
      'id' => 'Kebijakan Privasi',
      'en' => 'Privacy Policy',
      'zh' => '隐私政策',
      'ja' => 'プライバシーポリシー',
      'ur' => 'رازداری کی پالیسی',
      _ => 'Privacy Policy',
    };
  }

  static String _getPrivacySubtitle(String language) {
    return switch (language) {
      'id' =>
        'Baca bagaimana kami menangani privasi (tanpa iklan, tanpa pelacakan).',
      'en' => 'Read how we handle privacy (no ads, no tracking).',
      'zh' => '阅读我们如何处理隐私（无广告，无跟踪）。',
      'ja' => 'プライバシーの処理方法を読む（広告なし、追跡なし）。',
      'ur' => 'پڑھیں ہم رازداری کو کیسے سنبھالتے ہیں (نہ اشتہارات، نہ ٹریکنگ)۔',
      _ => 'Read how we handle privacy (no ads, no tracking).',
    };
  }

  static String _getTermsTitle(String language) {
    return switch (language) {
      'id' => 'Ketentuan Layanan',
      'en' => 'Terms of Service',
      'zh' => '服务条款',
      'ja' => '利用規約',
      'ur' => 'سروس کی شرائط',
      _ => 'Terms of Service',
    };
  }

  static String _getTermsSubtitle(String language) {
    return switch (language) {
      'id' => 'Tinjau ketentuan untuk menggunakan aplikasi.',
      'en' => 'Review the terms for using the app.',
      'zh' => '查看使用应用的条款。',
      'ja' => 'アプリを使用するための条件を確認。',
      'ur' => 'ایپ کے استعمال کی شرائط دیکھیں۔',
      _ => 'Review the terms for using the app.',
    };
  }

  static String _getRateAppTitle(String language) {
    return switch (language) {
      'id' => 'Beri ulasan',
      'en' => 'Rate this app',
      'zh' => '评价此应用',
      'ja' => 'このアプリを評価',
      'ur' => 'اس ایپ کی ریٹنگ دیں',
      _ => 'Rate this app',
    };
  }

  static String _getRateAppSubtitle(String language) {
    return switch (language) {
      'id' => 'Bantu kami dengan ulasan kamu di Google Play.',
      'en' => 'Support us with a review on Google Play.',
      'zh' => '在 Google Play 留下你的评价。',
      'ja' => 'Google Play でレビューをお願いします。',
      'ur' => 'Google Play پر ریویو دے کر ہماری مدد کریں۔',
      _ => 'Support us with a review on Google Play.',
    };
  }

  static String _getShareAppTitle(String language) {
    return switch (language) {
      'id' => 'Bagikan Quran Offline',
      'en' => 'Share Quran Offline',
      'zh' => '分享 Quran Offline',
      'ja' => 'Quran Offline を共有',
      'ur' => 'Quran Offline شیئر کریں',
      _ => 'Share Quran Offline',
    };
  }

  static String _getShareAppSubtitle(String language) {
    return switch (language) {
      'id' => 'Undang teman memakai app ini',
      'en' => 'Invite friends to use this app',
      'zh' => '邀请好友使用此应用',
      'ja' => '友だちにこのアプリを紹介',
      'ur' => 'دوستوں کو یہ ایپ استعمال کرنے کی دعوت دیں',
      _ => 'Invite friends to use this app',
    };
  }

  static String _getAboutAppSection(String language) {
    return switch (language) {
      'id' => 'Aplikasi',
      'en' => 'App',
      'zh' => '应用',
      'ja' => 'アプリ',
      'ur' => 'ایپ',
      _ => 'App',
    };
  }

  static String _getRamadanPromoBadgeDays(String language) {
    return switch (language) {
      'id' => 'Ramadan %d hari lagi',
      'en' => 'Ramadan in %d days',
      'zh' => '距斋月还有 %d 天',
      'ja' => 'ラマダーンまであと %d 日',
      'ur' => 'رمضان میں %d دن باقی',
      _ => 'Ramadan in %d days',
    };
  }

  static String _getRamadanPromoBadgeToday(String language) {
    return switch (language) {
      'id' => 'Ramadan dimulai hari ini',
      'en' => 'Ramadan starts today',
      'zh' => '斋月今天开始',
      'ja' => 'ラマダーン開始',
      'ur' => 'رمضان آج سے شروع',
      _ => 'Ramadan starts today',
    };
  }

  static String _getRamadanPromoBadgeActive(String language) {
    return switch (language) {
      'id' => 'Sedang Ramadan',
      'en' => 'Ramadan is here',
      'zh' => '斋月进行中',
      'ja' => 'ラマダーン中',
      'ur' => 'رمضان آ گیا',
      _ => 'Ramadan is here',
    };
  }

  static String _getRamadanPromoTitle(String language) {
    return switch (language) {
      'id' => 'Siap sambut Ramadan?',
      'en' => 'Ready for Ramadan?',
      'zh' => '准备好迎接斋月了吗？',
      'ja' => 'ラマダーンの準備はできましたか？',
      'ur' => 'رمضان کے لیے تیار ہیں؟',
      _ => 'Ready for Ramadan?',
    };
  }

  static String _getRamadanPromoBody(String language) {
    return switch (language) {
      'id' => 'Lacak puasa, tarawih, dan tadarus dalam satu app.',
      'en' => 'Track fasting, tarawih, and Quran reading in one app.',
      'zh' => '在一个应用中记录斋戒、塔拉威和古兰经诵读。',
      'ja' => '断食・タラウィーフ・クルアーン読誦を一つのアプリで。',
      'ur' => 'روزے، تراویح، اور قرآن کی تلاوت ایک ہی ایپ میں ٹریک کریں۔',
      _ => 'Track fasting, tarawih, and Quran reading in one app.',
    };
  }

  static String _getRamadanPromoCtaTry(String language) {
    return switch (language) {
      'id' => 'Coba Ramadan Tracker',
      'en' => 'Try Ramadan Tracker',
      'zh' => '试试 Ramadan Tracker',
      'ja' => 'Ramadan Tracker を試す',
      'ur' => 'Ramadan Tracker آزمائیں',
      _ => 'Try Ramadan Tracker',
    };
  }

  static String _getRamadanPromoCtaOpen(String language) {
    return switch (language) {
      'id' => 'Buka Ramadan Tracker',
      'en' => 'Open Ramadan Tracker',
      'zh' => '打开 Ramadan Tracker',
      'ja' => 'Ramadan Tracker を開く',
      'ur' => 'Ramadan Tracker کھولیں',
      _ => 'Open Ramadan Tracker',
    };
  }

  static String getRamadanPromoBadge(
      String language, int daysUntil, bool inRamadan) {
    if (inRamadan) {
      return _getRamadanPromoBadgeActive(language);
    }
    if (daysUntil <= 0) {
      return _getRamadanPromoBadgeToday(language);
    }
    return _getRamadanPromoBadgeDays(language).replaceFirst('%d', '$daysUntil');
  }

  static String _getAboutSupportSection(String language) {
    return switch (language) {
      'id' => 'Dukungan',
      'en' => 'Support',
      'zh' => '支持',
      'ja' => 'サポート',
      'ur' => 'مدد',
      _ => 'Support',
    };
  }

  static String _getAboutLegalSection(String language) {
    return switch (language) {
      'id' => 'Legal',
      'en' => 'Legal',
      'zh' => '法律信息',
      'ja' => '法的情報',
      'ur' => 'قانونی',
      _ => 'Legal',
    };
  }

  static String _getAboutFeedbackSection(String language) {
    return switch (language) {
      'id' => 'Umpan balik',
      'en' => 'Feedback',
      'zh' => '反馈',
      'ja' => 'フィードバック',
      'ur' => 'رائے',
      _ => 'Feedback',
    };
  }

  static String _getDataSourcesTitle(String language) {
    return switch (language) {
      'id' => 'Kredit & sumber',
      'en' => 'Credits & sources',
      'zh' => '致谢与来源',
      'ja' => 'クレジットと出典',
      'ur' => 'کریڈٹس اور ذرائع',
      _ => 'Credits & sources',
    };
  }

  static String _getDataSourcesSubtitle(String language) {
    return switch (language) {
      'id' => 'Teks, terjemahan, tafsir, audio, dan font',
      'en' => 'Text, translations, tafsir, audio and fonts',
      'zh' => '经文、翻译、经注、音频与字体',
      'ja' => '本文・翻訳・タフスィール・音声・フォント',
      'ur' => 'متن، تراجم، تفسیر، آڈیو اور فونٹس',
      _ => 'Text, translations, tafsir, audio and fonts',
    };
  }

  static String _getCreditsIntro(String language) {
    return switch (language) {
      'id' =>
        'Aplikasi ini memakai karya dari sumber berikut. Ketuk untuk membuka halaman atau lisensinya.',
      'en' =>
        'This app is built on the work of the sources below. Tap one to open its page or licence.',
      'zh' => '本应用使用了以下来源的成果。点按即可打开其页面或许可。',
      'ja' => 'このアプリは以下の提供元の成果を利用しています。タップするとページまたはライセンスを開きます。',
      'ur' =>
        'یہ ایپ درج ذیل ذرائع کے کام پر مبنی ہے۔ صفحہ یا لائسنس کھولنے کے لیے ٹیپ کریں۔',
      _ =>
        'This app is built on the work of the sources below. Tap one to open its page or licence.',
    };
  }

  static String _getCreditsSectionMain(String language) {
    return switch (language) {
      'id' => 'Sumber utama',
      'en' => 'Main sources',
      'zh' => '主要来源',
      'ja' => '主な提供元',
      'ur' => 'بنیادی ذرائع',
      _ => 'Main sources',
    };
  }

  static String _getCreditsSectionMushaf(String language) {
    return switch (language) {
      'id' => 'Mushaf',
      'en' => 'Mushaf',
      'zh' => '穆斯哈夫',
      'ja' => 'ムスハフ',
      'ur' => 'مصحف',
      _ => 'Mushaf',
    };
  }

  static String _getCreditsSectionTranslations(String language) {
    return switch (language) {
      'id' => 'Terjemahan',
      'en' => 'Translations',
      'zh' => '翻译',
      'ja' => '翻訳',
      'ur' => 'تراجم',
      _ => 'Translations',
    };
  }

  static String _getCreditsSectionTafsir(String language) {
    return switch (language) {
      'id' => 'Tafsir',
      'en' => 'Tafsir',
      'zh' => '经注',
      'ja' => 'タフスィール',
      'ur' => 'تفسیر',
      _ => 'Tafsir',
    };
  }

  static String _getCreditsSectionSurahInfo(String language) {
    return switch (language) {
      'id' => 'Info surah & transliterasi',
      'en' => 'Surah info & transliteration',
      'zh' => '章节介绍与转写',
      'ja' => 'スーラ情報と翻字',
      'ur' => 'سورہ کی معلومات اور نقل حرفی',
      _ => 'Surah info & transliteration',
    };
  }

  static String _getCreditsSectionAudio(String language) {
    return switch (language) {
      'id' => 'Audio murattal',
      'en' => 'Recitation audio',
      'zh' => '诵读音频',
      'ja' => '朗読音声',
      'ur' => 'تلاوت کی آڈیو',
      _ => 'Recitation audio',
    };
  }

  static String _getCreditsSectionFonts(String language) {
    return switch (language) {
      'id' => 'Font',
      'en' => 'Fonts',
      'zh' => '字体',
      'ja' => 'フォント',
      'ur' => 'فونٹس',
      _ => 'Fonts',
    };
  }

  static String _getCreditsSectionIcons(String language) {
    return switch (language) {
      'id' => 'Ikon Jelajahi',
      'en' => 'Explore icons',
      'zh' => '探索图标',
      'ja' => '探索のアイコン',
      'ur' => 'ایکسپلور کے آئیکنز',
      _ => 'Explore icons',
    };
  }

  static String _getCreditsSectionSoftware(String language) {
    return switch (language) {
      'id' => 'Perangkat lunak',
      'en' => 'Software',
      'zh' => '软件',
      'ja' => 'ソフトウェア',
      'ur' => 'سافٹ ویئر',
      _ => 'Software',
    };
  }

  static String _getCreditsLicensesTitle(String language) {
    return switch (language) {
      'id' => 'Lisensi sumber terbuka',
      'en' => 'Open-source licences',
      'zh' => '开源许可',
      'ja' => 'オープンソースライセンス',
      'ur' => 'اوپن سورس لائسنس',
      _ => 'Open-source licences',
    };
  }

  static String _getCreditsLicensesSubtitle(String language) {
    return switch (language) {
      'id' => 'Paket dan font di dalam aplikasi',
      'en' => 'Packages and fonts in the app',
      'zh' => '应用内的软件包与字体',
      'ja' => 'アプリ内のパッケージとフォント',
      'ur' => 'ایپ میں شامل پیکجز اور فونٹس',
      _ => 'Packages and fonts in the app',
    };
  }

  static String _getSelectThemeDialog(String language) {
    return switch (language) {
      'id' => 'Pilih Tema',
      'en' => 'Select Theme',
      'zh' => '选择主题',
      'ja' => 'テーマを選択',
      'ur' => 'تھیم منتخب کریں',
      _ => 'Select Theme',
    };
  }

  static String _getThemeSystem(String language) {
    return switch (language) {
      'id' => 'Sistem',
      'en' => 'System',
      'zh' => '系统',
      'ja' => 'システム',
      'ur' => 'سسٹم',
      _ => 'System',
    };
  }

  static String _getThemeLight(String language) {
    return switch (language) {
      'id' => 'Terang',
      'en' => 'Light',
      'zh' => '浅色',
      'ja' => 'ライト',
      'ur' => 'ہلکا',
      _ => 'Light',
    };
  }

  static String _getThemeDark(String language) {
    return switch (language) {
      'id' => 'Gelap',
      'en' => 'Dark',
      'zh' => '深色',
      'ja' => 'ダーク',
      'ur' => 'گہرا',
      _ => 'Dark',
    };
  }

  static String _getSupportDialogTitle(String language) {
    return switch (language) {
      'id' => 'Dukung pengembang',
      'en' => 'Support the developer',
      'zh' => '支持开发者',
      'ja' => '開発者をサポート',
      'ur' => 'ڈویلپر کی مدد کریں',
      _ => 'Support the developer',
    };
  }

  static String _getSupportDialogContent(String language) {
    return switch (language) {
      'id' => 'Ini adalah donasi eksternal opsional dan tidak membuka fitur.',
      'en' =>
        'This is an optional external donation and does not unlock features.',
      'zh' => '这是可选的外部捐赠，不会解锁功能。',
      'ja' => 'これはオプションの外部寄付であり、機能のロックを解除しません。',
      'ur' => 'یہ ایک اختیاری بیرونی عطیہ ہے اور اس سے کوئی فیچر نہیں کھلتا۔',
      _ =>
        'This is an optional external donation and does not unlock features.',
    };
  }

  static String _getSuggestFeatureTitle(String language) {
    return switch (language) {
      'id' => 'Ajukan fitur baru',
      'en' => 'Suggest a feature',
      'zh' => '建议新功能',
      'ja' => '新機能を提案',
      'ur' => 'فیچر تجویز کریں',
      _ => 'Suggest a feature',
    };
  }

  static String _getSuggestFeatureSubtitle(String language) {
    return switch (language) {
      'id' => 'Kirim ide fitur ke tim pengembang',
      'en' => 'Send a feature idea to the team',
      'zh' => '向开发团队发送功能建议',
      'ja' => '開発チームに機能アイデアを送る',
      'ur' => 'ٹیم کو فیچر کا خیال بھیجیں',
      _ => 'Send a feature idea to the team',
    };
  }

  static String _getReportBugTitle(String language) {
    return switch (language) {
      'id' => 'Laporkan masalah',
      'en' => 'Report a problem',
      'zh' => '报告问题',
      'ja' => '問題を報告',
      'ur' => 'مسئلہ رپورٹ کریں',
      _ => 'Report a problem',
    };
  }

  static String _getReportBugSubtitle(String language) {
    return switch (language) {
      'id' => 'Bug, tampilan salah, atau perilaku tidak wajar',
      'en' => 'Bugs, display issues, or unexpected behavior',
      'zh' => '错误、显示异常或意外行为',
      'ja' => 'バグ、表示の問題、想定外の動作',
      'ur' => 'خرابیاں، ڈسپلے کے مسائل، یا غیر متوقع رویہ',
      _ => 'Bugs, display issues, or unexpected behavior',
    };
  }

  static String _getReportProblemAction(String language) {
    return switch (language) {
      'id' => 'Laporkan masalah',
      'en' => 'Report a problem',
      'zh' => '报告问题',
      'ja' => '問題を報告',
      'ur' => 'مسئلہ رپورٹ کریں',
      _ => 'Report a problem',
    };
  }

  static String _getFeedbackFormTitleFeature(String language) {
    return switch (language) {
      'id' => 'Ajukan fitur baru',
      'en' => 'Suggest a feature',
      'zh' => '建议新功能',
      'ja' => '新機能を提案',
      'ur' => 'فیچر تجویز کریں',
      _ => 'Suggest a feature',
    };
  }

  static String _getFeedbackFormTitleBug(String language) {
    return switch (language) {
      'id' => 'Laporkan masalah',
      'en' => 'Report a problem',
      'zh' => '报告问题',
      'ja' => '問題を報告',
      'ur' => 'مسئلہ رپورٹ کریں',
      _ => 'Report a problem',
    };
  }

  static String _getFeedbackTitleLabel(String language) {
    return switch (language) {
      'id' => 'Judul',
      'en' => 'Title',
      'zh' => '标题',
      'ja' => 'タイトル',
      'ur' => 'عنوان',
      _ => 'Title',
    };
  }

  static String _getFeedbackTitleHintFeature(String language) {
    return switch (language) {
      'id' => 'Mis. mode malam untuk Mushaf',
      'en' => 'e.g. Night mode for Mushaf',
      'zh' => '例如： Mushaf 夜间模式',
      'ja' => '例： Mushaf のナイトモード',
      'ur' => 'مثلاً مصحف کے لیے نائٹ موڈ',
      _ => 'e.g. Night mode for Mushaf',
    };
  }

  static String _getFeedbackTitleHintBug(String language) {
    return switch (language) {
      'id' => 'Mis. Warna tajweed salah di QS 56:91',
      'en' => 'e.g. Wrong tajweed color on QS 56:91',
      'zh' => '例如： 56:91 泰吉维德颜色错误',
      'ja' => '例： 56:91 のタジウィード色が誤り',
      'ur' => 'مثلاً QS 56:91 پر تجوید کا غلط رنگ',
      _ => 'e.g. Wrong tajweed color on QS 56:91',
    };
  }

  static String _getFeedbackDescriptionLabel(String language) {
    return switch (language) {
      'id' => 'Deskripsi',
      'en' => 'Description',
      'zh' => '描述',
      'ja' => '説明',
      'ur' => 'تفصیل',
      _ => 'Description',
    };
  }

  static String _getFeedbackDescriptionHint(String language) {
    return switch (language) {
      'id' =>
        'Jelaskan detailnya. Untuk bug, sebutkan langkah untuk memunculkannya.',
      'en' => 'Describe in detail. For bugs, include steps to reproduce.',
      'zh' => '请详细说明。如是错误，请附上重现步骤。',
      'ja' => '詳しく記入してください。バグの場合は再現手順も。',
      'ur' => 'تفصیل سے لکھیں۔ خرابی کی صورت میں اسے دہرانے کے مراحل بھی لکھیں۔',
      _ => 'Describe in detail. For bugs, include steps to reproduce.',
    };
  }

  static String _getFeedbackSubmit(String language) {
    return switch (language) {
      'id' => 'Kirim',
      'en' => 'Submit',
      'zh' => '提交',
      'ja' => '送信',
      'ur' => 'بھیجیں',
      _ => 'Submit',
    };
  }

  static String _getFeedbackSubmitting(String language) {
    return switch (language) {
      'id' => 'Mengirim…',
      'en' => 'Submitting…',
      'zh' => '提交中…',
      'ja' => '送信中…',
      'ur' => 'بھیجا جا رہا ہے…',
      _ => 'Submitting…',
    };
  }

  static String _getFeedbackSuccess(String language) {
    return switch (language) {
      'id' => 'Terima kasih! Laporan kamu telah dikirim.',
      'en' => 'Thank you! Your report was submitted.',
      'zh' => '谢谢！您的反馈已提交。',
      'ja' => 'ありがとうございます。報告を送信しました。',
      'ur' => 'شکریہ! آپ کی رپورٹ بھیج دی گئی۔',
      _ => 'Thank you! Your report was submitted.',
    };
  }

  static String _getFeedbackSuccessEmailFallback(String language) {
    return switch (language) {
      'id' =>
        'Tidak bisa mengirim otomatis. Aplikasi email dibuka sebagai cadangan.',
      'en' =>
        'Could not submit automatically. Your email app was opened as a fallback.',
      'zh' => '无法自动提交。已打开邮件应用作为备用方式。',
      'ja' => '自動送信できませんでした。メールアプリをフォールバックとして開きました。',
      'ur' => 'خودکار طور پر نہیں بھیجا جا سکا۔ متبادل کے طور پر آپ کی ای میل ایپ کھول دی گئی۔',
      _ =>
        'Could not submit automatically. Your email app was opened as a fallback.',
    };
  }

  static String _getFeedbackError(String language) {
    return switch (language) {
      'id' => 'Gagal mengirim. Periksa koneksi internet lalu coba lagi.',
      'en' => 'Could not submit. Check your connection and try again.',
      'zh' => '提交失败。请检查网络连接后重试。',
      'ja' => '送信に失敗しました。接続を確認して再試行してください。',
      'ur' => 'نہیں بھیجا جا سکا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔',
      _ => 'Could not submit. Check your connection and try again.',
    };
  }

  static String _getFeedbackErrorRateLimited(String language) {
    return switch (language) {
      'id' => 'Terlalu banyak pengiriman. Coba lagi nanti.',
      'en' => 'Too many submissions. Please try again later.',
      'zh' => '提交次数过多，请稍后再试。',
      'ja' => '送信回数が多すぎます。しばらくしてから再試行してください。',
      'ur' => 'بہت زیادہ بار بھیجا گیا۔ براہ کرم کچھ دیر بعد دوبارہ کوشش کریں۔',
      _ => 'Too many submissions. Please try again later.',
    };
  }

  static String _getFeedbackTitleRequired(String language) {
    return switch (language) {
      'id' => 'Judul wajib diisi',
      'en' => 'Title is required',
      'zh' => '请填写标题',
      'ja' => 'タイトルは必須です',
      'ur' => 'عنوان ضروری ہے',
      _ => 'Title is required',
    };
  }

  static String _getFeedbackDescriptionRequired(String language) {
    return switch (language) {
      'id' => 'Deskripsi wajib diisi',
      'en' => 'Description is required',
      'zh' => '请填写描述',
      'ja' => '説明は必須です',
      'ur' => 'تفصیل ضروری ہے',
      _ => 'Description is required',
    };
  }

  static String _getFeedbackBodyVerse(String language) {
    return switch (language) {
      'id' => 'Ayat: QS {surah}:{ayah}',
      'en' => 'Verse: QS {surah}:{ayah}',
      'zh' => '经文: {surah}:{ayah}',
      'ja' => '節: {surah}:{ayah}',
      'ur' => 'آیت: QS {surah}:{ayah}',
      _ => 'Verse: QS {surah}:{ayah}',
    };
  }

  static String _getFeedbackBodyReference(String language) {
    return switch (language) {
      'id' => 'Referensi quran.com: {url}',
      'en' => 'quran.com reference: {url}',
      'zh' => 'quran.com 参考: {url}',
      'ja' => 'quran.com 参照: {url}',
      'ur' => 'quran.com حوالہ: {url}',
      _ => 'quran.com reference: {url}',
    };
  }

  static String _getFeedbackBodyArabic(String language) {
    return switch (language) {
      'id' => 'Teks Arab (di aplikasi):',
      'en' => 'Arabic text (in app):',
      'zh' => '阿拉伯文（应用中）:',
      'ja' => 'アラビア語（アプリ内）:',
      'ur' => 'عربی متن (ایپ میں):',
      _ => 'Arabic text (in app):',
    };
  }

  static String _getFeedbackBodyMeta(String language) {
    return switch (language) {
      'id' => 'Aplikasi: {version}\nData: {dataVersion}',
      'en' => 'App: {version}\nData: {dataVersion}',
      'zh' => '应用: {version}\n数据: {dataVersion}',
      'ja' => 'アプリ: {version}\nデータ: {dataVersion}',
      'ur' => 'ایپ: {version}\nڈیٹا: {dataVersion}',
      _ => 'App: {version}\nData: {dataVersion}',
    };
  }

  static String _getFeedbackEmailSubjectBugVerse(String language) {
    return switch (language) {
      'id' => 'Laporan masalah — QS {surah}:{ayah}',
      'en' => 'Problem report — QS {surah}:{ayah}',
      'zh' => '问题报告 — {surah}:{ayah}',
      'ja' => '問題報告 — {surah}:{ayah}',
      'ur' => 'مسئلے کی رپورٹ — QS {surah}:{ayah}',
      _ => 'Problem report — QS {surah}:{ayah}',
    };
  }

  static String _getFeedbackEmailSubjectBug(String language) {
    return switch (language) {
      'id' => 'Laporan masalah — Quran Offline',
      'en' => 'Problem report — Quran Offline',
      'zh' => '问题报告 — Quran Offline',
      'ja' => '問題報告 — Quran Offline',
      'ur' => 'مسئلے کی رپورٹ — Quran Offline',
      _ => 'Problem report — Quran Offline',
    };
  }

  static String _getFeedbackEmailSubjectFeature(String language) {
    return switch (language) {
      'id' => 'Usulan fitur — Quran Offline',
      'en' => 'Feature request — Quran Offline',
      'zh' => '功能建议 — Quran Offline',
      'ja' => '機能提案 — Quran Offline',
      'ur' => 'فیچر کی درخواست — Quran Offline',
      _ => 'Feature request — Quran Offline',
    };
  }

  static String _getFeedbackEmailHeaderFeature(String language) {
    return switch (language) {
      'id' => 'Usulan fitur — Quran Offline',
      'en' => 'Feature request — Quran Offline',
      'zh' => '功能建议 — Quran Offline',
      'ja' => '機能提案 — Quran Offline',
      'ur' => 'فیچر کی درخواست — Quran Offline',
      _ => 'Feature request — Quran Offline',
    };
  }

  static String _getFeedbackEmailHeaderBug(String language) {
    return switch (language) {
      'id' => 'Laporan masalah — Quran Offline',
      'en' => 'Problem report — Quran Offline',
      'zh' => '问题报告 — Quran Offline',
      'ja' => '問題報告 — Quran Offline',
      'ur' => 'مسئلے کی رپورٹ — Quran Offline',
      _ => 'Problem report — Quran Offline',
    };
  }

  static String _getFeedbackEmailFailed(String language) {
    return switch (language) {
      'id' => 'Tidak bisa mengirim atau membuka aplikasi email',
      'en' => 'Could not submit or open email app',
      'zh' => '无法提交或打开邮件应用',
      'ja' => '送信またはメールアプリを開けませんでした',
      'ur' => 'نہ بھیجا جا سکا اور نہ ای میل ایپ کھل سکی',
      _ => 'Could not submit or open email app',
    };
  }

  static String _getNoteTitle(String language) {
    return switch (language) {
      'id' => 'Catatan',
      'en' => 'Note',
      'zh' => '笔记',
      'ja' => 'メモ',
      'ur' => 'نوٹ',
      _ => 'Note',
    };
  }

  static String _getNoteHint(String language) {
    return switch (language) {
      'id' => 'Tulis catatan untuk ayat ini...',
      'en' => 'Write a note for this verse...',
      'zh' => '为这节经文写笔记...',
      'ja' => 'この節のメモを書く...',
      'ur' => 'اس آیت کے لیے نوٹ لکھیں...',
      _ => 'Write a note for this verse...',
    };
  }

  static String _getDeleteNoteTitle(String language) {
    return switch (language) {
      'id' => 'Hapus catatan?',
      'en' => 'Delete note?',
      'zh' => '删除笔记？',
      'ja' => 'メモを削除しますか？',
      'ur' => 'نوٹ حذف کریں؟',
      _ => 'Delete note?',
    };
  }

  static String _getDeleteNoteMessage(String language) {
    return switch (language) {
      'id' => 'Catatan ini akan dihapus secara permanen.',
      'en' => 'This note will be permanently deleted.',
      'zh' => '此笔记将被永久删除。',
      'ja' => 'このメモは完全に削除されます。',
      'ur' => 'یہ نوٹ مستقل طور پر حذف ہو جائے گا۔',
      _ => 'This note will be permanently deleted.',
    };
  }

  static String _getHighlightTitle(String language) {
    return switch (language) {
      'id' => 'Pilih Warna Highlight',
      'en' => 'Select Highlight Color',
      'zh' => '选择高亮颜色',
      'ja' => 'ハイライト色を選択',
      'ur' => 'ہائی لائٹ کا رنگ منتخب کریں',
      _ => 'Select Highlight Color',
    };
  }

  static String _getRemoveHighlight(String language) {
    return switch (language) {
      'id' => 'Hapus Highlight',
      'en' => 'Remove Highlight',
      'zh' => '移除高亮',
      'ja' => 'ハイライトを削除',
      'ur' => 'ہائی لائٹ ہٹائیں',
      _ => 'Remove Highlight',
    };
  }

  static String _getSave(String language) {
    return switch (language) {
      'id' => 'Simpan',
      'en' => 'Save',
      'zh' => '保存',
      'ja' => '保存',
      'ur' => 'محفوظ کریں',
      _ => 'Save',
    };
  }

  static String _getCancel(String language) {
    return switch (language) {
      'id' => 'Batal',
      'en' => 'Cancel',
      'zh' => '取消',
      'ja' => 'キャンセル',
      'ur' => 'منسوخ کریں',
      _ => 'Cancel',
    };
  }

  static String _getDelete(String language) {
    return switch (language) {
      'id' => 'Hapus',
      'en' => 'Delete',
      'zh' => '删除',
      'ja' => '削除',
      'ur' => 'حذف کریں',
      _ => 'Delete',
    };
  }

  // Bookmark Organization Localizations
  static String _getBookmarkFolder(String language) {
    return switch (language) {
      'id' => 'Folder',
      'en' => 'Folder',
      'zh' => '文件夹',
      'ja' => 'フォルダ',
      'ur' => 'فولڈر',
      _ => 'Folder',
    };
  }

  static String _getBookmarkTag(String language) {
    return switch (language) {
      'id' => 'Tag',
      'en' => 'Tag',
      'zh' => '标签',
      'ja' => 'タグ',
      'ur' => 'ٹیگ',
      _ => 'Tag',
    };
  }

  static String _getBookmarkColor(String language) {
    return switch (language) {
      'id' => 'Warna',
      'en' => 'Color',
      'zh' => '颜色',
      'ja' => '色',
      'ur' => 'رنگ',
      _ => 'Color',
    };
  }

  static String _getBookmarkNote(String language) {
    return switch (language) {
      'id' => 'Catatan',
      'en' => 'Note',
      'zh' => '笔记',
      'ja' => 'メモ',
      'ur' => 'نوٹ',
      _ => 'Note',
    };
  }

  static String _getBookmarkOrganize(String language) {
    return switch (language) {
      'id' => 'Atur penanda',
      'en' => 'Organize Bookmark',
      'zh' => '整理书签',
      'ja' => 'ブックマークを整理',
      'ur' => 'بُک مارک ترتیب دیں',
      _ => 'Organize Bookmark',
    };
  }

  static String _getSortBy(String language) {
    return switch (language) {
      'id' => 'Urutkan berdasarkan',
      'en' => 'Sort by',
      'zh' => '排序方式',
      'ja' => '並び替え',
      'ur' => 'ترتیب بلحاظ',
      _ => 'Sort by',
    };
  }

  static String _getFilterBy(String language) {
    return switch (language) {
      'id' => 'Filter berdasarkan',
      'en' => 'Filter by',
      'zh' => '筛选方式',
      'ja' => 'フィルター',
      'ur' => 'فلٹر بلحاظ',
      _ => 'Filter by',
    };
  }

  static String _getSortDate(String language) {
    return switch (language) {
      'id' => 'Tanggal',
      'en' => 'Date',
      'zh' => '日期',
      'ja' => '日付',
      'ur' => 'تاریخ',
      _ => 'Date',
    };
  }

  static String _getSortSurah(String language) {
    return switch (language) {
      'id' => 'Surah',
      'en' => 'Surah',
      'zh' => '章节',
      'ja' => 'スーラ',
      'ur' => 'سورہ',
      _ => 'Surah',
    };
  }

  static String _getSortCategory(String language) {
    return switch (language) {
      'id' => 'Kategori',
      'en' => 'Category',
      'zh' => '类别',
      'ja' => 'カテゴリ',
      'ur' => 'زمرہ',
      _ => 'Category',
    };
  }

  static String _getFilterAll(String language) {
    return switch (language) {
      'id' => 'Semua',
      'en' => 'All',
      'zh' => '全部',
      'ja' => 'すべて',
      'ur' => 'سب',
      _ => 'All',
    };
  }

  static String _getFilterFolder(String language) {
    return switch (language) {
      'id' => 'Folder',
      'en' => 'Folder',
      'zh' => '文件夹',
      'ja' => 'フォルダ',
      'ur' => 'فولڈر',
      _ => 'Folder',
    };
  }

  static String _getFilterTag(String language) {
    return switch (language) {
      'id' => 'Tag',
      'en' => 'Tag',
      'zh' => '标签',
      'ja' => 'タグ',
      'ur' => 'ٹیگ',
      _ => 'Tag',
    };
  }

  // Text Settings Dialog Localizations
  static String _getTextSettingsTitle(String language) {
    return switch (language) {
      'id' => 'Pengaturan Teks',
      'en' => 'Text Settings',
      'zh' => '文本设置',
      'ja' => 'テキスト設定',
      'ur' => 'متن کی ترتیبات',
      _ => 'Text Settings',
    };
  }

  static String _getTextSettingsArabicSize(String language) {
    return switch (language) {
      'id' => 'Ukuran Huruf Arab',
      'en' => 'Arabic Font Size',
      'zh' => '阿拉伯文字体大小',
      'ja' => 'アラビア文字フォントサイズ',
      'ur' => 'عربی فونٹ کا سائز',
      _ => 'Arabic Font Size',
    };
  }

  static String _getTextSettingsTranslationSize(String language) {
    return switch (language) {
      'id' => 'Ukuran Huruf Terjemahan',
      'en' => 'Translation Font Size',
      'zh' => '翻译字体大小',
      'ja' => '翻訳フォントサイズ',
      'ur' => 'ترجمے کے فونٹ کا سائز',
      _ => 'Translation Font Size',
    };
  }

  static String _getTextSettingsSizeLabel(String language) {
    return switch (language) {
      'id' => 'Ukuran',
      'en' => 'Size',
      'zh' => '大小',
      'ja' => 'サイズ',
      'ur' => 'سائز',
      _ => 'Size',
    };
  }

  static String _getApply(String language) {
    return switch (language) {
      'id' => 'Terapkan',
      'en' => 'Apply',
      'zh' => '应用',
      'ja' => '適用',
      'ur' => 'لاگو کریں',
      _ => 'Apply',
    };
  }

  static String _getMushafTwoPageTitle(String language) {
    return switch (language) {
      'id' => 'Tampilan dua halaman',
      'en' => 'Two-page view',
      'zh' => '双页显示',
      'ja' => '2ページ表示',
      'ur' => 'دو صفحات کا منظر',
      _ => 'Two-page view',
    };
  }

  static String _getMushafDisplayTitle(String language) {
    return switch (language) {
      'id' => 'Tampilan Mushaf',
      'en' => 'Mushaf display',
      'zh' => '古兰经显示',
      'ja' => 'ムスハフの表示',
      'ur' => 'مصحف کا ڈسپلے',
      _ => 'Mushaf display',
    };
  }

  static String _getPageTurnTitle(String language) {
    return switch (language) {
      'id' => 'Efek ganti halaman Mushaf',
      'en' => 'Mushaf page turn',
      'zh' => '古兰经页面翻页效果',
      'ja' => 'ムスハフのページめくり効果',
      'ur' => 'مصحف کا صفحہ پلٹنا',
      _ => 'Mushaf page turn',
    };
  }

  static String _getTextSettingsScript(String language) {
    return switch (language) {
      'id' => 'Tulisan Arab',
      'en' => 'Arabic script',
      'zh' => '阿拉伯文书写体',
      'ja' => 'アラビア文字の書体',
      'ur' => 'عربی رسم الخط',
      _ => 'Arabic script',
    };
  }

  static String _getTextSettingsScriptSubtitle(String language) {
    return switch (language) {
      'id' => 'Untuk tampilan Surah dan Juz. Mushaf tetap Utsmani.',
      'en' => 'For the Surah and Juz views. The Mushaf stays Uthmani.',
      'zh' => '用于章节和卷的阅读页面。古兰经页面仍为奥斯曼体。',
      'ja' => 'スーラとジュズの表示に使います。ムスハフはウスマーン体のままです。',
      'ur' => 'سورہ اور پارہ کے لیے۔ مصحف عثمانی رسم الخط میں ہی رہے گا۔',
      _ => 'For the Surah and Juz views. The Mushaf stays Uthmani.',
    };
  }

  static String _getScriptUthmani(String language) {
    return switch (language) {
      'id' => 'Utsmani',
      'en' => 'Uthmani',
      'zh' => '奥斯曼体',
      'ja' => 'ウスマーン体',
      'ur' => 'عثمانی',
      _ => 'Uthmani',
    };
  }

  static String _getScriptIndopak(String language) {
    return switch (language) {
      'id' => 'IndoPak',
      'en' => 'IndoPak',
      'zh' => '印巴体',
      'ja' => 'インド・パキスタン体',
      'ur' => 'انڈو پاک',
      _ => 'IndoPak',
    };
  }

  static String _getPageTurnSubtitle(String language) {
    return switch (language) {
      'id' => 'Pilih cara halaman berganti saat kamu membaca Mushaf.',
      'en' => 'Choose how pages change while you read the Mushaf.',
      'zh' => '选择阅读古兰经时页面切换的方式。',
      'ja' => 'ムスハフを読むときのページの切り替え方を選びます。',
      'ur' => 'منتخب کریں کہ مصحف پڑھتے وقت صفحات کیسے بدلیں۔',
      _ => 'Choose how pages change while you read the Mushaf.',
    };
  }

  static String _getPageTurnCurl(String language) {
    return switch (language) {
      'id' => 'Seperti buku',
      'en' => 'Like a book',
      'zh' => '翻书',
      'ja' => '本のように',
      'ur' => 'کتاب کی طرح',
      _ => 'Like a book',
    };
  }

  static String _getPageTurnSlide(String language) {
    return switch (language) {
      'id' => 'Geser',
      'en' => 'Slide',
      'zh' => '滑动',
      'ja' => 'スライド',
      'ur' => 'سلائیڈ',
      _ => 'Slide',
    };
  }

  static String _getPageTurnNone(String language) {
    return switch (language) {
      'id' => 'Langsung',
      'en' => 'Instant',
      'zh' => '即时',
      'ja' => 'すぐに',
      'ur' => 'فوری',
      _ => 'Instant',
    };
  }

  static String _getPageTurnHintCurl(String language) {
    return switch (language) {
      'id' =>
        'Halaman melengkung dan dibalik seperti mushaf cetak. Paling pas di HP lipat dan tablet.',
      'en' =>
        'Pages curl and turn like a printed mushaf. Best on foldables and tablets.',
      'zh' => '页面像印刷版古兰经一样卷曲翻动。最适合折叠屏手机和平板。',
      'ja' => '印刷されたムスハフのようにページが曲がってめくれます。折りたたみスマホやタブレットに最適です。',
      'ur' => 'صفحات چھپے ہوئے مصحف کی طرح مڑ کر پلٹتے ہیں۔ فولڈ ایبل فونز اور ٹیبلیٹس پر بہترین۔',
      _ =>
        'Pages curl and turn like a printed mushaf. Best on foldables and tablets.',
    };
  }

  static String _getPageTurnHintSlide(String language) {
    return switch (language) {
      'id' => 'Halaman bergeser ke samping.',
      'en' => 'Pages slide sideways.',
      'zh' => '页面横向滑动。',
      'ja' => 'ページが横にスライドします。',
      'ur' => 'صفحات ایک طرف کو سلائیڈ ہوتے ہیں۔',
      _ => 'Pages slide sideways.',
    };
  }

  static String _getPageTurnHintNone(String language) {
    return switch (language) {
      'id' => 'Halaman langsung berganti tanpa animasi.',
      'en' => 'Pages change instantly, without animation.',
      'zh' => '页面立即切换，没有动画。',
      'ja' => 'アニメーションなしで、すぐにページが切り替わります。',
      'ur' => 'صفحات بغیر اینیمیشن کے فوراً بدل جاتے ہیں۔',
      _ => 'Pages change instantly, without animation.',
    };
  }

  static String _getMushafTwoPageSubtitle(String language) {
    return switch (language) {
      'id' =>
        'Saat layar cukup lebar, kamu bisa membaca dua halaman berdampingan '
            'seperti mushaf fisik.',
      'en' => 'Read two pages side by side when the screen is wide enough, '
          'like a printed mushaf.',
      'zh' => '屏幕足够宽时，像纸质 mushaf 一样并排显示两页。',
      'ja' => '画面が十分に広いとき、紙のムスハフのように2ページを並べて表示します。',
      'ur' => 'جب اسکرین کافی چوڑی ہو تو دو صفحات ساتھ ساتھ پڑھیں، '
          'چھپے ہوئے مصحف کی طرح۔',
      _ => 'Read two pages side by side when the screen is wide enough, '
          'like a printed mushaf.',
    };
  }

  static String _getTransliterationStyleTitle(String language) {
    return switch (language) {
      'id' => 'Gaya transliterasi',
      'en' => 'Transliteration style',
      'zh' => '音译样式',
      'ja' => '音訳スタイル',
      'ur' => 'لاطینی تلفظ کا انداز',
      _ => 'Transliteration style',
    };
  }

  static String _getTransliterationStyleOriginal(String language) {
    return switch (language) {
      'id' => 'Tanpa tajwid',
      'en' => 'Without tajweed',
      'zh' => '无泰吉威德',
      'ja' => 'タジウィードなし',
      'ur' => 'تجوید کے بغیر',
      _ => 'Without tajweed',
    };
  }

  static String _getTransliterationStyleReadable(String language) {
    return switch (language) {
      'id' => 'Mudah dibaca (Disarankan)',
      'en' => 'Readable (Recommended)',
      'zh' => '易读（推荐）',
      'ja' => '読みやすい（推奨）',
      'ur' => 'آسانی سے پڑھنے کے قابل (تجویز کردہ)',
      _ => 'Readable (Recommended)',
    };
  }

  static String _getTransliterationStyleRaw(String language) {
    return switch (language) {
      'id' => 'Persis (teks asli)',
      'en' => 'Raw (exact text)',
      'zh' => '原始文本',
      'ja' => 'そのまま',
      'ur' => 'خام (اصل متن)',
      _ => 'Raw (exact text)',
    };
  }

  static String _getTransliterationSourceTitle(String language) {
    return switch (language) {
      'id' => 'Sumber transliterasi',
      'en' => 'Transliteration source',
      'zh' => '音译来源',
      'ja' => '音訳ソース',
      'ur' => 'لاطینی تلفظ کا ماخذ',
      _ => 'Transliteration source',
    };
  }

  static String _getTransliterationSourceTajweed(String language) {
    return switch (language) {
      'id' => 'Tajwid',
      'en' => 'Tajweed',
      'zh' => '塔吉维德',
      'ja' => 'タジウィード',
      'ur' => 'تجوید',
      _ => 'Tajweed',
    };
  }

  static String _getTransliterationSourceTajweedSub(String language) {
    return switch (language) {
      'id' => 'Pelafalan sesuai tajwid · disarankan',
      'en' => 'Pronunciation with tajweed · recommended',
      'zh' => '符合塔吉维德发音 · 推荐',
      'ja' => 'タジウィードに沿った発音 · 推奨',
      'ur' => 'تجوید کے ساتھ تلفظ · تجویز کردہ',
      _ => 'Pronunciation with tajweed · recommended',
    };
  }

  static String _getTransliterationSourceSimple(String language) {
    return switch (language) {
      'id' => 'Mudah dibaca',
      'en' => 'Easy to read',
      'zh' => '易读',
      'ja' => '読みやすい',
      'ur' => 'پڑھنے میں آسان',
      _ => 'Easy to read',
    };
  }

  static String _getTransliterationSourceSimpleSub(String language) {
    return switch (language) {
      'id' => 'Latin halus tanpa penanda tajwid',
      'en' => 'Smooth Latin without tajweed marks',
      'zh' => '无塔吉维德标记的流畅拉丁转写',
      'ja' => 'タジウィード記号なしの読みやすいラテン',
      'ur' => 'تجوید کی علامات کے بغیر رواں لاطینی',
      _ => 'Smooth Latin without tajweed marks',
    };
  }

  /// Legacy label — kept for prefs migration only; not shown in UI.
  static String _getTransliterationSourceOriginal(String language) {
    return switch (language) {
      'id' => 'Tanpa tajwid',
      'en' => 'Without tajweed',
      'zh' => '无泰吉威德',
      'ja' => 'タジウィードなし',
      'ur' => 'تجوید کے بغیر',
      _ => 'Without tajweed',
    };
  }

  static String _getTransliterationChoiceTitle(String language) {
    return switch (language) {
      'id' => 'Transliterasi',
      'en' => 'Transliteration',
      'zh' => '音译',
      'ja' => '音訳',
      'ur' => 'لاطینی تلفظ',
      _ => 'Transliteration',
    };
  }

  static String _getLanguageNameIndonesian(String language) {
    return switch (language) {
      'id' => 'Bahasa Indonesia',
      'en' => 'Indonesian',
      'zh' => '印度尼西亚语',
      'ja' => 'インドネシア語',
      'ur' => 'انڈونیشیائی',
      _ => 'Indonesian',
    };
  }

  static String _getLanguageNameEnglish(String language) {
    return switch (language) {
      'id' => 'Bahasa Inggris',
      'en' => 'English',
      'zh' => '英语',
      'ja' => '英語',
      'ur' => 'انگریزی',
      _ => 'English',
    };
  }

  static String _getLanguageNameChinese(String language) {
    return switch (language) {
      'id' => 'Bahasa Mandarin',
      'en' => 'Chinese',
      'zh' => '中文',
      'ja' => '中国語',
      'ur' => 'چینی',
      _ => 'Chinese',
    };
  }

  static String _getLanguageNameUrdu(String language) {
    return switch (language) {
      'id' => 'Bahasa Urdu',
      'en' => 'Urdu',
      'zh' => '乌尔都语',
      'ja' => 'ウルドゥー語',
      'ur' => 'اردو',
      _ => 'Urdu',
    };
  }

  static String _getLanguageNameJapanese(String language) {
    return switch (language) {
      'id' => 'Bahasa Jepang',
      'en' => 'Japanese',
      'zh' => '日语',
      'ja' => '日本語',
      'ur' => 'جاپانی',
      _ => 'Japanese',
    };
  }

  static String _getNotesSubtitle(String language) {
    return switch (language) {
      'id' => 'Catatan pribadi kamu',
      'en' => 'Your personal notes',
      'zh' => '您的个人笔记',
      'ja' => 'あなたの個人的なメモ',
      'ur' => 'آپ کے ذاتی نوٹس',
      _ => 'Your personal notes',
    };
  }

  static String _getNotesSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari catatan...',
      'en' => 'Search notes...',
      'zh' => '搜索笔记...',
      'ja' => 'メモを検索...',
      'ur' => 'نوٹس تلاش کریں...',
      _ => 'Search notes...',
    };
  }

  static String _getNotesEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada catatan',
      'en' => 'No notes yet',
      'zh' => '还没有笔记',
      'ja' => 'メモがまだありません',
      'ur' => 'ابھی کوئی نوٹ نہیں',
      _ => 'No notes yet',
    };
  }

  static String _getNotesNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      'ur' => 'کوئی نتیجہ نہیں ملا',
      _ => 'No results found',
    };
  }

  static String _getNotes(String language) {
    return switch (language) {
      'id' => 'Catatan',
      'en' => 'Notes',
      'zh' => '笔记',
      'ja' => 'メモ',
      'ur' => 'نوٹس',
      _ => 'Notes',
    };
  }

  static String _getHighlights(String language) {
    return switch (language) {
      'id' => 'Sorotan',
      'en' => 'Highlights',
      'zh' => '高亮',
      'ja' => 'ハイライト',
      'ur' => 'ہائی لائٹس',
      _ => 'Highlights',
    };
  }

  static String _getHighlightsSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari sorotan...',
      'en' => 'Search highlights...',
      'zh' => '搜索高亮...',
      'ja' => 'ハイライトを検索...',
      'ur' => 'ہائی لائٹس تلاش کریں...',
      _ => 'Search highlights...',
    };
  }

  static String _getHighlightsEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada sorotan',
      'en' => 'No highlights yet',
      'zh' => '还没有高亮',
      'ja' => 'ハイライトがまだありません',
      'ur' => 'ابھی کوئی ہائی لائٹ نہیں',
      _ => 'No highlights yet',
    };
  }

  static String _getHighlightsNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      'ur' => 'کوئی نتیجہ نہیں ملا',
      _ => 'No results found',
    };
  }

  static String _getLibrarySubtitle(String language) {
    return switch (language) {
      'id' => 'Koleksi pribadi kamu',
      'en' => 'Your personal collection',
      'zh' => '您的个人收藏',
      'ja' => 'あなたの個人的なコレクション',
      'ur' => 'آپ کا ذاتی مجموعہ',
      _ => 'Your personal collection',
    };
  }

  static String _getDuaSubtitle(String language) {
    return switch (language) {
      'id' => 'Doa, sains, Asmaul Husna, tema hidup',
      'en' => 'Prayers, science, names of Allah, life themes',
      'zh' => '祈祷、科学、真主美名、生活主题',
      'ja' => '祈り、科学、アッラーの美名、生活のテーマ',
      'ur' => 'دعائیں، سائنس، اللہ کے نام، زندگی کے موضوعات',
      _ => 'Prayers, science, names of Allah, life themes',
    };
  }

  static String _getLibrary(String language) {
    return switch (language) {
      'id' => 'Perpustakaan',
      'en' => 'My Library',
      'zh' => '我的图书馆',
      'ja' => 'マイライブラリ',
      'ur' => 'میرا مجموعہ',
      _ => 'My Library',
    };
  }

  static String _getLibraryNav(String language) {
    return switch (language) {
      'id' => 'Koleksi',
      'en' => 'Library',
      'zh' => '收藏',
      'ja' => 'ライブラリ',
      'ur' => 'مجموعہ',
      _ => 'Library',
    };
  }

  static String _getSettingsNav(String language) {
    return switch (language) {
      'id' => 'Atur',
      'en' => 'Settings',
      'zh' => '设置',
      'ja' => '設定',
      'ur' => 'ترتیبات',
      _ => 'Settings',
    };
  }

  static String _getDua(String language) {
    return switch (language) {
      'id' => 'Jelajahi',
      'en' => 'Explore',
      'zh' => '探索',
      'ja' => '探求',
      'ur' => 'دریافت',
      _ => 'Explore',
    };
  }

  static String _getLibrarySearchHint(String language) {
    return switch (language) {
      'id' => 'Cari di semua koleksi...',
      'en' => 'Search all collections...',
      'zh' => '搜索所有收藏...',
      'ja' => 'すべてのコレクションを検索...',
      'ur' => 'تمام مجموعوں میں تلاش کریں...',
      _ => 'Search all collections...',
    };
  }

  static String _getLibraryNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil ditemukan',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      'ur' => 'کوئی نتیجہ نہیں ملا',
      _ => 'No results found',
    };
  }

  // Highlight Guide Localizations
  static String _getHighlightGuideTitle(String language) {
    return switch (language) {
      'id' => 'Panduan Warna Highlight',
      'en' => 'Highlight Color Guide',
      'zh' => '高亮颜色指南',
      'ja' => 'ハイライトカラーガイド',
      'ur' => 'ہائی لائٹ کے رنگوں کی رہنمائی',
      _ => 'Highlight Color Guide',
    };
  }

  static String _getHighlightGuideIntro(String language) {
    return switch (language) {
      'id' =>
        'Warna berikut dapat digunakan untuk mengkategorikan ayat yang kamu highlight:',
      'en' =>
        'The following colors can be used to categorize verses you highlight:',
      'zh' => '以下颜色可用于对您高亮的经文进行分类：',
      'ja' => '次の色を使用して、ハイライトした節を分類できます：',
      'ur' => 'آپ جن آیات کو ہائی لائٹ کرتے ہیں انہیں درجہ بند کرنے کے لیے یہ رنگ استعمال کیے جا سکتے ہیں:',
      _ =>
        'The following colors can be used to categorize verses you highlight:',
    };
  }

  static String _getHighlightGuideClosing(String language) {
    return switch (language) {
      'id' =>
        'Gunakan warna yang berbeda untuk mengorganisir dan mengkategorikan ayat-ayat penting kamu.',
      'en' =>
        'Use different colors to organize and categorize your important verses.',
      'zh' => '使用不同的颜色来组织和分类您的重要经文。',
      'ja' => '異なる色を使用して、重要な節を整理して分類します。',
      'ur' => 'اپنی اہم آیات کو ترتیب دینے اور درجہ بند کرنے کے لیے مختلف رنگ استعمال کریں۔',
      _ =>
        'Use different colors to organize and categorize your important verses.',
    };
  }

  static String _getHighlightGuideGotIt(String language) {
    return switch (language) {
      'id' => 'Mengerti',
      'en' => 'Got it',
      'zh' => '知道了',
      'ja' => '了解しました',
      'ur' => 'سمجھ گیا',
      _ => 'Got it',
    };
  }

  // Highlight Color Names and Descriptions
  static String _getHighlightColorYellow(String language) {
    return switch (language) {
      'id' => 'Kuning',
      'en' => 'Yellow',
      'zh' => '黄色',
      'ja' => '黄色',
      'ur' => 'پیلا',
      _ => 'Yellow',
    };
  }

  static String _getHighlightColorYellowDesc(String language) {
    return switch (language) {
      'id' => 'Favorit atau ayat penting',
      'en' => 'Favorite or important verses',
      'zh' => '收藏或重要经文',
      'ja' => 'お気に入りまたは重要な節',
      'ur' => 'پسندیدہ یا اہم آیات',
      _ => 'Favorite or important verses',
    };
  }

  static String _getHighlightColorOrange(String language) {
    return switch (language) {
      'id' => 'Jingga',
      'en' => 'Orange',
      'zh' => '橙色',
      'ja' => 'オレンジ',
      'ur' => 'نارنجی',
      _ => 'Orange',
    };
  }

  static String _getHighlightColorOrangeDesc(String language) {
    return switch (language) {
      'id' => 'Ayat yang menginspirasi atau memotivasi',
      'en' => 'Inspiring or motivating verses',
      'zh' => '鼓舞或激励的经文',
      'ja' => 'インスピレーションを与えるまたは動機付けする節',
      'ur' => 'متاثر کن یا حوصلہ افزا آیات',
      _ => 'Inspiring or motivating verses',
    };
  }

  static String _getHighlightColorPink(String language) {
    return switch (language) {
      'id' => 'Merah Muda',
      'en' => 'Pink',
      'zh' => '粉色',
      'ja' => 'ピンク',
      'ur' => 'گلابی',
      _ => 'Pink',
    };
  }

  static String _getHighlightColorPinkDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang cinta dan kasih sayang',
      'en' => 'Verses about love and compassion',
      'zh' => '关于爱与慈悲的经文',
      'ja' => '愛と慈悲についての節',
      'ur' => 'محبت اور رحمت کے بارے میں آیات',
      _ => 'Verses about love and compassion',
    };
  }

  static String _getHighlightColorRed(String language) {
    return switch (language) {
      'id' => 'Merah',
      'en' => 'Red',
      'zh' => '红色',
      'ja' => '赤',
      'ur' => 'سرخ',
      _ => 'Red',
    };
  }

  static String _getHighlightColorRedDesc(String language) {
    return switch (language) {
      'id' => 'Ayat penting atau peringatan',
      'en' => 'Important verses or warnings',
      'zh' => '重要经文或警告',
      'ja' => '重要な節または警告',
      'ur' => 'اہم آیات یا تنبیہات',
      _ => 'Important verses or warnings',
    };
  }

  static String _getHighlightColorPurple(String language) {
    return switch (language) {
      'id' => 'Ungu',
      'en' => 'Purple',
      'zh' => '紫色',
      'ja' => '紫',
      'ur' => 'جامنی',
      _ => 'Purple',
    };
  }

  static String _getHighlightColorPurpleDesc(String language) {
    return switch (language) {
      'id' => 'Ayat untuk dihafal atau dipelajari',
      'en' => 'Verses to memorize or study',
      'zh' => '需要记忆或学习的经文',
      'ja' => '暗記または学習する節',
      'ur' => 'حفظ یا مطالعے کی آیات',
      _ => 'Verses to memorize or study',
    };
  }

  static String _getHighlightColorBlue(String language) {
    return switch (language) {
      'id' => 'Biru',
      'en' => 'Blue',
      'zh' => '蓝色',
      'ja' => '青',
      'ur' => 'نیلا',
      _ => 'Blue',
    };
  }

  static String _getHighlightColorBlueDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang pengetahuan atau hikmah',
      'en' => 'Verses about knowledge or wisdom',
      'zh' => '关于知识或智慧的经文',
      'ja' => '知識や知恵についての節',
      'ur' => 'علم یا حکمت سے متعلق آیات',
      _ => 'Verses about knowledge or wisdom',
    };
  }

  static String _getHighlightColorCyan(String language) {
    return switch (language) {
      'id' => 'Cyan',
      'en' => 'Cyan',
      'zh' => '青色',
      'ja' => 'シアン',
      'ur' => 'فیروزی',
      _ => 'Cyan',
    };
  }

  static String _getHighlightColorCyanDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang ketenangan atau kedamaian',
      'en' => 'Verses about tranquility or peace',
      'zh' => '关于宁静或和平的经文',
      'ja' => '静けさや平和についての節',
      'ur' => 'سکون یا امن سے متعلق آیات',
      _ => 'Verses about tranquility or peace',
    };
  }

  static String _getHighlightColorGreen(String language) {
    return switch (language) {
      'id' => 'Hijau',
      'en' => 'Green',
      'zh' => '绿色',
      'ja' => '緑',
      'ur' => 'سبز',
      _ => 'Green',
    };
  }

  static String _getHighlightColorGreenDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang harapan atau keberhasilan',
      'en' => 'Verses about hope or success',
      'zh' => '关于希望或成功的经文',
      'ja' => '希望や成功についての節',
      'ur' => 'امید یا کامیابی سے متعلق آیات',
      _ => 'Verses about hope or success',
    };
  }

  static String _getHighlightColorTeal(String language) {
    return switch (language) {
      'id' => 'Teal',
      'en' => 'Teal',
      'zh' => '青绿色',
      'ja' => 'ティール',
      'ur' => 'نیلگوں سبز',
      _ => 'Teal',
    };
  }

  static String _getHighlightColorTealDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang alam atau ciptaan',
      'en' => 'Verses about nature or creation',
      'zh' => '关于自然或创造的经文',
      'ja' => '自然や創造についての節',
      'ur' => 'فطرت یا تخلیق سے متعلق آیات',
      _ => 'Verses about nature or creation',
    };
  }

  static String _getHighlightColorOther(String language) {
    return switch (language) {
      'id' => 'Lainnya',
      'en' => 'Other',
      'zh' => '其他',
      'ja' => 'その他',
      'ur' => 'دیگر',
      _ => 'Other',
    };
  }

  static String _getHighlightColorOtherDesc(String language) {
    return switch (language) {
      'id' => 'Kategori khusus kamu',
      'en' => 'Your custom category',
      'zh' => '您的自定义类别',
      'ja' => 'カスタムカテゴリ',
      'ur' => 'آپ کی اپنی زمرہ بندی',
      _ => 'Your custom category',
    };
  }

  static String _getSelected(String language) {
    return switch (language) {
      'id' => 'terpilih',
      'en' => 'selected',
      'zh' => '已选择',
      'ja' => '選択済み',
      'ur' => 'منتخب',
      _ => 'selected',
    };
  }

  /// Get localized text for share header "Allah Subhanahu Wa Ta'ala berfirman:"
  static String getShareHeader(String language) {
    return switch (language) {
      'id' => 'Allah Subhanahu Wa Ta\'ala berfirman:',
      'en' => 'Allah Subhanahu Wa Ta\'ala says:',
      'zh' => '真主说：',
      'ja' => 'アッラーは仰せられました：',
      'ur' => 'اللہ سبحانہ و تعالیٰ فرماتا ہے:',
      _ => 'Allah Subhanahu Wa Ta\'ala says:',
    };
  }

  /// Get localized text for "Ayah" in reference format
  static String getAyahLabel(String language) {
    return switch (language) {
      'id' => 'Ayat',
      'en' => 'Ayah',
      'zh' => '节',
      'ja' => '節',
      'ur' => 'آیت',
      _ => 'Ayah',
    };
  }

  static String getReaderTitle(String language) {
    return switch (language) {
      'id' => 'Pembaca',
      'en' => 'Reader',
      'zh' => '阅读',
      'ja' => 'リーダー',
      'ur' => 'ریڈر',
      _ => 'Reader',
    };
  }

  static String getReaderSelectHint(String language) {
    return switch (language) {
      'id' => 'Pilih surat, juz, atau halaman untuk membaca',
      'en' => 'Select a surah, juz, or page to read',
      'zh' => '选择章节、卷或页开始阅读',
      'ja' => 'スーラ、ジュズ、またはページを選んで読み始めてください',
      'ur' => 'پڑھنے کے لیے سورہ، پارہ یا صفحہ منتخب کریں',
      _ => 'Select a surah, juz, or page to read',
    };
  }

  static String getGoToAyahTooltip(String language) {
    return switch (language) {
      'id' => 'Ke ayat',
      'en' => 'Go to ayah',
      'zh' => '跳转到节',
      'ja' => '節へ移動',
      'ur' => 'آیت پر جائیں',
      _ => 'Go to ayah',
    };
  }

  static String getGoToAyahSheetTitle(String language) {
    return switch (language) {
      'id' => 'Ke ayat berapa?',
      'en' => 'Go to which ayah?',
      'zh' => '跳转到第几节？',
      'ja' => 'どの節へ移動しますか？',
      'ur' => 'کس آیت پر جانا ہے؟',
      _ => 'Go to which ayah?',
    };
  }

  static String formatGoToAyahSheetHint(
    String language,
    int currentAyah,
    int verseCount,
  ) {
    return switch (language) {
      'id' => 'Saat ini ayat $currentAyah. Pilih nomor 1–$verseCount.',
      'en' =>
        'Currently on ayah $currentAyah. Choose a number from 1–$verseCount.',
      'zh' => '当前在第 $currentAyah 节。请选择 1–$verseCount。',
      'ja' => '現在 $currentAyah 節です。1–$verseCount から選んでください。',
      'ur' => 'ابھی آیت $currentAyah پر ہیں۔ 1–$verseCount میں سے کوئی نمبر چنیں۔',
      _ =>
        'Currently on ayah $currentAyah. Choose a number from 1–$verseCount.',
    };
  }

  static String getGoToAyahShortcutStart(String language) {
    return switch (language) {
      'id' => 'Awal',
      'en' => 'Start',
      'zh' => '开头',
      'ja' => '冒頭',
      'ur' => 'شروع',
      _ => 'Start',
    };
  }

  static String getGoToAyahShortcutMiddle(String language) {
    return switch (language) {
      'id' => 'Tengah',
      'en' => 'Middle',
      'zh' => '中间',
      'ja' => '中間',
      'ur' => 'درمیان',
      _ => 'Middle',
    };
  }

  static String getGoToAyahShortcutEnd(String language) {
    return switch (language) {
      'id' => 'Akhir',
      'en' => 'End',
      'zh' => '末尾',
      'ja' => '末尾',
      'ur' => 'آخر',
      _ => 'End',
    };
  }

  static String getGoToAyahShortcutKursi(String language) {
    return switch (language) {
      'id' => 'Ayat Kursi',
      'en' => 'Ayat al-Kursi',
      'zh' => '宝座节',
      'ja' => 'アーヤトゥル・クルスィー',
      'ur' => 'آیت الکرسی',
      _ => 'Ayat al-Kursi',
    };
  }

  static String formatGoToAyahJump(String language, int ayahNo) {
    return switch (language) {
      'id' => 'Loncat ke ayat $ayahNo',
      'en' => 'Jump to ayah $ayahNo',
      'zh' => '跳转到第 $ayahNo 节',
      'ja' => '第 $ayahNo 節へ移動',
      'ur' => 'آیت $ayahNo پر جائیں',
      _ => 'Jump to ayah $ayahNo',
    };
  }

  /// Labels in the verse reader's long-press sheet. Each action has a
  /// "set" and an "already set" form (for example add note / edit note).
  static String getAyahActionLabel(String key, String language) {
    return switch (key) {
      'highlight' => switch (language) {
          'id' => 'Sorot',
          'en' => 'Highlight',
          'zh' => '高亮',
          'ja' => 'ハイライト',
          'ur' => 'ہائی لائٹ',
          _ => 'Highlight',
        },
      'change_highlight' => switch (language) {
          'id' => 'Ubah sorotan',
          'en' => 'Change highlight',
          'zh' => '更改高亮',
          'ja' => 'ハイライトを変更',
          'ur' => 'ہائی لائٹ تبدیل کریں',
          _ => 'Change highlight',
        },
      'add_note' => switch (language) {
          'id' => 'Tambah catatan',
          'en' => 'Add note',
          'zh' => '添加笔记',
          'ja' => 'メモを追加',
          'ur' => 'نوٹ شامل کریں',
          _ => 'Add note',
        },
      'edit_note' => switch (language) {
          'id' => 'Edit catatan',
          'en' => 'Edit note',
          'zh' => '编辑笔记',
          'ja' => 'メモを編集',
          'ur' => 'نوٹ میں ترمیم کریں',
          _ => 'Edit note',
        },
      'bookmark' => switch (language) {
          'id' => 'Simpan penanda',
          'en' => 'Bookmark',
          'zh' => '添加书签',
          'ja' => 'ブックマークに追加',
          'ur' => 'بُک مارک',
          _ => 'Bookmark',
        },
      'remove_bookmark' => switch (language) {
          'id' => 'Hapus penanda',
          'en' => 'Remove bookmark',
          'zh' => '移除书签',
          'ja' => 'ブックマークを解除',
          'ur' => 'بُک مارک ہٹائیں',
          _ => 'Remove bookmark',
        },
      _ => key,
    };
  }

  static String getShareAction(String language) {
    return switch (language) {
      'id' => 'Bagikan',
      'en' => 'Share',
      'zh' => '分享',
      'ja' => '共有',
      'ur' => 'شیئر کریں',
      _ => 'Share',
    };
  }

  static String getSharePlayStoreCta(String language) {
    return switch (language) {
      'id' => 'Unduh gratis di Google Play',
      'en' => 'Get it free on Google Play',
      'zh' => '在 Google Play 免费下载',
      'ja' => 'Google Playで無料ダウンロード',
      'ur' => 'Google Play پر مفت حاصل کریں',
      _ => 'Get it free on Google Play',
    };
  }

  static String getSplashTagline(String language) {
    return switch (language) {
      'id' =>
        'Baca Al-Qur\'an offline per Surah, Juz, atau Halaman dengan terjemahan',
      'en' => 'Read the Quran offline by Surah, Juz, or Page with translation',
      'zh' => '离线按章节、卷或页阅读古兰经，附带翻译',
      'ja' => 'スーラ・ジュズ・ページ単位でオフライン読書（翻訳付き）',
      'ur' => 'قرآن آف لائن پڑھیں، سورہ، پارہ یا صفحے کے لحاظ سے، ترجمے کے ساتھ',
      _ => 'Read the Quran offline by Surah, Juz, or Page with translation',
    };
  }

  static String getSplashPleaseWait(String language) {
    return switch (language) {
      'id' => 'Mohon tunggu, menyiapkan aplikasi…',
      'en' => 'Please wait, getting things ready…',
      'zh' => '请稍候，正在准备…',
      'ja' => '準備中です。少々お待ちください…',
      'ur' => 'براہ کرم انتظار کریں، تیاری ہو رہی ہے…',
      _ => 'Please wait, getting things ready…',
    };
  }

  static String formatPageLoadError(
    String language,
    int pageNo,
    Object error,
  ) {
    final page = getPageText(pageNo, language);
    return switch (language) {
      'id' => 'Gagal memuat $page: $error',
      'en' => 'Error loading $page: $error',
      'zh' => '加载$page失败：$error',
      'ja' => '$pageの読み込みエラー：$error',
      'ur' => '$page لوڈ کرنے میں خرابی: $error',
      _ => 'Error loading $page: $error',
    };
  }

  /// Shown on first launch; uses device locale until the user picks a language.
  static String getOnboardingSettingsHint(String language) {
    return switch (language) {
      'id' => 'Menu, terjemahan, dan konten mengikuti bahasa ini.\n'
          'Kamu dapat mengubahnya nanti di Pengaturan.',
      'en' => 'Menus, translation, and content follow this language.\n'
          'You can change this later in Settings.',
      'zh' => '菜单、译文和内容将使用所选语言。\n'
          '之后可在设置中更改。',
      'ja' => 'メニュー、翻訳、コンテンツはこの言語に従います。\n'
          '後から設定で変更できます。',
      'ur' => 'مینو، ترجمہ اور مواد اسی زبان میں ہوں گے۔\n'
          'آپ اسے بعد میں ترتیبات میں تبدیل کر سکتے ہیں۔',
      _ => 'Menus, translation, and content follow this language.\n'
          'You can change this later in Settings.',
    };
  }

  static String getOnboardingWelcome(String language) {
    return switch (language) {
      'id' => 'Selamat datang',
      'en' => 'Welcome',
      'zh' => '欢迎',
      'ja' => 'ようこそ',
      'ur' => 'خوش آمدید',
      _ => 'Welcome',
    };
  }

  static String getOnboardingLanguageHeadline(String language) {
    return switch (language) {
      'id' => 'Pilih bahasa kamu',
      'en' => 'Choose your language',
      'zh' => '选择您的语言',
      'ja' => '言語を選択',
      'ur' => 'اپنی زبان منتخب کریں',
      _ => 'Choose your language',
    };
  }

  /// Short multilingual line for onboarding (all supported UI languages).
  static String getOnboardingMultilingualLine() {
    return 'Bahasa Indonesia · English · 中文 · 日本語';
  }

  /// Short tooltips for common icon buttons (back, playback, library, clear).
  static String getActionTooltip(String key, String language) {
    return switch (key) {
      'back' => switch (language) {
          'id' => 'Kembali',
          'en' => 'Back',
          'zh' => '返回',
          'ja' => '戻る',
          'ur' => 'واپس',
          _ => 'Back',
        },
      'clear' => switch (language) {
          'id' => 'Hapus',
          'en' => 'Clear',
          'zh' => '清除',
          'ja' => 'クリア',
          'ur' => 'صاف کریں',
          _ => 'Clear',
        },
      'close' => switch (language) {
          'id' => 'Tutup',
          'en' => 'Close',
          'zh' => '关闭',
          'ja' => '閉じる',
          'ur' => 'بند کریں',
          _ => 'Close',
        },
      'previous_ayah' => switch (language) {
          'id' => 'Ayat sebelumnya',
          'en' => 'Previous ayah',
          'zh' => '上一节',
          'ja' => '前の節',
          'ur' => 'پچھلی آیت',
          _ => 'Previous ayah',
        },
      'next_ayah' => switch (language) {
          'id' => 'Ayat berikutnya',
          'en' => 'Next ayah',
          'zh' => '下一节',
          'ja' => '次の節',
          'ur' => 'اگلی آیت',
          _ => 'Next ayah',
        },
      'stop_recitation' => switch (language) {
          'id' => 'Hentikan tilawah',
          'en' => 'Stop recitation',
          'zh' => '停止诵读',
          'ja' => '朗読を停止',
          'ur' => 'تلاوت روکیں',
          _ => 'Stop recitation',
        },
      'play' => switch (language) {
          'id' => 'Putar',
          'en' => 'Play',
          'zh' => '播放',
          'ja' => '再生',
          'ur' => 'چلائیں',
          _ => 'Play',
        },
      'pause' => switch (language) {
          'id' => 'Jeda',
          'en' => 'Pause',
          'zh' => '暂停',
          'ja' => '一時停止',
          'ur' => 'توقف',
          _ => 'Pause',
        },
      'stop' => switch (language) {
          'id' => 'Berhenti',
          'en' => 'Stop',
          'zh' => '停止',
          'ja' => '停止',
          'ur' => 'روکیں',
          _ => 'Stop',
        },
      'play_surah' => switch (language) {
          'id' => 'Putar surat',
          'en' => 'Play surah',
          'zh' => '播放章节',
          'ja' => 'スーラを再生',
          'ur' => 'سورہ چلائیں',
          _ => 'Play surah',
        },
      'play_bismillah' => switch (language) {
          'id' => 'Putar Bismillah',
          'en' => 'Play Bismillah',
          'zh' => '播放 Bismillah',
          'ja' => 'Bismillahを再生',
          'ur' => 'Bismillah چلائیں',
          _ => 'Play Bismillah',
        },
      'select_all' => switch (language) {
          'id' => 'Pilih semua',
          'en' => 'Select all',
          'zh' => '全选',
          'ja' => 'すべて選択',
          'ur' => 'سب منتخب کریں',
          _ => 'Select all',
        },
      'delete_selected' => switch (language) {
          'id' => 'Hapus yang dipilih',
          'en' => 'Delete selected',
          'zh' => '删除所选',
          'ja' => '選択項目を削除',
          'ur' => 'منتخب حذف کریں',
          _ => 'Delete selected',
        },
      'close_search' => switch (language) {
          'id' => 'Tutup pencarian',
          'en' => 'Close search',
          'zh' => '关闭搜索',
          'ja' => '検索を閉じる',
          'ur' => 'تلاش بند کریں',
          _ => 'Close search',
        },
      'view_notes' => switch (language) {
          'id' => 'Lihat catatan',
          'en' => 'View notes',
          'zh' => '查看笔记',
          'ja' => 'メモを表示',
          'ur' => 'نوٹس دیکھیں',
          _ => 'View notes',
        },
      'sort_and_filter' => switch (language) {
          'id' => 'Urutkan & filter',
          'en' => 'Sort & Filter',
          'zh' => '排序和筛选',
          'ja' => '並べ替えとフィルター',
          'ur' => 'ترتیب اور فلٹر',
          _ => 'Sort & Filter',
        },
      'delete_bookmark' => switch (language) {
          'id' => 'Hapus penanda',
          'en' => 'Delete bookmark',
          'zh' => '删除书签',
          'ja' => 'ブックマークを削除',
          'ur' => 'بُک مارک حذف کریں',
          _ => 'Delete bookmark',
        },
      'cancel_selection' => switch (language) {
          'id' => 'Batalkan pilihan',
          'en' => 'Cancel selection',
          'zh' => '取消选择',
          'ja' => '選択を解除',
          'ur' => 'انتخاب منسوخ کریں',
          _ => 'Cancel selection',
        },
      'select_bookmarks' => switch (language) {
          'id' => 'Pilih penanda',
          'en' => 'Select bookmarks',
          'zh' => '选择书签',
          'ja' => 'ブックマークを選択',
          'ur' => 'بُک مارکس منتخب کریں',
          _ => 'Select bookmarks',
        },
      'clear_filter' => switch (language) {
          'id' => 'Hapus filter',
          'en' => 'Clear filter',
          'zh' => '清除筛选',
          'ja' => 'フィルターをクリア',
          'ur' => 'فلٹر صاف کریں',
          _ => 'Clear filter',
        },
      'edit_note' => switch (language) {
          'id' => 'Edit catatan',
          'en' => 'Edit note',
          'zh' => '编辑笔记',
          'ja' => 'メモを編集',
          'ur' => 'نوٹ میں ترمیم کریں',
          _ => 'Edit note',
        },
      'highlight_color_guide' => switch (language) {
          'id' => 'Panduan warna sorotan',
          'en' => 'Highlight color guide',
          'zh' => '高亮颜色指南',
          'ja' => 'ハイライト色のガイド',
          'ur' => 'ہائی لائٹ رنگوں کی رہنمائی',
          _ => 'Highlight color guide',
        },
      'change_color' => switch (language) {
          'id' => 'Ubah warna',
          'en' => 'Change color',
          'zh' => '更改颜色',
          'ja' => '色を変更',
          'ur' => 'رنگ تبدیل کریں',
          _ => 'Change color',
        },
      'search_all' => switch (language) {
          'id' => 'Cari semua',
          'en' => 'Search all',
          'zh' => '搜索全部',
          'ja' => 'すべて検索',
          'ur' => 'سب میں تلاش کریں',
          _ => 'Search all',
        },
      _ => key,
    };
  }

  static String getBismillahLabel(String language) {
    return switch (language) {
      'id' => 'Bismillah',
      'en' => 'Bismillah',
      'zh' => 'Bismillah',
      'ja' => 'Bismillah',
      'ur' => 'Bismillah',
      _ => 'Bismillah',
    };
  }

  static String formatMiniPlayerTitle({
    required String language,
    required String? surahLabel,
    required int? ayahNo,
    required bool isBismillah,
  }) {
    final surah = surahLabel ?? getMenuText('surah', language);
    if (isBismillah) {
      return '$surah · ${getBismillahLabel(language)}';
    }
    return '$surah · ${getAyahLabel(language)} ${ayahNo ?? 1}';
  }

  static String formatMiniPlayerSemanticsLabel(String language, String title) {
    return switch (language) {
      'id' => 'Pemutar tilawah mini, $title. Ketuk dua kali untuk membuka.',
      'en' => 'Recitation mini player, $title. Double tap to open.',
      'zh' => '诵读迷你播放器，$title。双击打开。',
      'ja' => '朗読ミニプレーヤー、$title。ダブルタップで開く。',
      'ur' => 'تلاوت منی پلیئر، $title۔ کھولنے کے لیے دو بار تھپتھپائیں۔',
      _ => 'Recitation mini player, $title. Double tap to open.',
    };
  }

  static String formatRecitationPositionLabel({
    required String language,
    required int? ayahNo,
    required int verseCount,
    required bool isBismillah,
  }) {
    if (isBismillah) {
      return '${getBismillahLabel(language)} / $verseCount';
    }
    return '${getAyahLabel(language)} ${ayahNo ?? 1} / $verseCount';
  }

  /// Maps device / app language codes to supported UI languages.
  static String normalizeLanguageCode(String? code) {
    if (code == null) return 'en';
    if (code == 'id') return 'id';
    if (code == 'ja') return 'ja';
    if (code == 'ur') return 'ur';
    if (code.startsWith('zh')) return 'zh';
    return 'en';
  }

  /// Get localized label for verse translation heading (sheet / ayah card)
  static String getMeaningLabel(String language) {
    return switch (language) {
      'id' => 'Terjemahan',
      'en' => 'Translation',
      'zh' => '翻译',
      'ja' => '翻訳',
      'ur' => 'ترجمہ',
      _ => 'Translation',
    };
  }

  // ===========================================================================
  // Recitation / Audio downloads
  // ===========================================================================

  /// Get localized text for simple (non-parameterized) recitation strings.
  static String getRecitationText(String key, String language) {
    return switch (key) {
      'recitation_section' => _recRecitationSection(language),
      'reciter' => _recReciter(language),
      'save_recitation_audio' => _recSaveRecitationAudio(language),
      'recitation_downloads' => _recRecitationDownloads(language),
      'saved_on_device' => _recSavedOnDevice(language),
      'not_saved' => _recNotSaved(language),
      'failed_retry' => _recFailedRetry(language),
      'save_retry' => _recSaveRetry(language),
      'cancel' => _getCancel(language),
      'delete' => _getDelete(language),
      'save' => _getSave(language),
      'save_action' => _getSave(language),
      'save_surah_action' => _recSaveSurahAction(language),
      'save_all_114' => _recSaveAll114(language),
      'cancel_save_all' => _recCancelSaveAll(language),
      'previous_ayah' => getActionTooltip('previous_ayah', language),
      'next_ayah' => getActionTooltip('next_ayah', language),
      'stop_recitation' => getActionTooltip('stop_recitation', language),
      'play' => getActionTooltip('play', language),
      'stop' => getActionTooltip('stop', language),
      'play_surah' => getActionTooltip('play_surah', language),
      'play_bismillah' => getActionTooltip('play_bismillah', language),
      'recommended_smooth' => _recRecommendedSmooth(language),
      'storage_on_phone' => _recStorageOnPhone(language),
      'storage_phone_desc' => _recStoragePhoneDesc(language),
      'no_files_saved' => _recNoFilesSaved(language),
      'delete_all_recitation_q' => _recDeleteAllQuestion(language),
      'selected_for_playback' => _recSelectedForPlayback(language),
      'all_surahs_saved' => _recAllSurahsSaved(language),
      'selected_reciter_label' => _recSelectedReciterLabel(language),
      'surahs_section' => _recSurahsSectionLabel(language),
      _ => key,
    };
  }

  static String _recRecitationSection(String language) {
    return switch (language) {
      'id' => 'Tilawah',
      'en' => 'Recitation',
      'zh' => '诵读',
      'ja' => '朗読',
      'ur' => 'تلاوت',
      _ => 'Recitation',
    };
  }

  static String _recReciter(String language) {
    return switch (language) {
      'id' => 'Qari',
      'en' => 'Reciter',
      'zh' => '诵读者',
      'ja' => '朗読者',
      'ur' => 'قاری',
      _ => 'Reciter',
    };
  }

  static String _recSaveRecitationAudio(String language) {
    return switch (language) {
      'id' => 'Simpan audio tilawah',
      'en' => 'Save recitation audio',
      'zh' => '保存诵读音频',
      'ja' => '朗読音声を保存',
      'ur' => 'تلاوت کی آڈیو محفوظ کریں',
      _ => 'Save recitation audio',
    };
  }

  static String _recRecitationDownloads(String language) {
    return switch (language) {
      'id' => 'Unduhan Tilawah',
      'en' => 'Recitation Downloads',
      'zh' => '诵读下载',
      'ja' => '朗読のダウンロード',
      'ur' => 'تلاوت کے ڈاؤن لوڈز',
      _ => 'Recitation Downloads',
    };
  }

  static String recAppBarSubtitle(String reciterName, String language) {
    final section = getRecitationText('recitation_section', language);
    return '$reciterName · $section';
  }

  static String _recSelectedReciterLabel(String language) {
    return switch (language) {
      'id' => 'QARI TERPILIH',
      'en' => 'SELECTED RECITER',
      'zh' => '所选诵读者',
      'ja' => '選択中の朗読者',
      'ur' => 'منتخب قاری',
      _ => 'SELECTED RECITER',
    };
  }

  static String _recSurahsSectionLabel(String language) {
    return switch (language) {
      'id' => '114 SURAH',
      'en' => '114 SURAHS',
      'zh' => '114 章',
      'ja' => '114 章',
      'ur' => '114 سورتیں',
      _ => '114 SURAHS',
    };
  }

  static String recHeroStorageLine(
    int savedCount,
    int total,
    String size,
    String language,
  ) {
    if (savedCount == 0) {
      return switch (language) {
        'id' => '$size di perangkat · belum ada surah tersimpan',
        'en' => '$size on device · no surahs saved yet',
        'zh' => '设备 $size · 尚未保存章节',
        'ja' => '端末 $size · 保存済みの章はありません',
        'ur' => 'ڈیوائس پر $size · ابھی کوئی سورہ محفوظ نہیں',
        _ => '$size on device · no surahs saved yet',
      };
    }
    return switch (language) {
      'id' => '$size di perangkat · $savedCount/$total surah tersimpan',
      'en' => '$size on device · $savedCount/$total surahs saved',
      'zh' => '设备 $size · 已保存 $savedCount/$total 章',
      'ja' => '端末 $size · $savedCount/$total 章を保存済み',
      'ur' => 'ڈیوائس پر $size · $savedCount/$total سورتیں محفوظ',
      _ => '$size on device · $savedCount/$total surahs saved',
    };
  }

  static String _recSavedOnDevice(String language) {
    return switch (language) {
      'id' => 'Tersimpan di perangkat',
      'en' => 'Saved on device',
      'zh' => '已保存到设备',
      'ja' => '端末に保存済み',
      'ur' => 'ڈیوائس پر محفوظ',
      _ => 'Saved on device',
    };
  }

  static String _recNotSaved(String language) {
    return switch (language) {
      'id' => 'Belum tersimpan',
      'en' => 'Not saved',
      'zh' => '未保存',
      'ja' => '未保存',
      'ur' => 'محفوظ نہیں',
      _ => 'Not saved',
    };
  }

  static String _recFailedRetry(String language) {
    return switch (language) {
      'id' => 'Gagal - ketuk untuk coba lagi',
      'en' => 'Failed - tap to retry',
      'zh' => '失败 - 点按重试',
      'ja' => '失敗 - タップして再試行',
      'ur' => 'ناکام - دوبارہ کوشش کے لیے تھپتھپائیں',
      _ => 'Failed - tap to retry',
    };
  }

  static String _recSaveRetry(String language) {
    return switch (language) {
      'id' => 'Coba lagi',
      'en' => 'Retry',
      'zh' => '重试',
      'ja' => '再試行',
      'ur' => 'دوبارہ کوشش کریں',
      _ => 'Retry',
    };
  }

  static String recSaveFailed(String label, String language) {
    return switch (language) {
      'id' =>
        'Gagal menyimpan $label. Periksa koneksi, lalu coba lagi atau tutup.',
      'en' =>
        'Could not save $label. Check your connection, then retry or dismiss.',
      'zh' => '无法保存 $label。请检查网络后重试或关闭。',
      'ja' => '$label を保存できませんでした。接続を確認して再試行するか閉じてください。',
      'ur' => '$label محفوظ نہیں ہو سکا۔ اپنا کنکشن چیک کریں، پھر دوبارہ کوشش کریں یا بند کریں۔',
      _ =>
        'Could not save $label. Check your connection, then retry or dismiss.',
    };
  }

  static String _recSaveSurahAction(String language) {
    return switch (language) {
      'id' => 'Simpan surah',
      'en' => 'Save surah',
      'zh' => '保存整章',
      'ja' => '章を保存',
      'ur' => 'سورہ محفوظ کریں',
      _ => 'Save surah',
    };
  }

  static String _recSaveAll114(String language) {
    return switch (language) {
      'id' => 'Unduh semua surah',
      'en' => 'Download all surahs',
      'zh' => '下载全部章节',
      'ja' => '全章をダウンロード',
      'ur' => 'تمام سورتیں ڈاؤن لوڈ کریں',
      _ => 'Download all surahs',
    };
  }

  static String _recCancelSaveAll(String language) {
    return switch (language) {
      'id' => 'Batalkan simpan semua',
      'en' => 'Cancel save all',
      'zh' => '取消全部保存',
      'ja' => 'すべての保存をキャンセル',
      'ur' => 'سب محفوظ کرنا منسوخ کریں',
      _ => 'Cancel save all',
    };
  }

  static String _recRecommendedSmooth(String language) {
    return switch (language) {
      'id' => 'Untuk pemutaran offline tanpa jeda.',
      'en' => 'For offline playback without buffering.',
      'zh' => '离线播放，无需等待加载。',
      'ja' => 'オフライン再生で待ち時間なし。',
      'ur' => 'بغیر بفرنگ کے آف لائن سننے کے لیے۔',
      _ => 'For offline playback without buffering.',
    };
  }

  static String _recStorageOnPhone(String language) {
    return switch (language) {
      'id' => 'Penyimpanan',
      'en' => 'Storage',
      'zh' => '存储',
      'ja' => 'ストレージ',
      'ur' => 'اسٹوریج',
      _ => 'Storage',
    };
  }

  static String _recStoragePhoneDesc(String language) {
    return switch (language) {
      'id' => 'Setiap qari disimpan terpisah.',
      'en' => 'Each reciter is stored separately.',
      'zh' => '每位诵读者单独存储。',
      'ja' => '朗読者ごとに別々に保存されます。',
      'ur' => 'ہر قاری کی آڈیو الگ محفوظ ہوتی ہے۔',
      _ => 'Each reciter is stored separately.',
    };
  }

  static String _recNoFilesSaved(String language) {
    return switch (language) {
      'id' => 'Belum ada unduhan.',
      'en' => 'No downloads yet.',
      'zh' => '尚无下载。',
      'ja' => 'まだダウンロードがありません。',
      'ur' => 'ابھی کوئی ڈاؤن لوڈ نہیں۔',
      _ => 'No downloads yet.',
    };
  }

  static String _recDeleteAllQuestion(String language) {
    return switch (language) {
      'id' => 'Hapus semua audio tilawah?',
      'en' => 'Delete all recitation audio?',
      'zh' => '删除所有诵读音频？',
      'ja' => 'すべての朗読音声を削除しますか？',
      'ur' => 'تلاوت کی تمام آڈیو حذف کریں؟',
      _ => 'Delete all recitation audio?',
    };
  }

  static String _recSelectedForPlayback(String language) {
    return switch (language) {
      'id' => 'dipilih untuk pemutaran',
      'en' => 'selected for playback',
      'zh' => '已选用于播放',
      'ja' => '再生用に選択済み',
      'ur' => 'سننے کے لیے منتخب',
      _ => 'selected for playback',
    };
  }

  static String _recAllSurahsSaved(String language) {
    return switch (language) {
      'id' => 'Semua surah tersimpan — tilawah offline siap.',
      'en' => 'All surahs saved — ready for offline playback.',
      'zh' => '全部章节已保存，可离线播放。',
      'ja' => '全章保存済み — オフライン再生できます。',
      'ur' => 'تمام سورتیں محفوظ — آف لائن سننے کے لیے تیار۔',
      _ => 'All surahs saved — ready for offline playback.',
    };
  }

  // --- Parameterized recitation strings -------------------------------------

  static String recAllSavedFor(String name, String language) {
    return switch (language) {
      'id' => '114/114 surah tersimpan',
      'en' => '114/114 surahs saved',
      'zh' => '已保存 114/114 章',
      'ja' => '114/114 章を保存済み',
      'ur' => '114/114 سورتیں محفوظ',
      _ => '114/114 surahs saved',
    };
  }

  static String recSavedForReciterShort(
    int saved,
    int total,
    String name,
    String language,
  ) {
    return switch (language) {
      'id' => '$saved/$total surah tersimpan',
      'en' => '$saved/$total surahs saved',
      'zh' => '已保存 $saved/$total 章',
      'ja' => '$saved/$total 章を保存済み',
      'ur' => '$saved/$total سورتیں محفوظ',
      _ => '$saved/$total surahs saved',
    };
  }

  static String recReciterSeparateHeader(String name, String language) {
    return switch (language) {
      'id' => 'Audio qari disimpan terpisah.',
      'en' => 'Each reciter is stored separately.',
      'zh' => '每位诵读者单独存储。',
      'ja' => '朗読者ごとに別々に保存されます。',
      'ur' => 'ہر قاری کی آڈیو الگ محفوظ ہوتی ہے۔',
      _ => 'Each reciter is stored separately.',
    };
  }

  static String recSavedForThisReciter(int saved, int total, String language) {
    return switch (language) {
      'id' => '$saved/$total surah',
      'en' => '$saved/$total surahs',
      'zh' => '$saved/$total 章',
      'ja' => '$saved/$total 章',
      'ur' => '$saved/$total سورتیں',
      _ => '$saved/$total surahs',
    };
  }

  static String recStorageForReciter(
      String name, String size, String language) {
    return size;
  }

  static String recTotalAllReciters(String size, String language) {
    return switch (language) {
      'id' => 'Semua qari · $size',
      'en' => 'All reciters · $size',
      'zh' => '全部诵读者 · $size',
      'ja' => '全朗読者 · $size',
      'ur' => 'تمام قاری · $size',
      _ => 'All reciters · $size',
    };
  }

  static String recHeaderStatsLine(
    int saved,
    int total,
    String size,
    String language,
  ) {
    return switch (language) {
      'id' => '$saved/$total surah · $size',
      'en' => '$saved/$total surahs · $size',
      'zh' => '$saved/$total 章 · $size',
      'ja' => '$saved/$total 章 · $size',
      'ur' => '$saved/$total سورتیں · $size',
      _ => '$saved/$total surahs · $size',
    };
  }

  static String recOtherRecitersUseSpace(int count, String language) {
    return switch (language) {
      'id' => '+$count qari lain',
      'en' => '+$count other reciter(s)',
      'zh' => '另有 $count 位诵读者',
      'ja' => '他 $count 人の朗読者',
      'ur' => '+$count دیگر قاری',
      _ => '+$count other reciter(s)',
    };
  }

  static String recSavingSurah(
      String surahId, int done, int total, String language) {
    return switch (language) {
      'id' => 'Menyimpan surah $surahId ($done/$total)',
      'en' => 'Saving surah $surahId ($done/$total)',
      'zh' => '正在保存第 $surahId 章（$done/$total）',
      'ja' => '章 $surahId を保存中（$done/$total）',
      'ur' => 'سورہ $surahId محفوظ ہو رہی ہے ($done/$total)',
      _ => 'Saving surah $surahId ($done/$total)',
    };
  }

  static String recDeleteAllAudioForReciter(String name, String language) {
    return switch (language) {
      'id' => 'Hapus semua',
      'en' => 'Delete all',
      'zh' => '全部删除',
      'ja' => 'すべて削除',
      'ur' => 'سب حذف کریں',
      _ => 'Delete all',
    };
  }

  static String recDeleteAllRecitationAudioBtn(String size, String language) {
    return switch (language) {
      'id' => 'Hapus semua audio tilawah ($size)',
      'en' => 'Delete all recitation audio ($size)',
      'zh' => '删除所有诵读音频（$size）',
      'ja' => 'すべての朗読音声を削除（$size）',
      'ur' => 'تلاوت کی تمام آڈیو حذف کریں ($size)',
      _ => 'Delete all recitation audio ($size)',
    };
  }

  static String recSurahsMarkedSaved(int count, String language) {
    return switch (language) {
      'id' => '$count surah ditandai tersimpan',
      'en' => '$count surahs marked saved',
      'zh' => '$count 章已标记保存',
      'ja' => '$count 章を保存済みとマーク',
      'ur' => '$count سورتیں محفوظ شدہ نشان زد',
      _ => '$count surahs marked saved',
    };
  }

  static String recDeleteReciterTitle(String name, String language) {
    return switch (language) {
      'id' => 'Hapus audio $name?',
      'en' => 'Delete $name audio?',
      'zh' => '删除 $name 的音频？',
      'ja' => '$name の音声を削除しますか？',
      'ur' => '$name کی آڈیو حذف کریں؟',
      _ => 'Delete $name audio?',
    };
  }

  static String recDeleteReciterMessage(String name, String language) {
    return switch (language) {
      'id' =>
        'Ini menghapus semua file tilawah $name yang tersimpan dari ponsel kamu. Kamu dapat menyimpannya lagi nanti.',
      'en' =>
        'This removes all saved recitation files for $name from your phone. You can save them again later.',
      'zh' => '这将从您的手机中删除 $name 所有已保存的诵读文件。您可以稍后重新保存。',
      'ja' => 'これにより、$name の保存済み朗読ファイルがすべて端末から削除されます。後で再度保存できます。',
      'ur' => 'اس سے $name کی تلاوت کی تمام محفوظ فائلیں آپ کے فون سے ہٹ جائیں گی۔ آپ انہیں بعد میں دوبارہ محفوظ کر سکتے ہیں۔',
      _ =>
        'This removes all saved recitation files for $name from your phone. You can save them again later.',
    };
  }

  static String recDeleteAllMessage(String size, String language) {
    return switch (language) {
      'id' =>
        'Ini mengosongkan $size dengan menghapus audio tersimpan untuk semua qari. Pemutaran akan memerlukan internet atau unduhan baru.',
      'en' =>
        'This frees $size by removing saved audio for every reciter. Playback will need the internet or a new download.',
      'zh' => '这将通过删除所有诵读者的已保存音频释放 $size。播放将需要联网或重新下载。',
      'ja' =>
        'これにより、すべての朗読者の保存済み音声を削除して $size を解放します。再生にはインターネットまたは再ダウンロードが必要になります。',
      'ur' => 'اس سے ہر قاری کی محفوظ آڈیو ہٹا کر $size جگہ خالی ہو جائے گی۔ سننے کے لیے انٹرنیٹ یا نیا ڈاؤن لوڈ درکار ہوگا۔',
      _ =>
        'This frees $size by removing saved audio for every reciter. Playback will need the internet or a new download.',
    };
  }

  static String recDownloadingProgress(int done, int total, String language) {
    return switch (language) {
      'id' => 'Mengunduh $done/$total',
      'en' => 'Downloading $done/$total',
      'zh' => '正在下载 $done/$total',
      'ja' => 'ダウンロード中 $done/$total',
      'ur' => 'ڈاؤن لوڈ ہو رہا ہے $done/$total',
      _ => 'Downloading $done/$total',
    };
  }

  static String recError(Object error, String language) {
    return switch (language) {
      'id' => 'Kesalahan: $error',
      'en' => 'Error: $error',
      'zh' => '错误：$error',
      'ja' => 'エラー：$error',
      'ur' => 'خرابی: $error',
      _ => 'Error: $error',
    };
  }

  static String recSurahSaved(
    String label,
    int count,
    int total,
    String language,
  ) {
    return switch (language) {
      'id' =>
        '$label tersimpan di perangkat kamu ($count/$total surah). Pemutaran kini seketika untuk surah ini.',
      'en' =>
        '$label saved on your device ($count/$total surahs). Playback is now instant for this surah.',
      'zh' => '$label 已保存到您的设备（$count/$total 章）。该章现在可即时播放。',
      'ja' => '$label を端末に保存しました（$count/$total 章）。この章はすぐに再生できます。',
      'ur' => '$label آپ کی ڈیوائس پر محفوظ ہو گئی ($count/$total سورتیں)۔ اب یہ سورہ فوراً چلے گی۔',
      _ =>
        '$label saved on your device ($count/$total surahs). Playback is now instant for this surah.',
    };
  }

  static String recPreparingLargeWhole(String name, String language) {
    return switch (language) {
      'id' =>
        '$name belum tersimpan di perangkat kamu. Putar surah mungkin menampilkan indikator memuat saat ayat diambil dari internet. Simpan seluruh surah untuk pemutaran offline seketika.',
      'en' =>
        '$name is not saved on your device yet. Play surah may show a loading spinner while verses stream from the internet. Save the full surah for instant offline playback.',
      'zh' => '$name 尚未保存到您的设备。播放整章时，经文从网络加载可能出现加载指示。保存整章可立即离线播放。',
      'ja' =>
        '$name はまだ端末に保存されていません。章を再生すると、節がインターネットから読み込まれる間ローディングが表示される場合があります。章全体を保存すると、すぐにオフライン再生できます。',
      'ur' => '$name ابھی آپ کی ڈیوائس پر محفوظ نہیں۔ سورہ چلانے پر لوڈنگ اسپنر دکھ سکتا ہے جب تک آیات انٹرنیٹ سے آتی ہیں۔ فوری آف لائن سننے کے لیے پوری سورہ محفوظ کریں۔',
      _ =>
        '$name is not saved on your device yet. Play surah may show a loading spinner while verses stream from the internet. Save the full surah for instant offline playback.',
    };
  }

  static String recPreparingLarge(String name, String language) {
    return switch (language) {
      'id' =>
        '$name belum tersimpan sepenuhnya. Ayat ini mungkin butuh waktu sejenak untuk mulai. Simpan surah untuk pemutaran offline yang lancar.',
      'en' =>
        '$name is not fully saved. This verse may take a moment to start. Save the surah for smooth offline playback.',
      'zh' => '$name 尚未完全保存。这节经文可能需要片刻才能开始。保存该章以获得流畅的离线播放。',
      'ja' =>
        '$name は完全には保存されていません。この節は開始までに少し時間がかかる場合があります。スムーズなオフライン再生のために章を保存してください。',
      'ur' => '$name مکمل طور پر محفوظ نہیں۔ اس آیت کو شروع ہونے میں کچھ دیر لگ سکتی ہے۔ ہموار آف لائن سننے کے لیے سورہ محفوظ کریں۔',
      _ =>
        '$name is not fully saved. This verse may take a moment to start. Save the surah for smooth offline playback.',
    };
  }

  static String recPreparingSmall(String name, String language) {
    return switch (language) {
      'id' =>
        '$name belum tersimpan di perangkat kamu. Simpan untuk pemutaran seketika tanpa menunggu.',
      'en' =>
        '$name is not saved on your device yet. Save it for instant playback without waiting.',
      'zh' => '$name 尚未保存到您的设备。保存后可立即播放，无需等待。',
      'ja' => '$name はまだ端末に保存されていません。待たずにすぐ再生できるよう保存してください。',
      'ur' => '$name ابھی آپ کی ڈیوائس پر محفوظ نہیں۔ انتظار کے بغیر فوراً سننے کے لیے اسے محفوظ کریں۔',
      _ =>
        '$name is not saved on your device yet. Save it for instant playback without waiting.',
    };
  }

  static String recStreamingReminder(String label, String language) {
    return switch (language) {
      'id' =>
        'Memutar $label menggunakan internet. Simpan di perangkat kamu untuk pemutaran offline.',
      'en' =>
        'Playing $label using the internet. Save it on your device for offline playback.',
      'zh' => '正在使用网络播放 $label。将其保存到设备以便离线播放。',
      'ja' => 'インターネットを使用して $label を再生中。オフライン再生のために端末に保存してください。',
      'ur' => '$label انٹرنیٹ سے چل رہی ہے۔ آف لائن سننے کے لیے اسے اپنی ڈیوائس پر محفوظ کریں۔',
      _ =>
        'Playing $label using the internet. Save it on your device for offline playback.',
    };
  }

  static String recNotSavedOnDevice(String label, String language) {
    return switch (language) {
      'id' =>
        '$label belum tersimpan di perangkat kamu. Ketuk Simpan untuk mengunduh surah ini untuk pemutaran offline.',
      'en' =>
        '$label is not saved on your device. Tap Save to download this surah for offline playback.',
      'zh' => '$label 尚未保存到您的设备。点按"保存"下载该章以便离线播放。',
      'ja' => '$label は端末に保存されていません。「保存」をタップしてこの章をダウンロードするとオフライン再生できます。',
      'ur' => '$label آپ کی ڈیوائس پر محفوظ نہیں۔ آف لائن سننے کے لیے یہ سورہ ڈاؤن لوڈ کرنے کو محفوظ کریں پر تھپتھپائیں۔',
      _ =>
        '$label is not saved on your device. Tap Save to download this surah for offline playback.',
    };
  }

  // Home screen widget (Android Glance). Kept short: cells are small.

  static String getWidgetPageShort(int page, String language) {
    return switch (language) {
      'id' => 'Hal. $page',
      'zh' => '第$page页',
      'ja' => '$pageページ',
      'ur' => 'ص $page',
      _ => 'p. $page',
    };
  }

  static String getWidgetContinueButton(int page, String language) {
    return switch (language) {
      'id' => 'Lanjutkan · Hal. $page',
      'zh' => '继续 · 第$page页',
      'ja' => '続き · $pageページ',
      'ur' => 'جاری رکھیں · ص $page',
      _ => 'Continue · p. $page',
    };
  }

  static String getWidgetReadReflection(String language) {
    return switch (language) {
      'id' => 'Baca renungan',
      'zh' => '阅读思考',
      'ja' => '黙想を読む',
      'ur' => 'غور و فکر پڑھیں',
      _ => 'Read reflection',
    };
  }

  static String formatWidgetAyahPosition(int index, int total, String language) {
    return switch (language) {
      'id' => '$index dari $total ayat',
      'zh' => '第$index节，共$total节',
      'ja' => '$total節中$index節目',
      'ur' => '$total میں سے آیت $index',
      _ => '$index of $total verses',
    };
  }

  static String formatWidgetAyahRef(
    String surahName,
    int surah,
    int ayah,
    String language,
  ) {
    return switch (language) {
      'id' => 'QS $surahName $surah:$ayah',
      _ => '$surahName $surah:$ayah',
    };
  }

  static String getWidgetStartReading(String language) {
    return switch (language) {
      'id' => 'Mulai baca',
      'zh' => '开始阅读',
      'ja' => '読み始める',
      'ur' => 'پڑھنا شروع کریں',
      _ => 'Start reading',
    };
  }

  static String getWidgetStartReadingHint(String language) {
    return switch (language) {
      'id' => 'Posisi bacaan kamu akan muncul di sini',
      'zh' => '你的阅读位置会显示在这里',
      'ja' => 'あなたの読んでいる位置がここに表示されます',
      'ur' => 'آپ کے پڑھنے کی جگہ یہاں دکھائی دے گی',
      _ => 'Your reading position will show here',
    };
  }

  /// [scope] is the continue card's progress scope: surah, juz, or page.
  static String formatWidgetProgressDescription(
    int percent,
    String scope,
    String language,
  ) {
    return switch ((scope, language)) {
      ('surah', 'id') => 'Kamu sudah membaca $percent% surah ini',
      ('juz', 'id') => 'Kamu sudah membaca $percent% juz ini',
      (_, 'id') => "Posisi baca kamu $percent% dari Al-Qur'an",
      ('surah', 'zh') => '本章已读$percent%',
      ('juz', 'zh') => '本卷已读$percent%',
      (_, 'zh') => '阅读位置：古兰经的$percent%',
      ('surah', 'ja') => 'このスーラを$percent%読みました',
      ('juz', 'ja') => 'このジュズを$percent%読みました',
      (_, 'ja') => '読んでいる位置：クルアーンの$percent%',
      ('surah', 'ur') => 'آپ یہ سورہ $percent% پڑھ چکے ہیں',
      ('juz', 'ur') => 'آپ یہ پارہ $percent% پڑھ چکے ہیں',
      (_, 'ur') => 'پڑھنے کی جگہ: قرآن کا $percent%',
      ('surah', _) => "You've read $percent% of this surah",
      ('juz', _) => "You've read $percent% of this juz",
      _ => 'Reading position: $percent% through the Quran',
    };
  }
}
