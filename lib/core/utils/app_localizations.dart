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
          _ => 'Daily duas',
        },
      'prophet' => switch (language) {
          'id' => 'Doa para nabi',
          'zh' => '众先知祈祷',
          'ja' => '預言者の祈り',
          _ => 'Prophets\' duas',
        },
      'science' => switch (language) {
          'id' => 'Sains',
          'zh' => '科学',
          'ja' => '科学',
          _ => 'Science',
        },
      'asma' => switch (language) {
          'id' => 'Asmaul Husna',
          'zh' => '真主美名',
          'ja' => 'アッラーの美名',
          _ => 'Names of Allah',
        },
      'life_theme' => switch (language) {
          'id' => 'Tema hidup',
          'zh' => '生活主题',
          'ja' => '生活のテーマ',
          _ => 'Life themes',
        },
      'favorite' => switch (language) {
          'id' => 'Favorit',
          'zh' => '收藏',
          'ja' => 'お気に入り',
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
      _ => 'Favorites',
    };
  }

  static String getExploreFavoritesCount(int count, String language) {
    return switch (language) {
      'id' => '$count tersimpan',
      'zh' => '已收藏 $count',
      'ja' => '$count 件',
      _ => '$count saved',
    };
  }

  static String getExploreFavoriteKindLabel(String kind, String language) {
    return switch (kind) {
      'dua' => switch (language) {
          'id' => 'Doa',
          'zh' => '祈祷',
          'ja' => '祈り',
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
      _ => 'All',
    };
  }

  static String getExploreFavoriteAddTooltip(String language) {
    return switch (language) {
      'id' => 'Tandai favorit',
      'zh' => '加入收藏',
      'ja' => 'お気に入りに追加',
      _ => 'Save favorite',
    };
  }

  static String getExploreFavoriteRemoveTooltip(String language) {
    return switch (language) {
      'id' => 'Hapus favorit',
      'zh' => '取消收藏',
      'ja' => 'お気に入りから外す',
      _ => 'Remove favorite',
    };
  }

  static String getExploreFavoriteAsmaSource(int number, String language) {
    return switch (language) {
      'zh' => '第$number',
      'ja' => '第$number',
      _ => 'No. $number',
    };
  }

  static String getHomeFavoritesSectionTitle(String language) {
    return switch (language) {
      'id' => 'FAVORIT',
      'zh' => '收藏',
      'ja' => 'お気に入り',
      _ => 'FAVORITES',
    };
  }

  static String getHomeAllFavoritesCountLink(int count, String language) {
    return switch (language) {
      'id' => 'Semua ($count)',
      'zh' => '全部 ($count)',
      'ja' => 'すべて ($count)',
      _ => 'All ($count)',
    };
  }

  static String getExploreFavoritesHubTitle(String language) {
    return switch (language) {
      'id' => 'Favorit saya',
      'zh' => '我的收藏',
      'ja' => 'マイお気に入り',
      _ => 'My favorites',
    };
  }

  static String getExploreFavoritesHubEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada · Ketuk ♡ untuk menyimpan',
      'zh' => '还没有 · 点 ♡ 收藏',
      'ja' => 'まだありません · ♡ で保存',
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
          _ => '$count duas',
        },
      'science' => switch (language) {
          'id' => '$count sains',
          'zh' => '$count 科学',
          'ja' => '科学 $count',
          _ => '$count science',
        },
      'asma' => switch (language) {
          'id' => '$count Asma',
          'zh' => '$count 美名',
          'ja' => '美名 $count',
          _ => '$count Asma',
        },
      'theme' => switch (language) {
          'id' => '$count tema',
          'zh' => '$count 主题',
          'ja' => 'テーマ $count',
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
          _ => 'All',
        },
      'dua' => switch (language) {
          'id' => 'Doa',
          'zh' => '祈祷',
          'ja' => '祈り',
          _ => 'Dua',
        },
      'science' => switch (language) {
          'id' => 'Sains',
          'zh' => '科学',
          'ja' => '科学',
          _ => 'Science',
        },
      'asma' => switch (language) {
          'id' => 'Asma',
          'zh' => '美名',
          'ja' => '美名',
          _ => 'Asma',
        },
      'theme' => switch (language) {
          'id' => 'Tema',
          'zh' => '主题',
          'ja' => 'テーマ',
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
      _ => 'Save what stays with you',
    };
  }

  static String getExploreFavoritesEmptyBody(String language) {
    return switch (language) {
      'id' =>
        'Ketuk ikon hati pada doa, ayat sains, Asmaul Husna, atau tema hidup. Semuanya akan terkumpul di sini dan di Beranda.',
      'zh' => '在祈祷、科学经文、真主美名或生活主题上点爱心。它们会集中在这里和首页。',
      'ja' => '祈り、科学の節、アッラーの美名、生活のテーマのハートをタップ。こことホームに集まります。',
      _ =>
        'Tap the heart on a dua, science verse, name of Allah, or life theme. They gather here and on Home.',
    };
  }

  static String getExploreFavoritesEmptyCta(String language) {
    return switch (language) {
      'id' => 'Jelajahi doa',
      'zh' => '浏览祈祷',
      'ja' => '祈りを探す',
      _ => 'Explore duas',
    };
  }

  static String getExploreFavoritesEmptySubtitle(String language) {
    return switch (language) {
      'id' => 'Belum ada yang tersimpan',
      'zh' => '还没有收藏',
      'ja' => 'まだ保存されていません',
      _ => 'Nothing saved yet',
    };
  }

  static String getExploreFavoritesSaved(String language) {
    return switch (language) {
      'id' => 'Disimpan ke Favorit',
      'zh' => '已加入收藏',
      'ja' => 'お気に入りに保存しました',
      _ => 'Saved to Favorites',
    };
  }

  static String getExploreFavoritesRemoved(String language) {
    return switch (language) {
      'id' => 'Dihapus dari Favorit',
      'zh' => '已从收藏中移除',
      'ja' => 'お気に入りから外しました',
      _ => 'Removed from Favorites',
    };
  }

  static String getExploreFavoritesUndo(String language) {
    return switch (language) {
      'id' => 'Batal',
      'zh' => '撤销',
      'ja' => '取り消す',
      _ => 'Undo',
    };
  }

  static String getExploreFavoritesView(String language) {
    return switch (language) {
      'id' => 'Lihat',
      'zh' => '查看',
      'ja' => '見る',
      _ => 'View',
    };
  }

  static String getExploreFavoritesSavePill(String language) {
    return switch (language) {
      'id' => 'Simpan',
      'zh' => '保存',
      'ja' => '保存',
      _ => 'Save',
    };
  }

  static String getExploreFavoritesSavedPill(String language) {
    return switch (language) {
      'id' => 'Favorit',
      'zh' => '收藏',
      'ja' => 'お気に入り',
      _ => 'Favorite',
    };
  }

  static String getExploreFavoritesRemoveSemantics(String language) {
    return switch (language) {
      'id' => 'Hapus dari favorit',
      'zh' => '从收藏中移除',
      'ja' => 'お気に入りから外す',
      _ => 'Remove from favorites',
    };
  }

  static String getExploreFavoritesSwipeDelete(String language) {
    return switch (language) {
      'id' => 'Hapus',
      'zh' => '删除',
      'ja' => '削除',
      _ => 'Remove',
    };
  }

  static String getExploreFavoritesSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari favorit',
      'zh' => '搜索收藏',
      'ja' => 'お気に入りを検索',
      _ => 'Search favorites',
    };
  }

  static String getExploreHubHint(String section, String language) {
    return switch (section) {
      'daily' => switch (language) {
          'id' => 'Zikir pagi, petang, dan situasi harian',
          'zh' => '早晚记念与日常祈祷',
          'ja' => '朝夕のズィクルと日常の祈り',
          _ => 'Morning, evening, and daily supplications',
        },
      'prophet' => switch (language) {
          'id' => 'Doa para nabi dan rasul',
          'zh' => '众先知与使者的祈祷',
          'ja' => '預言者と使徒の祈り',
          _ => 'Supplications of the prophets',
        },
      'science' => switch (language) {
          'id' => 'Al-Qur\'an dan alam semesta',
          'zh' => '古兰经与自然界',
          'ja' => 'クルアーンと自然界',
          _ => 'Quran and the natural world',
        },
      'asma' => switch (language) {
          'id' => 'Sembilan puluh sembilan nama Allah',
          'zh' => '真主的九十九个尊名',
          'ja' => 'アッラーの九十九の御名',
          _ => 'The ninety-nine names of Allah',
        },
      'life_theme' => switch (language) {
          'id' => 'Doa, zikir, dan renungan ayat',
          'zh' => '日常祈祷与经文思考',
          'ja' => '日常の祈りと節の味わい',
          _ => 'Duas, dhikr, and verse reflections',
        },
      'favorite' => switch (language) {
          'id' => 'Doa, sains, Asma, dan tema yang ditandai',
          'zh' => '已收藏的祈祷、科学、尊名与主题',
          'ja' => '保存した祈り、科学、美名、テーマ',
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
      _ => 'Duas ($count)',
    };
  }

  static String getLifeSituationSectionReflection(int count, String language) {
    return switch (language) {
      'id' => 'Renungan ($count)',
      'zh' => '思考 ($count)',
      'ja' => '味わい ($count)',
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
      _ => 'Search duas, topics, or names...',
    };
  }

  static String getExploreNeedSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari doa, tema, atau kebutuhan — mis. anak sakit',
      'en' => 'Search duas, themes, or a need — e.g. sick child',
      'zh' => '搜索祈祷、主题或需要 — 例如孩子生病',
      'ja' => '祈り、テーマ、必要を検索 — 例: 子どもが病気',
      _ => 'Search duas, themes, or a need — e.g. sick child',
    };
  }

  static String getExploreSearchEmpty(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil di Jelajahi',
      'en' => 'No results in Explore',
      'zh' => '探索中无结果',
      'ja' => '探求に結果がありません',
      _ => 'No results in Explore',
    };
  }

  static String getScienceCategoryLabel(String category, String language) {
    return switch (category) {
      'cosmos' => switch (language) {
          'id' => 'Alam semesta',
          'zh' => '宇宙',
          'ja' => '宇宙',
          _ => 'The cosmos',
        },
      'biology' => switch (language) {
          'id' => 'Biologi',
          'zh' => '生物学',
          'ja' => '生物学',
          _ => 'Biology',
        },
      'earth' => switch (language) {
          'id' => 'Bumi & lingkungan',
          'zh' => '地球与环境',
          'ja' => '地球と環境',
          _ => 'Earth & environment',
        },
      'physics' => switch (language) {
          'id' => 'Fisika & materi',
          'zh' => '物理与物质',
          'ja' => '物理学と物質',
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
      _ => '$count topics',
    };
  }

  static String getExploreFeaturedBadge(String language) {
    return switch (language) {
      'id' => 'Unggulan',
      'zh' => '精选',
      'ja' => 'おすすめ',
      _ => 'Featured',
    };
  }

  static String getScienceFeaturedCategoryHint(String language) {
    return switch (language) {
      'id' => 'Mulai jelajahi dari kategori ini',
      'zh' => '从此分类开始浏览',
      'ja' => 'このカテゴリから始める',
      _ => 'Start exploring from this category',
    };
  }

  static String getLifeThemeFeaturedCategoryHint(String language) {
    return switch (language) {
      'id' => 'Doa dan renungan seputar rezeki & petunjuk',
      'zh' => '有关给养与指引的祈祷与思考',
      'ja' => '糧と導きに関する祈りと黙想',
      _ => 'Duas and reflections on provision & guidance',
    };
  }

  static String getScienceNoteHeading(String language) {
    return switch (language) {
      'id' => 'Catatan ilmiah',
      'en' => 'Science note',
      'zh' => '科学说明',
      'ja' => '科学的注記',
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
      _ => 'Could not load the science catalog. Fully restart the app.',
    };
  }

  static String getReflectionCardTitle(String pickSource, String language) {
    return switch (pickSource) {
      'weekly' => switch (language) {
          'id' => 'Renungan minggu ini',
          'zh' => '本周思考',
          'ja' => '今週の黙想',
          _ => 'Reflection this week',
        },
      _ => switch (language) {
          'id' => 'Renungan hari ini',
          'zh' => '今日思考',
          'ja' => '今日の黙想',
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
          _ => 'Friday',
        },
      'ramadan' => switch (language) {
          'id' => 'Ramadan',
          'zh' => '莱麦丹',
          'ja' => 'ラマダーン',
          _ => 'Ramadan',
        },
      'hijrah' => switch (language) {
          'id' => 'Awal Hijriah',
          'zh' => '伊历新年',
          'ja' => 'ヒジュラ暦',
          _ => 'Hijri new year',
        },
      'morning' => switch (language) {
          'id' => 'Pagi',
          'zh' => '早晨',
          'ja' => '朝',
          _ => 'Morning',
        },
      'evening' => switch (language) {
          'id' => 'Malam',
          'zh' => '夜晚',
          'ja' => '夜',
          _ => 'Evening',
        },
      _ => switch (language) {
          'id' => 'Minggu ini',
          'zh' => '本周',
          'ja' => '今週',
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
      _ => 'Could not load reflection.',
    };
  }

  static String getCatalogRetry(String language) {
    return switch (language) {
      'id' => 'Coba lagi',
      'en' => 'Try again',
      'zh' => '重试',
      'ja' => '再試行',
      _ => 'Try again',
    };
  }

  static String getScienceEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada topik dalam kategori ini.',
      'en' => 'No topics in this category yet.',
      'zh' => '此类别暂无主题。',
      'ja' => 'このカテゴリにはまだテーマがありません。',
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
          _ => 'Forgiveness & repentance',
        },
      'faith' => switch (language) {
          'id' => 'Iman & hati',
          'zh' => '信仰与内心',
          'ja' => '信仰と心',
          _ => 'Faith & heart',
        },
      'patience' => switch (language) {
          'id' => 'Sabar & ketenangan',
          'zh' => '忍耐与安宁',
          'ja' => '忍耐と心の平安',
          _ => 'Patience & calm',
        },
      'trials' => switch (language) {
          'id' => 'Ujian & cemas',
          'zh' => '考验与焦虑',
          'ja' => '試練と不安',
          _ => 'Trials & anxiety',
        },
      'protection' => switch (language) {
          'id' => 'Perlindungan',
          'zh' => '护佑',
          'ja' => '守り',
          _ => 'Protection',
        },
      'provision' => switch (language) {
          'id' => 'Rezeki & petunjuk',
          'zh' => '给养与指引',
          'ja' => '糧と導き',
          _ => 'Provision & guidance',
        },
      'family' => switch (language) {
          'id' => 'Keluarga & sesama',
          'zh' => '家庭与众人',
          'ja' => '家族と仲間',
          _ => 'Family & others',
        },
      'gratitude' => switch (language) {
          'id' => 'Syukur',
          'zh' => '感恩',
          'ja' => '感謝',
          _ => 'Gratitude',
        },
      'hope' => switch (language) {
          'id' => 'Harapan & tawakal',
          'zh' => '希望与托靠',
          'ja' => '希望と托靠',
          _ => 'Hope & trust',
        },
      'character' => switch (language) {
          'id' => 'Akhlak & diri',
          'zh' => '品性与内心',
          'ja' => '品性と心',
          _ => 'Character & self',
        },
      'world_hereafter' => switch (language) {
          'id' => 'Kebaikan dunia & akhirat',
          'zh' => '今世与后世的福泽',
          'ja' => '現世と来世の善',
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
      _ => 'How to reflect',
    };
  }

  static String formatThemeAyahLabel(int ayahCount, String language) {
    return switch (language) {
      'id' => '$ayahCount ayat',
      'zh' => '$ayahCount 节',
      'ja' => '$ayahCount 節',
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
      _ => 'Scroll for more',
    };
  }

  static String getJuzAmmaTitle(String language) {
    return switch (language) {
      'id' => 'Juz Amma',
      'en' => 'Juz Amma',
      'zh' => '阿玛章',
      'ja' => 'ジュズ・アンマー',
      _ => 'Juz Amma',
    };
  }

  static String getJuzAmmaSubtitle(String language) {
    return switch (language) {
      'id' => 'Juz Amma — hafalan surat pendek (Juz 30)',
      'en' => 'Juz Amma — memorize the short surahs (Juz 30)',
      'zh' => '阿玛章 — 背诵短章（第30卷）',
      'ja' => 'ジュズ・アンマー — 短いスーラの暗誦（第30ジュズ）',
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
      _ => 'Program',
    };
  }

  static String getJuzAmmaModeFree(String language) {
    return switch (language) {
      'id' => 'Bebas',
      'en' => 'Free',
      'zh' => '自由模式',
      'ja' => '自由',
      _ => 'Free',
    };
  }

  static String getJuzAmmaStartProgram(String language) {
    return switch (language) {
      'id' => 'Mulai program',
      'en' => 'Start program',
      'zh' => '开始计划',
      'ja' => 'プログラムを始める',
      _ => 'Start program',
    };
  }

  static String getJuzAmmaTodayNew(String language) {
    return switch (language) {
      'id' => 'Hafalan baru hari ini',
      'en' => 'Today\'s new memorization',
      'zh' => '今日新背',
      'ja' => '今日の新しい暗誦',
      _ => 'Today\'s new memorization',
    };
  }

  static String getJuzAmmaTodayMurojaah(String language) {
    return switch (language) {
      'id' => 'Setoran Jumat',
      'en' => 'Friday setoran',
      'zh' => '周五复习',
      'ja' => '金曜セットラン',
      _ => 'Friday setoran',
    };
  }

  static String getJuzAmmaFridaySetoranHint(String language) {
    return switch (language) {
      'id' => 'Ulang semua hafalan yang sudah dipelajari minggu ini.',
      'en' => 'Review everything you memorized this week.',
      'zh' => '复习本周已背内容。',
      'ja' => '今週覚えた範囲を復習します。',
      _ => 'Review this week\'s memorization.',
    };
  }

  static String getJuzAmmaTodayTahsin(String language, int day, int total) {
    return switch (language) {
      'id' => 'Memantapkan hafalan — hari $day dari $total',
      'en' => 'Strengthen memorization — day $day of $total',
      'zh' => '巩固背诵 — 第 $day / $total 天',
      'ja' => '定着の日 — $day / $total 日目',
      _ => 'Strengthen — day $day of $total',
    };
  }

  static String getJuzAmmaProgramComplete(String language) {
    return switch (language) {
      'id' => 'Program selesai — terus ulang Juz Amma',
      'en' => 'Program complete — keep reviewing Juz Amma',
      'zh' => '计划完成 — 继续复习阿玛章',
      'ja' => 'プログラム完了 — ジュズ・アンマーを復習し続けましょう',
      _ => 'Program complete — keep reviewing',
    };
  }

  static String getJuzAmmaOpenTarget(String language) {
    return switch (language) {
      'id' => 'Buka hafalan hari ini',
      'en' => 'Open today\'s lesson',
      'zh' => '打开今日内容',
      'ja' => '今日の範囲を開く',
      _ => 'Open today\'s lesson',
    };
  }

  static String getJuzAmmaOpenFridaySetoran(String language) {
    return switch (language) {
      'id' => 'Mulai setoran Jumat',
      'en' => 'Start Friday setoran',
      'zh' => '开始周五复习',
      'ja' => '金曜セットランを始める',
      _ => 'Start Friday setoran',
    };
  }

  static String getJuzAmmaLibrarySummaryAction(String language) {
    return switch (language) {
      'id' => 'Buka program hafalan',
      'en' => 'Open memorization program',
      'zh' => '打开背诵计划',
      'ja' => '暗誦プログラムを開く',
      _ => 'Open memorization program',
    };
  }

  static String getJuzAmmaLibraryTodayLine(String language, String detail) {
    return switch (language) {
      'id' => 'Hari ini: $detail',
      'en' => 'Today: $detail',
      'zh' => '今日：$detail',
      'ja' => '今日：$detail',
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
      _ => '$done of $total marked — see the setoran queue.',
    };
  }

  static String getFridaySetoranProgressTitle(String language) {
    return switch (language) {
      'id' => 'Progres setoran minggu ini',
      'en' => 'This week\'s setoran progress',
      'zh' => '本周复习进度',
      'ja' => '今週のセットラン進捗',
      _ => 'This week\'s setoran progress',
    };
  }

  static String getLibraryProgramSectionTitle(String language) {
    return switch (language) {
      'id' => 'Program hafalan',
      'en' => 'Memorization program',
      'zh' => '背诵计划',
      'ja' => '暗誦プログラム',
      _ => 'Memorization program',
    };
  }

  static String getLibraryReadingCollectionTitle(String language) {
    return switch (language) {
      'id' => 'Koleksi bacaan',
      'en' => 'Reading collection',
      'zh' => '阅读收藏',
      'ja' => '読書コレクション',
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
      _ => 'Juz Amma · $percent% · $detail',
    };
  }

  static String getJuzAmmaLibraryCollapseHint(String language) {
    return switch (language) {
      'id' => 'Ciutkan program hafalan',
      'en' => 'Collapse memorization program',
      'zh' => '收起背诵计划',
      'ja' => '暗誦プログラムを折りたたむ',
      _ => 'Collapse memorization program',
    };
  }

  static String getJuzAmmaLibraryExpandHint(String language) {
    return switch (language) {
      'id' => 'Buka program hafalan',
      'en' => 'Expand memorization program',
      'zh' => '展开背诵计划',
      'ja' => '暗誦プログラムを展開',
      _ => 'Expand memorization program',
    };
  }

  static String getFridaySetoranBannerTitle(String language) {
    return switch (language) {
      'id' => 'Hari Jumat — waktunya setoran',
      'en' => 'Friday — time for setoran',
      'zh' => '周五 — 复习时间',
      'ja' => '金曜 — セットランの日',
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
      _ => '$pending items pending setoran this week.',
    };
  }

  static String getFridaySetoranScreenTitle(String language) {
    return switch (language) {
      'id' => 'Setoran Jumat',
      'en' => 'Friday setoran',
      'zh' => '周五复习',
      'ja' => '金曜セットラン',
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
      _ => 'Review this week\'s units. Mark done after self-practice.',
    };
  }

  static String getFridaySetoranDone(String language) {
    return switch (language) {
      'id' => 'Sudah disetor',
      'en' => 'Setoran done',
      'zh' => '已复习',
      'ja' => 'セットラン済み',
      _ => 'Setoran done',
    };
  }

  static String getFridaySetoranMarkDone(String language) {
    return switch (language) {
      'id' => 'Tandai sudah disetor',
      'en' => 'Mark setoran done',
      'zh' => '标记已复习',
      'ja' => 'セットラン済みにする',
      _ => 'Mark setoran done',
    };
  }

  static String getFridaySetoranUnmark(String language) {
    return switch (language) {
      'id' => 'Batalkan tanda setoran',
      'en' => 'Undo setoran mark',
      'zh' => '取消复习标记',
      'ja' => 'マークを取り消す',
      _ => 'Undo setoran mark',
    };
  }

  static String getSetoranSessionTitle(String language) {
    return switch (language) {
      'id' => 'Mode setoran',
      'en' => 'Setoran mode',
      'zh' => '复习模式',
      'ja' => 'セットランモード',
      _ => 'Setoran mode',
    };
  }

  static String getSetoranHideText(String language) {
    return switch (language) {
      'id' => 'Sembunyikan teks',
      'en' => 'Hide text',
      'zh' => '隐藏文字',
      'ja' => '文字を隠す',
      _ => 'Hide text',
    };
  }

  static String getSetoranShowText(String language) {
    return switch (language) {
      'id' => 'Tampilkan teks',
      'en' => 'Show text',
      'zh' => '显示文字',
      'ja' => '文字を表示',
      _ => 'Show text',
    };
  }

  static String getSetoranPlayAyah(String language) {
    return switch (language) {
      'id' => 'Putar audio ayat',
      'en' => 'Play ayah audio',
      'zh' => '播放经文音频',
      'ja' => '音節を再生',
      _ => 'Play ayah audio',
    };
  }

  static String getSetoranNextAyah(String language) {
    return switch (language) {
      'id' => 'Ayat berikutnya',
      'en' => 'Next ayah',
      'zh' => '下一节',
      'ja' => '次の節',
      _ => 'Next ayah',
    };
  }

  static String getSetoranPrevAyah(String language) {
    return switch (language) {
      'id' => 'Ayat sebelumnya',
      'en' => 'Previous ayah',
      'zh' => '上一节',
      'ja' => '前の節',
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
      _ => 'Or mark manually when offline',
    };
  }

  static String getSetoranRecordingActiveHint(String language) {
    return switch (language) {
      'id' => 'Sedang merekam — ketuk Stop rekam saat selesai',
      'en' => 'Recording — tap Stop when finished',
      'zh' => '正在录音 — 完成后点停止',
      'ja' => '録音中 — 終わったら停止をタップ',
      _ => 'Recording — tap Stop when finished',
    };
  }

  static String getSetoranRecordingSavedThenCheck(String language) {
    return switch (language) {
      'id' => 'Rekaman tersimpan — putar ulang atau ketuk Cek bacaan',
      'en' => 'Recording saved — replay or tap Check recitation',
      'zh' => '录音已保存 — 回放或点核对诵读',
      'ja' => '録音を保存 — 再生するか読みチェックをタップ',
      _ => 'Recording saved — replay or check recitation',
    };
  }

  static String getSetoranCheckRecitation(String language) {
    return switch (language) {
      'id' => 'Cek bacaan',
      'en' => 'Check recitation',
      'zh' => '核对诵读',
      'ja' => '読みをチェック',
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
      _ => 'Recite now — bold if correct, red if wrong',
    };
  }

  static String getSetoranFinishCheck(String language) {
    return switch (language) {
      'id' => 'Selesai cek',
      'en' => 'Finish check',
      'zh' => '完成核对',
      'ja' => 'チェック完了',
      _ => 'Finish check',
    };
  }

  static String formatSetoranHeardTranscript(String language, String text) {
    return switch (language) {
      'id' => 'Terdeteksi: $text',
      'en' => 'Heard: $text',
      'zh' => '识别到：$text',
      'ja' => '認識：$text',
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
      _ => 'Heard recording? Tap Check recitation and recite again',
    };
  }

  static String getSetoranSpeechChecking(String language) {
    return switch (language) {
      'id' => 'Memeriksa bacaan...',
      'en' => 'Checking recitation...',
      'zh' => '正在核对诵读...',
      'ja' => '読みを確認中...',
      _ => 'Checking recitation...',
    };
  }

  static String getSetoranSpeechCorrect(String language) {
    return switch (language) {
      'id' => 'Bacaan cocok — ayat menjadi jelas',
      'en' => 'Recitation matched — ayah revealed',
      'zh' => '诵读匹配 — 经文已显示',
      'ja' => '一致 — 節を表示しました',
      _ => 'Recitation matched — ayah revealed',
    };
  }

  static String getSetoranSpeechRetry(String language) {
    return switch (language) {
      'id' => 'Bacaan belum cocok — coba ulang',
      'en' => 'Recitation did not match — try again',
      'zh' => '诵读未匹配 — 请重试',
      'ja' => '一致しません — やり直してください',
      _ => 'Recitation did not match — try again',
    };
  }

  static String getSetoranSpeechUncertain(String language) {
    return switch (language) {
      'id' => 'Suara tidak jelas — tandai manual atau rekam ulang',
      'en' => 'Could not hear clearly — mark manually or record again',
      'zh' => '听不清楚 — 请手动标记或重新录音',
      'ja' => '聞き取れません — 手動で判定するか再録音してください',
      _ => 'Could not hear clearly — mark manually or record again',
    };
  }

  static String getSetoranSpeechUnavailable(String language) {
    return switch (language) {
      'id' => 'Pengenalan suara tidak tersedia — gunakan tandai manual',
      'en' => 'Speech recognition unavailable — use manual marking',
      'zh' => '语音识别不可用 — 请手动标记',
      'ja' => '音声認識が使えません — 手動で判定してください',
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
      _ => 'Open voice settings',
    };
  }

  static String getSetoranArabicVoiceRecheck(String language) {
    return switch (language) {
      'id' => 'Cek lagi',
      'en' => 'Check again',
      'zh' => '重新检测',
      'ja' => '再確認',
      _ => 'Check again',
    };
  }

  static String getSetoranArabicVoiceReady(String language, String locale) {
    return switch (language) {
      'id' => 'Suara Arab siap ($locale) — Cek bacaan bisa dipakai',
      'en' => 'Arabic voice ready ($locale) — you can check recitation',
      'zh' => '阿拉伯语语音已就绪（$locale）— 可以核对诵读',
      'ja' => 'アラビア語音声の準備完了（$locale）',
      _ => 'Arabic voice ready ($locale)',
    };
  }

  static String getSetoranArabicVoiceRecheckOk(String language, String locale) {
    return switch (language) {
      'id' => 'Terdeteksi: $locale — silakan Cek bacaan',
      'en' => 'Detected: $locale — tap Check recitation',
      'zh' => '已检测到：$locale — 请点核对诵读',
      'ja' => '検出：$locale — 読みチェックをタップ',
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
      _ => 'Arabic voice not detected yet',
    };
  }

  static String getSetoranArabicVoiceBlockedTitle(String language) {
    return switch (language) {
      'id' => 'Suara Arab belum siap',
      'en' => 'Arabic voice not ready',
      'zh' => '阿拉伯语语音未就绪',
      'ja' => 'アラビア語音声が未設定',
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
      _ => 'Add Arabic voice input first, or mark manually.',
    };
  }

  static String getSetoranArabicVoiceShowSteps(String language) {
    return switch (language) {
      'id' => 'Lihat langkah',
      'en' => 'See steps',
      'zh' => '查看步骤',
      'ja' => '手順を見る',
      _ => 'See steps',
    };
  }

  static String getSetoranTajwidClean(String language) {
    return switch (language) {
      'id' => 'Tajwid: tidak ada catatan khusus',
      'en' => 'Tajweed: no specific notes',
      'zh' => '塔吉维德：无特别说明',
      'ja' => 'タジウィード：特記事項なし',
      _ => 'Tajweed: no specific notes',
    };
  }

  static String formatSetoranTajwidIssueCount(String language, int count) {
    return switch (language) {
      'id' => '$count catatan tajwid — ketuk untuk detail',
      'en' => '$count tajweed notes — tap for details',
      'zh' => '$count 条塔吉维德说明 — 点击查看',
      'ja' => 'タジウィードの注意 $count 件 — タップで詳細',
      _ => '$count tajweed notes — tap for details',
    };
  }

  static String getSetoranTajwidPerWord(String language) {
    return switch (language) {
      'id' => 'Per kata',
      'en' => 'Per word',
      'zh' => '逐词',
      'ja' => '単語ごと',
      _ => 'Per word',
    };
  }

  static String getSetoranTajwidLaamShams(String language) {
    return switch (language) {
      'id' => 'Lam Syamsiyah',
      'en' => 'Lam shamsiyah',
      'zh' => '太阳 Lam',
      'ja' => '太陽のラーム',
      _ => 'Lam shamsiyah',
    };
  }

  static String getSetoranTajwidGhunnah(String language) {
    return switch (language) {
      'id' => 'Ghunnah',
      'en' => 'Ghunnah',
      'zh' => '鼻音',
      'ja' => 'グンナ',
      _ => 'Ghunnah',
    };
  }

  static String getSetoranTajwidMajor(String language) {
    return switch (language) {
      'id' => 'Utama',
      'en' => 'Major',
      'zh' => '主要',
      'ja' => '重要',
      _ => 'Major',
    };
  }

  static String getSetoranTajwidMinor(String language) {
    return switch (language) {
      'id' => 'Ringan',
      'en' => 'Minor',
      'zh' => '次要',
      'ja' => '軽微',
      _ => 'Minor',
    };
  }

  static String getSetoranTajwidExpected(String language) {
    return switch (language) {
      'id' => 'Diharapkan',
      'en' => 'Expected',
      'zh' => '期望',
      'ja' => '期待',
      _ => 'Expected',
    };
  }

  static String getSetoranTajwidHeard(String language) {
    return switch (language) {
      'id' => 'Terdengar',
      'en' => 'Heard',
      'zh' => '听到',
      'ja' => '認識',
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
      _ => 'Recitation may be too fast for madd lazim.',
    };
  }

  static String getSurahHeaderQulPreviewBadge(String language) {
    return switch (language) {
      'id' => 'Mockup QUL',
      'en' => 'QUL preview',
      'zh' => 'QUL 预览',
      'ja' => 'QULプレビュー',
      _ => 'QUL preview',
    };
  }

  static String getSurahHeaderAboutSurah(String language) {
    return switch (language) {
      'id' => 'Tentang surat',
      'en' => 'About this surah',
      'zh' => '关于此章',
      'ja' => 'このスーラについて',
      _ => 'About this surah',
    };
  }

  static String getSurahHeaderLangEnglish(String language) {
    return switch (language) {
      'id' => 'Bahasa Inggris',
      'en' => 'English',
      'zh' => '英语',
      'ja' => '英語',
      _ => 'English',
    };
  }

  static String getSurahHeaderLangUrdu(String language) {
    return switch (language) {
      'id' => 'Bahasa Urdu',
      'en' => 'Urdu',
      'zh' => '乌尔都语',
      'ja' => 'ウルドゥー語',
      _ => 'Urdu',
    };
  }

  static String getSurahHeaderLangIndonesian(String language) {
    return switch (language) {
      'id' => 'Bahasa Indonesia',
      'en' => 'Indonesian',
      'zh' => '印尼语',
      'ja' => 'インドネシア語',
      _ => 'Indonesian',
    };
  }

  static String getSurahHeaderQulInfoError(String language) {
    return switch (language) {
      'id' => 'Gagal memuat info surat QUL.',
      'en' => 'Could not load QUL surah info.',
      'zh' => '无法加载 QUL 章节信息。',
      'ja' => 'QULのスーラ情報を読み込めませんでした。',
      _ => 'Could not load QUL surah info.',
    };
  }

  static String getSurahHeaderQulInfoMissing(String language) {
    return switch (language) {
      'id' => 'Info surat belum tersedia untuk surat ini.',
      'en' => 'Surah info not available for this surah.',
      'zh' => '此章信息不可用。',
      'ja' => 'このスーラの情報はありません。',
      _ => 'Surah info not available.',
    };
  }

  static String getSurahMetaMeccan(String language) {
    return switch (language) {
      'id' => 'Makkiyah',
      'en' => 'Meccan',
      'zh' => '麦加章',
      'ja' => 'マッカ',
      _ => 'Meccan',
    };
  }

  static String getSurahMetaMedinan(String language) {
    return switch (language) {
      'id' => 'Madaniyah',
      'en' => 'Medinan',
      'zh' => '麦地那章',
      'ja' => 'マディーナ',
      _ => 'Medinan',
    };
  }

  static String formatSurahVerseCount(String language, int count) {
    return switch (language) {
      'id' => '$count ayat',
      'en' => '$count verses',
      'zh' => '$count 节',
      'ja' => '$count 節',
      _ => '$count verses',
    };
  }

  static String getSetoranSummaryTitle(String language) {
    return switch (language) {
      'id' => 'Ringkasan setoran',
      'en' => 'Recitation summary',
      'zh' => '诵读总结',
      'ja' => 'セットラン要約',
      _ => 'Recitation summary',
    };
  }

  static String getSetoranSummaryReady(String language) {
    return switch (language) {
      'id' => 'Siap disetor',
      'en' => 'Ready to submit',
      'zh' => '可以提交',
      'ja' => '提出可能',
      _ => 'Ready to submit',
    };
  }

  static String getSetoranSummaryNeedsWork(String language) {
    return switch (language) {
      'id' => 'Perlu perbaikan',
      'en' => 'Needs improvement',
      'zh' => '需要改进',
      'ja' => '要改善',
      _ => 'Needs improvement',
    };
  }

  static String getSetoranSummaryAyahProgress(String language) {
    return switch (language) {
      'id' => 'Ayat selesai',
      'en' => 'Ayahs done',
      'zh' => '已完成经文',
      'ja' => '完了した節',
      _ => 'Ayahs done',
    };
  }

  static String getSetoranSummaryTextScore(String language) {
    return switch (language) {
      'id' => 'Teks',
      'en' => 'Text',
      'zh' => '文本',
      'ja' => 'テキスト',
      _ => 'Text',
    };
  }

  static String getSetoranSummaryTajwidScore(String language) {
    return switch (language) {
      'id' => 'Tajwid',
      'en' => 'Tajweed',
      'zh' => '塔吉维德',
      'ja' => 'タジウィード',
      _ => 'Tajweed',
    };
  }

  static String getSetoranSummaryMainNotes(String language) {
    return switch (language) {
      'id' => 'Catatan tajwid utama',
      'en' => 'Main tajweed notes',
      'zh' => '主要塔吉维德说明',
      'ja' => '主なタジウィードの注意',
      _ => 'Main tajweed notes',
    };
  }

  static String getSetoranSummaryRetryAyahs(String language) {
    return switch (language) {
      'id' => 'Ayat perlu diulang',
      'en' => 'Ayahs to retry',
      'zh' => '需重试的经文',
      'ja' => 'やり直す節',
      _ => 'Ayahs to retry',
    };
  }

  static String formatSetoranSummaryErrorCount(String language, int count) {
    return switch (language) {
      'id' => '$count ayat belum benar — gunakan Coba lagi',
      'en' => '$count ayah(s) not correct — use Try again',
      'zh' => '$count 节尚未正确 — 请重试',
      'ja' => '未達成の節 $count — もう一度お試しください',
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
      _ => 'You may mark done or retry weaker ayahs.',
    };
  }

  static String getSetoranSummaryTryAgain(String language) {
    return switch (language) {
      'id' => 'Coba lagi',
      'en' => 'Try again',
      'zh' => '再试',
      'ja' => 'もう一度',
      _ => 'Try again',
    };
  }

  static String getSetoranSummaryOpen(String language) {
    return switch (language) {
      'id' => 'Lihat ringkasan',
      'en' => 'View summary',
      'zh' => '查看总结',
      'ja' => '要約を見る',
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
      _ => 'Completed $done of $total ayahs.',
    };
  }

  static String formatSetoranSummaryAyahLabel(String language, int ayahNo) {
    return switch (language) {
      'id' => 'Ayat $ayahNo',
      'en' => 'Ayah $ayahNo',
      'zh' => '第 $ayahNo 节',
      'ja' => '第 $ayahNo 節',
      _ => 'Ayah $ayahNo',
    };
  }

  static String getSetoranTajwidScoreLabel(String language) {
    return switch (language) {
      'id' => 'Skor tajwid:',
      'en' => 'Tajweed score:',
      'zh' => '塔吉维德得分：',
      'ja' => 'タジウィードスコア：',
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
      _ => 'Not recognized as Arabic',
    };
  }

  static String getSetoranRecordingEmpty(String language) {
    return switch (language) {
      'id' => 'Rekaman kosong — coba rekam lagi lebih dekat ke mic',
      'en' => 'Recording is empty — try again closer to the mic',
      'zh' => '录音为空 — 请靠近麦克风重试',
      'ja' => '録音が空です — マイクに近づけて再試行してください',
      _ => 'Recording is empty — try again',
    };
  }

  static String getSetoranPlaybackFailed(String language) {
    return switch (language) {
      'id' => 'Gagal memutar rekaman — coba rekam ulang',
      'en' => 'Could not play recording — try recording again',
      'zh' => '无法播放录音 — 请重新录制',
      'ja' => '再生できません — 再録音してください',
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
      _ => 'Please record again, then play',
    };
  }

  static String getSetoranAyahCorrect(String language) {
    return switch (language) {
      'id' => 'Sudah benar',
      'en' => 'Correct',
      'zh' => '读对了',
      'ja' => '正しい',
      _ => 'Correct',
    };
  }

  static String getSetoranAyahRetry(String language) {
    return switch (language) {
      'id' => 'Perlu ulang',
      'en' => 'Try again',
      'zh' => '需要重读',
      'ja' => 'やり直す',
      _ => 'Try again',
    };
  }

  static String getSetoranAyahReset(String language) {
    return switch (language) {
      'id' => 'Ulangi ayat',
      'en' => 'Retry ayah',
      'zh' => '重读本节',
      'ja' => '再読',
      _ => 'Retry ayah',
    };
  }

  static String getSetoranRecordAyah(String language) {
    return switch (language) {
      'id' => 'Rekam bacaan',
      'en' => 'Record recitation',
      'zh' => '录音诵读',
      'ja' => '録音する',
      _ => 'Record recitation',
    };
  }

  static String getSetoranStopRecording(String language) {
    return switch (language) {
      'id' => 'Stop rekam',
      'en' => 'Stop recording',
      'zh' => '停止录音',
      'ja' => '録音停止',
      _ => 'Stop recording',
    };
  }

  static String getSetoranPlayRecording(String language) {
    return switch (language) {
      'id' => 'Putar rekaman',
      'en' => 'Play recording',
      'zh' => '播放录音',
      'ja' => '録音を再生',
      _ => 'Play recording',
    };
  }

  static String getSetoranStopPlayback(String language) {
    return switch (language) {
      'id' => 'Stop putar',
      'en' => 'Stop playback',
      'zh' => '停止播放',
      'ja' => '再生停止',
      _ => 'Stop playback',
    };
  }

  static String getSetoranRecordingSaved(String language) {
    return switch (language) {
      'id' => 'Rekaman tersimpan',
      'en' => 'Recording saved',
      'zh' => '录音已保存',
      'ja' => '録音を保存しました',
      _ => 'Recording saved',
    };
  }

  static String getSetoranMicPermissionDenied(String language) {
    return switch (language) {
      'id' => 'Izin mikrofon ditolak — aktifkan di pengaturan perangkat',
      'en' => 'Microphone permission denied — enable it in device settings',
      'zh' => '麦克风权限被拒绝 — 请在设备设置中开启',
      'ja' => 'マイクの許可がありません — 設定で有効にしてください',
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
      _ => 'Revealed: $done / $total ayahs.',
    };
  }

  static String getJuzAmmaMemorizedLabel(String language) {
    return switch (language) {
      'id' => 'Ayat dihafal',
      'en' => 'Ayahs memorized',
      'zh' => '已背经文',
      'ja' => '暗誦した節',
      _ => 'Ayahs memorized',
    };
  }

  static String getJuzAmmaMarkMemorized(String language) {
    return switch (language) {
      'id' => 'Tandai dihafal',
      'en' => 'Mark memorized',
      'zh' => '标记已背',
      'ja' => '暗誦済みにする',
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
      _ => 'Q. $ref',
    };
  }

  static String getAsmaEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada entri Asmaul Husna.',
      'en' => 'No Names of Allah entries yet.',
      'zh' => '尚无真主美名条目。',
      'ja' => 'アッラーの美名の項目がありません。',
      _ => 'No Names of Allah entries yet.',
    };
  }

  static String getDuaProphetName(String key, String language) {
    return switch (key) {
      'adam' => switch (language) {
          'id' => 'Nabi Adam',
          'zh' => '先知阿丹',
          'ja' => 'アダム',
          _ => 'Prophet Adam',
        },
      'nuh' => switch (language) {
          'id' => 'Nabi Nuh',
          'zh' => '先知努哈',
          'ja' => 'ヌーフ',
          _ => 'Prophet Nuh',
        },
      'hud' => switch (language) {
          'id' => 'Nabi Hud',
          'zh' => '先知呼德',
          'ja' => 'フード',
          _ => 'Prophet Hud',
        },
      'ibrahim' => switch (language) {
          'id' => 'Nabi Ibrahim',
          'zh' => '先知易卜拉欣',
          'ja' => 'イブラーヒーム',
          _ => 'Prophet Ibrahim',
        },
      'lut' => switch (language) {
          'id' => 'Nabi Lut',
          'zh' => '先知鲁特',
          'ja' => 'ルート',
          _ => 'Prophet Lut',
        },
      'yusuf' => switch (language) {
          'id' => 'Nabi Yusuf',
          'zh' => '先知优素福',
          'ja' => 'ユースフ',
          _ => 'Prophet Yusuf',
        },
      'ayyub' => switch (language) {
          'id' => 'Nabi Ayyub',
          'zh' => '先知艾优卜',
          'ja' => 'アイユーブ',
          _ => 'Prophet Ayyub',
        },
      'syuaib' => switch (language) {
          'id' => 'Nabi Syu\'aib',
          'zh' => '先知舒阿卜',
          'ja' => 'シュアイブ',
          _ => 'Prophet Shu\'ayb',
        },
      'musa' => switch (language) {
          'id' => 'Nabi Musa',
          'zh' => '先知穆萨',
          'ja' => 'ムーサー',
          _ => 'Prophet Musa',
        },
      'sulaiman' => switch (language) {
          'id' => 'Nabi Sulaiman',
          'zh' => '先知苏莱曼',
          'ja' => 'スライマーン',
          _ => 'Prophet Sulaiman',
        },
      'yunus' => switch (language) {
          'id' => 'Nabi Yunus',
          'zh' => '先知优努斯',
          'ja' => 'ユーヌス',
          _ => 'Prophet Yunus',
        },
      'zakaria' => switch (language) {
          'id' => 'Nabi Zakaria',
          'zh' => '先知宰凯里雅',
          'ja' => 'ザカリーヤー',
          _ => 'Prophet Zakariyya',
        },
      'isa' => switch (language) {
          'id' => 'Nabi Isa',
          'zh' => '先知尔萨',
          'ja' => 'イーサー',
          _ => 'Prophet Isa',
        },
      'muhammad' => switch (language) {
          'id' => 'Nabi Muhammad',
          'zh' => '先知穆罕默德',
          'ja' => 'ムハンマド',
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
      _ => '$count prayers',
    };
  }

  static String formatDuaAyahRef(int surah, int from, int to, String language) {
    final range = from == to ? '$from' : '$from-$to';
    return switch (language) {
      'id' => 'QS $surah:$range',
      'zh' => '第$surah章 $range节',
      'ja' => '第$surah章 $range節',
      _ => 'Surah $surah:$range',
    };
  }

  static String getDuaOpenInReader(String language) {
    return switch (language) {
      'id' => 'Buka di Reader',
      'en' => 'Open in Reader',
      'zh' => '在阅读器中打开',
      'ja' => 'リーダーで開く',
      _ => 'Open in Reader',
    };
  }

  static String getExploreChooseAyah(String language) {
    return switch (language) {
      'id' => 'Pilih ayat',
      'en' => 'Choose ayah',
      'zh' => '选择经文',
      'ja' => '节を選ぶ',
      _ => 'Choose ayah',
    };
  }

  static String getDuaLoadError(String language) {
    return switch (language) {
      'id' => 'Katalog doa tidak dapat dimuat.',
      'en' => 'Could not load the dua catalog.',
      'zh' => '无法加载祈祷目录。',
      'ja' => '祈りの目録を読み込めませんでした。',
      _ => 'Could not load the dua catalog.',
    };
  }

  static String getDuaEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada doa dalam kategori ini.',
      'en' => 'No duas in this category yet.',
      'zh' => '此类别暂无祈祷。',
      'ja' => 'このカテゴリにはまだ祈りがありません。',
      _ => 'No duas in this category yet.',
    };
  }

  static String getDuaVerseUnavailable(String language) {
    return switch (language) {
      'id' => 'Teks ayat tidak tersedia.',
      'en' => 'Verse text is unavailable.',
      'zh' => '节文不可用。',
      'ja' => '節のテキストを利用できません。',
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
        _ => 'Surah $firstSurahName',
      };
    }
    return switch (language) {
      'id' => 'Surah $firstSurahName — Surah $last',
      'zh' => '苏拉 $firstSurahName — $last',
      'ja' => 'スーラ $firstSurahName — $last',
      _ => 'Surah $firstSurahName — Surah $last',
    };
  }

  static String getMushafGestureHint(String language) {
    return switch (language) {
      'id' => 'Ketuk ayat untuk putar. Tahan untuk arti & penanda.',
      'en' => 'Tap a verse to play. Long-press for meaning & bookmark.',
      'zh' => '点按播放经文。长按查看释义与书签。',
      'ja' => 'タップで再生。長押しで意味とブックマーク。',
      _ => 'Tap a verse to play. Long-press for meaning & bookmark.',
    };
  }

  static String supportTooltip(String language) {
    return switch (language) {
      'id' => 'Dukung aplikasi',
      'en' => 'Support the app',
      'zh' => '支持应用',
      'ja' => 'アプリを支援',
      _ => 'Support the app',
    };
  }

  static String supportSettingsTitle(String language) {
    return switch (language) {
      'id' => 'Dukung aplikasi ini',
      'en' => 'Support this app',
      'zh' => '支持这个应用',
      'ja' => 'このアプリを支援',
      _ => 'Support this app',
    };
  }

  static String supportSettingsSubtitle(String language) {
    return switch (language) {
      'id' => 'Lewat Google Play, untuk pengembangan dan perawatan',
      'en' => 'Through Google Play, for development and upkeep',
      'zh' => '通过 Google Play，用于开发和维护',
      'ja' => 'Google Play 経由。開発と維持のため',
      _ => 'Through Google Play, for development and upkeep',
    };
  }

  static String supportSheetTitle(String language) {
    return switch (language) {
      'id' => 'Dukung Quran Offline',
      'en' => 'Support Quran Offline',
      'zh' => '支持 Quran Offline',
      'ja' => 'Quran Offline を支援',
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
          _ => 'A cup of coffee',
        },
      'support_50k' => switch (language) {
          'id' => 'Dukung penuh',
          'en' => 'Full support',
          'zh' => '全力支持',
          'ja' => 'フルサポート',
          _ => 'Full support',
        },
      _ => switch (language) {
          'id' => 'Makan siang',
          'en' => 'Lunch',
          'zh' => '一顿午餐',
          'ja' => 'ランチ',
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
      _ => 'Payment is processing',
    };
  }

  static String supportUnavailable(String language) {
    return switch (language) {
      'id' => 'Belum tersedia di perangkat ini',
      'en' => 'Not available on this device yet',
      'zh' => '此设备上暂不可用',
      'ja' => 'この端末ではまだ利用できません',
      _ => 'Not available on this device yet',
    };
  }

  static String supportPurchaseError(String language) {
    return switch (language) {
      'id' => 'Pembayaran tidak selesai',
      'en' => 'Payment did not finish',
      'zh' => '付款未完成',
      'ja' => '支払いが完了しませんでした',
      _ => 'Payment did not finish',
    };
  }

  static String supportThanksTitle(String language) {
    return switch (language) {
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
      _ => 'Close',
    };
  }

  static String supportAlhamdulillah(String language) {
    return switch (language) {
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
          _ => 'Khatam, all 30 juz',
        },
      ReadingMilestoneKind.ten || ReadingMilestoneKind.twenty => switch (
            language) {
          'id' => '${milestone.completedJuz} juz selesai dibaca',
          'en' => '${milestone.completedJuz} juz read',
          'zh' => '已读完${milestone.completedJuz}卷',
          'ja' => '${milestone.completedJuz}ジュズを読み終えました',
          _ => '${milestone.completedJuz} juz read',
        },
      ReadingMilestoneKind.juz => switch (language) {
          'id' => 'Juz ${milestone.juzNumber} selesai dibaca',
          'en' => 'Juz ${milestone.juzNumber} finished',
          'zh' => '第${milestone.juzNumber}卷已读完',
          'ja' => '第${milestone.juzNumber}ジュズを読み終えました',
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
      _ => 'Support',
    };
  }

  static String getMushafAudioHint(String language) {
    return switch (language) {
      'id' => 'Unduh audio untuk putar offline.',
      'en' => 'Download audio for offline playback.',
      'zh' => '下载音频以离线播放。',
      'ja' => 'オフライン再生用に音声をダウンロード。',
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
      _ => 'Home',
    };
  }

  static String _getRead(String language) {
    return switch (language) {
      'id' => 'Baca',
      'en' => 'Read',
      'zh' => '阅读',
      'ja' => '読む',
      _ => 'Read',
    };
  }

  static String _getHafalan(String language) {
    return switch (language) {
      'id' => 'Hafalan',
      'en' => 'Memorize',
      'zh' => '背诵',
      'ja' => '暗誦',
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
      _ => 'Search',
    };
  }

  static String _getBookmarks(String language) {
    return switch (language) {
      'id' => 'Penanda',
      'en' => 'Bookmarks',
      'zh' => '书签',
      'ja' => 'ブックマーク',
      _ => 'Bookmarks',
    };
  }

  static String _getSettings(String language) {
    return switch (language) {
      'id' => 'Pengaturan',
      'en' => 'Settings',
      'zh' => '设置',
      'ja' => '設定',
      _ => 'Settings',
    };
  }

  static String _getSurah(String language) {
    return 'Surah';
  }

  static String _getJuz(String language) {
    return 'Juz';
  }

  static String _getMushaf(String language) {
    return 'Mushaf';
  }

  static String _getPage(String language) {
    return switch (language) {
      'id' => 'Halaman',
      'en' => 'Page',
      'zh' => '页',
      'ja' => 'ページ',
      _ => 'Page',
    };
  }

  static String _getSettingsSubtitle(String language) {
    return switch (language) {
      'id' => 'Preferensi & tampilan',
      'en' => 'Preferences & display',
      'zh' => '偏好和显示',
      'ja' => '設定と表示',
      _ => 'Preferences & display',
    };
  }

  static String _getAboutSubtitle(String language) {
    return switch (language) {
      'id' => 'Versi, dukungan & legal',
      'en' => 'Version, support & legal',
      'zh' => '版本、支持与条款',
      'ja' => 'バージョン・サポート・法的情報',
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
      _ => 'Surah, juz, or mushaf — choose how you read',
    };
  }

  static String _getReadTitle(String language) {
    return switch (language) {
      'id' => 'Al-Qur\'an',
      'en' => 'Al-Qur\'an',
      'zh' => '古兰经',
      'ja' => 'アル・クルアーン',
      _ => 'Al-Qur\'an',
    };
  }

  static String getHomeActivityTitle(String language) {
    return switch (language) {
      'id' => 'Aktivitas kamu',
      'en' => 'Your activity',
      'zh' => '您的活动',
      'ja' => 'あなたの活動',
      _ => 'Your activity',
    };
  }

  static String getHomeViewAllInLibrary(String language) {
    return switch (language) {
      'id' => 'Lihat semua di Koleksi',
      'en' => 'View all in Library',
      'zh' => '在收藏中查看全部',
      'ja' => 'ライブラリですべて表示',
      _ => 'View all in Library',
    };
  }

  static String getHomeActivityEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada penanda, catatan, atau sorotan.',
      'en' => 'No bookmarks, notes, or highlights yet.',
      'zh' => '尚无书签、笔记或高亮。',
      'ja' => 'ブックマーク、メモ、ハイライトはまだありません。',
      _ => 'No bookmarks, notes, or highlights yet.',
    };
  }

  static String getHomeHafalanPlaceholder(String language) {
    return switch (language) {
      'id' => 'Program hafalan Juz Amma akan hadir di sini.',
      'en' => 'Juz Amma memorization will appear here.',
      'zh' => '朱兹阿迈背诵计划将在此显示。',
      'ja' => 'ジュズ・アンマーの暗誦プログラムはここに表示されます。',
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
      _ => 'Eve of $name',
    };
  }

  static String getWeeklyReminderNotifTitleNotRead(String language) {
    return switch (language) {
      'id' => 'Sudah baca Qur\'an minggu ini?',
      'en' => 'Have you read the Qur\'an this week?',
      'zh' => '本周读过古兰经了吗？',
      'ja' => '今週クルアーンを読みましたか？',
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
      _ => 'Take a moment this afternoon — continue from where you left off.',
    };
  }

  static String getWeeklyReminderNotifTitleRead(String language) {
    return switch (language) {
      'id' => 'Alhamdulillah, sudah membaca minggu ini',
      'en' => 'Alhamdulillah — you\'ve read this week',
      'zh' => 'Alhamdulillah — 本周已阅读',
      'ja' => 'Alhamdulillah — 今週は読みました',
      _ => 'Alhamdulillah — you\'ve read this week',
    };
  }

  static String getWeeklyReminderNotifBodyRead(String language) {
    return switch (language) {
      'id' => 'Hari Jumat — renungan Al-Kahfi menanti di Beranda.',
      'en' => 'Friday — Al-Kahf reflection awaits on Home.',
      'zh' => '周五 — 首页有洞穴章默想等你。',
      'ja' => '金曜日 — ホームでカーフの黙想が待っています。',
      _ => 'Friday — Al-Kahf reflection awaits on Home.',
    };
  }

  static String getWeeklyReminderChannelName(String language) {
    return switch (language) {
      'id' => 'Pengingat baca mingguan',
      'en' => 'Weekly reading reminders',
      'zh' => '每周阅读提醒',
      'ja' => '週間読書リマインダー',
      _ => 'Weekly reading reminders',
    };
  }

  static String getHomeContinueCta(String language) {
    return switch (language) {
      'id' => 'Lanjutkan membaca',
      'en' => 'Continue reading',
      'zh' => '继续阅读',
      'ja' => '読み続ける',
      _ => 'Continue reading',
    };
  }

  static String getHomeContinuePill(String language) {
    return switch (language) {
      'id' => 'Lanjutkan baca',
      'en' => 'Continue',
      'zh' => '继续阅读',
      'ja' => '続きを読む',
      _ => 'Continue',
    };
  }

  static String getHomeContinueButton(String language) {
    return switch (language) {
      'id' => 'Lanjutkan',
      'en' => 'Continue',
      'zh' => '继续',
      'ja' => '続ける',
      _ => 'Continue',
    };
  }

  static String getHomeStartPill(String language) {
    return switch (language) {
      'id' => 'Mulai baca',
      'en' => 'Start reading',
      'zh' => '开始阅读',
      'ja' => '読み始める',
      _ => 'Start reading',
    };
  }

  static String getHomeStartButton(String language) {
    return switch (language) {
      'id' => 'Mulai',
      'en' => 'Start',
      'zh' => '开始',
      'ja' => '始める',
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
          _ => 'Surah progress',
        },
      'juz' => switch (language) {
          'id' => 'Progress juz',
          'en' => 'Juz progress',
          'zh' => '卷进度',
          'ja' => 'ジュズの進捗',
          _ => 'Juz progress',
        },
      'page' => switch (language) {
          'id' => 'Progress mushaf',
          'en' => 'Mushaf progress',
          'zh' => '穆沙夫进度',
          'ja' => 'ムシャフの進捗',
          _ => 'Mushaf progress',
        },
      _ => switch (language) {
          'id' => 'Progress',
          'en' => 'Progress',
          'zh' => '进度',
          'ja' => '進捗',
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
      'zh' || 'ja' => '/',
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
        _ => 'Juz 30 (Juz Amma)',
      };
    }
    return switch (language) {
      'id' || 'en' => 'Juz $juzNo',
      'zh' => '第 $juzNo 卷',
      'ja' => '第 $juzNo ジュズ',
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
      _ => 'Continue to $target',
    };
  }

  static String getContinueKhatamTitle(String language) {
    return switch (language) {
      'id' => 'Alhamdulillah, khatam Al-Qur\'an',
      'en' => 'Alhamdulillah, you have completed the Qur\'an',
      'zh' => 'Alhamdulillah，你已完成古兰经',
      'ja' => 'Alhamdulillah、クルアーンを読了しました',
      _ => 'Alhamdulillah, you have completed the Qur\'an',
    };
  }

  static String getContinueKhatamNext(String language) {
    return switch (language) {
      'id' => 'Mulai lagi dari Al-Fatihah',
      'en' => 'Start again from Al-Fatihah',
      'zh' => '从 Al-Fatihah 重新开始',
      'ja' => 'Al-Fatihah からやり直す',
      _ => 'Start again from Al-Fatihah',
    };
  }

  static String getContinueCompletedLabel(String language) {
    return switch (language) {
      'id' => 'Selesai',
      'en' => 'Completed',
      'zh' => '已完成',
      'ja' => '読了',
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
          _ => '$percent% of this surah',
        },
      'juz' => switch (language) {
          'id' => '$percent% juz ini',
          'en' => '$percent% of this juz',
          'zh' => '本卷 $percent%',
          'ja' => 'このジュズ $percent%',
          _ => '$percent% of this juz',
        },
      'page' => switch (language) {
          'id' => '$percent% mushaf',
          'en' => '$percent% of mushaf',
          'zh' => '穆沙夫 $percent%',
          'ja' => 'ムシャフ $percent%',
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
      _ => 'Start reading the Qur\'an',
    };
  }

  static String getHomeStartReadingBody(String language) {
    return switch (language) {
      'id' => 'Pilih surah dan mulai perjalanan kamu.',
      'en' => 'Pick a surah and begin your journey.',
      'zh' => '选择章节，开始您的旅程。',
      'ja' => 'スーラを選んで旅を始めましょう。',
      _ => 'Pick a surah and begin your journey.',
    };
  }

  static String getHomeSearchSectionTitle(String language) {
    return switch (language) {
      'id' => 'TEMUKAN DI AL-QUR\'AN',
      'en' => 'FIND IN THE QUR\'AN',
      'zh' => '在古兰经中寻找',
      'ja' => 'クルアーンで探す',
      _ => 'FIND IN THE QUR\'AN',
    };
  }

  static String getHomeSearchPlaceholder(String language) {
    return switch (language) {
      'id' => 'Apa yang sedang kamu rasakan?',
      'en' => 'What are you going through?',
      'zh' => '你正在经历什么？',
      'ja' => '今、どんな気持ちですか？',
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
          _ => 'Patience',
        },
      'syukur' => switch (language) {
          'id' => 'Bersyukur',
          'en' => 'Gratitude',
          'zh' => '感恩',
          'ja' => '感謝',
          _ => 'Gratitude',
        },
      'rezeki' => switch (language) {
          'id' => 'Rezeki',
          'en' => 'Provision',
          'zh' => '给养',
          'ja' => '糧',
          _ => 'Provision',
        },
      'orangtua' => switch (language) {
          'id' => 'Orang tua',
          'en' => 'Parents',
          'zh' => '父母',
          'ja' => '両親',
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
          _ => 'patience',
        },
      'syukur' => switch (language) {
          'id' => 'syukur',
          'en' => 'grateful',
          'zh' => '感恩',
          'ja' => '感謝',
          _ => 'grateful',
        },
      'rezeki' => switch (language) {
          'id' => 'rezeki',
          'en' => 'provision',
          'zh' => '给养',
          'ja' => '糧',
          _ => 'provision',
        },
      'orangtua' => switch (language) {
          'id' => 'orang tua',
          'en' => 'parents',
          'zh' => '父母',
          'ja' => '両親',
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
      _ => "What's new in $featureVersion",
    };
  }

  static String getWhatsNewClose(String language) {
    return switch (language) {
      'id' => 'Tutup',
      'en' => 'Close',
      'zh' => '关闭',
      'ja' => '閉じる',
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
          'Tampilan baru yang lebih bersih: kartu, daftar, dan ikon di seluruh aplikasi',
          'Tahan di mana saja pada kartu ayat untuk menyorot, mencatat, atau menyimpan penanda',
          'Konten tidak lagi tertutup pemutar mini saat tilawah diputar',
        ],
      'zh' => const [
          '全新简洁外观：全应用的卡片、列表和图标焕然一新',
          '长按经文卡片任意位置即可高亮、添加笔记或书签',
          '播放诵读时，内容不再被迷你播放器遮挡',
        ],
      'ja' => const [
          'すっきりした新しいデザイン：アプリ全体のカード、リスト、アイコンを刷新',
          '節カードのどこでも長押しして、ハイライト、メモ、ブックマークを追加',
          '朗誦の再生中も、コンテンツがミニプレーヤーに隠れなくなりました',
        ],
      _ => const [
          'A cleaner new look: cards, lists, and icons across the app',
          'Long-press anywhere on a verse card to highlight, add a note, or bookmark',
          'Content no longer hides behind the mini player while a recitation plays',
        ],
    };
  }


  static String getContinueOpenLastPage(String language) {
    return switch (language) {
      'id' => 'Buka halaman terakhir',
      'en' => 'Open last page',
      'zh' => '打开上次阅读的页面',
      'ja' => '前回のページを開く',
      _ => 'Open last page',
    };
  }

  static String formatContinueStartSurah(String surahName, String language) {
    return switch (language) {
      'id' => 'Mulai $surahName',
      'en' => 'Start $surahName',
      'zh' => '开始阅读 $surahName',
      'ja' => '$surahName を開始',
      _ => 'Start $surahName',
    };
  }

  static String formatContinueStartJuz(int juzNo, String language) {
    return switch (language) {
      'id' => 'Mulai Juz $juzNo',
      'en' => 'Start Juz $juzNo',
      'zh' => '开始第 $juzNo 卷',
      'ja' => 'ジュズ $juzNo を開始',
      _ => 'Start Juz $juzNo',
    };
  }

  static String formatContinueStartPage(int pageNo, String language) {
    return switch (language) {
      'id' => 'Mulai Halaman $pageNo',
      'en' => 'Start page $pageNo',
      'zh' => '开始第 $pageNo 页',
      'ja' => '$pageNo ページを開始',
      _ => 'Start page $pageNo',
    };
  }

  static String getHomeActivitySubtitle(String language) {
    return switch (language) {
      'id' => 'Terbaru dari Koleksi',
      'en' => 'Recent from Library',
      'zh' => '收藏中的最新',
      'ja' => 'ライブラリの最新',
      _ => 'Recent from Library',
    };
  }

  static String getHomeReflectionCta(String language) {
    return switch (language) {
      'id' => 'Buka renungan',
      'en' => 'Open reflection',
      'zh' => '打开默想',
      'ja' => '黙想を開く',
      _ => 'Open reflection',
    };
  }

  static String getHomeRecentSectionTitle(String language) {
    return switch (language) {
      'id' => 'TERBARU',
      'en' => 'RECENT',
      'zh' => '最近',
      'ja' => '最近',
      _ => 'RECENT',
    };
  }

  static String getHomeCollectionSectionTitle(String language) {
    return switch (language) {
      'id' => 'KOLEKSI',
      'en' => 'COLLECTION',
      'zh' => '收藏',
      'ja' => 'コレクション',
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
      _ => 'Open',
    };
  }

  static String getHomeLibraryLink(String language) {
    return switch (language) {
      'id' => 'Koleksi',
      'en' => 'Library',
      'zh' => '收藏',
      'ja' => 'ライブラリ',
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
        _ => 'now',
      };
    }
    if (diff.inHours < 1) {
      final m = diff.inMinutes;
      return switch (language) {
        'id' => '${m}m',
        'zh' => '${m}分钟',
        'ja' => '${m}分',
        _ => '${m}m',
      };
    }
    if (diff.inHours < 24) {
      final h = diff.inHours;
      return switch (language) {
        'id' => '${h}j',
        'zh' => '${h}小时',
        'ja' => '${h}時間',
        _ => '${h}h',
      };
    }
    if (diff.inDays < 7) {
      final d = diff.inDays;
      return switch (language) {
        'id' => '${d}hr',
        'zh' => '${d}天',
        'ja' => '${d}日',
        _ => '${d}d',
      };
    }
    return switch (language) {
      'id' => '${at.day}/${at.month}',
      'en' => '${at.month}/${at.day}',
      'zh' => '${at.month}/${at.day}',
      'ja' => '${at.month}/${at.day}',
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
      _ => '$bookmarks bookmarks',
    };
    final n = switch (language) {
      'id' => '$notes catatan',
      'zh' => '$notes 条笔记',
      'ja' => 'メモ $notes',
      _ => '$notes notes',
    };
    final h = switch (language) {
      'id' => '$highlights sorotan',
      'zh' => '$highlights 处高亮',
      'ja' => 'ハイライト $highlights',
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
      _ => 'Saved for later',
    };
  }

  static String _getBookmarksEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada penanda',
      'en' => 'No bookmarks yet',
      'zh' => '还没有书签',
      'ja' => 'ブックマークがまだありません',
      _ => 'No bookmarks yet',
    };
  }

  static String _getSearchSubtitle(String language) {
    return switch (language) {
      'id' => 'Cari di seluruh Al-Qur\'an',
      'en' => 'Search across the Qur\'an',
      'zh' => '搜索古兰经',
      'ja' => 'コーラン全体を検索',
      _ => 'Search across the Qur\'an',
    };
  }

  static String _getQuickSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari Surah, Juz, atau Halaman...',
      'en' => 'Search Surah, Juz, or Page...',
      'zh' => '搜索章节、卷或页...',
      'ja' => 'スーラ、ジュズ、またはページを検索...',
      _ => 'Search Surah, Juz, or Page...',
    };
  }

  static String _getQuickSearchNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil ditemukan',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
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
          _ => 'No juz matches this filter. Try 1–30 or the $allLabel filter.',
        },
      'page' => switch (language) {
          'id' =>
            'Tidak ada halaman pada filter ini. Coba nomor halaman atau "$allLabel".',
          'en' =>
            'No page matches this filter. Try a page number or $allLabel.',
          'zh' => '此筛选下没有页。请尝试页码或“$allLabel”。',
          'ja' => 'このフィルターに該当するページはありません。ページ番号または「$allLabel」をお試しください。',
          _ => 'No page matches this filter. Try a page number or $allLabel.',
        },
      'ayat' => switch (language) {
          'id' =>
            'Tidak ada ayat pada filter ini. Coba format 2:255, teks Arab ayat, atau filter "$allLabel".',
          'en' =>
            'No verse matches this filter. Try 2:255, Arabic verse text, or $allLabel.',
          'zh' => '此筛选下没有经文。请尝试 2:255、阿拉伯文经文或“$allLabel”。',
          'ja' => 'このフィルターに該当する節はありません。2:255、アラビア語、または「$allLabel」をお試しください。',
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
      _ => 'Results',
    };
  }

  static String _getSearchPlaceholder(String language) {
    return switch (language) {
      'id' => 'Surah, Juz, halaman, 2:255, teks Arab, atau terjemahan...',
      'en' => 'Surah, Juz, page, 2:255, Arabic text, or translation...',
      'zh' => '章节、卷、页、2:255、阿拉伯文或翻译...',
      'ja' => '章、ジュズ、ページ、2:255、阿拉伯文または翻訳...',
      _ => 'Surah, Juz, page, 2:255, Arabic text, or translation...',
    };
  }

  static String _getSearchTitle(String language) {
    return switch (language) {
      'id' => 'Cari Al-Qur\'an',
      'en' => 'Search the Qur\'an',
      'zh' => '搜索古兰经',
      'ja' => 'コーランを検索',
      _ => 'Search the Qur\'an',
    };
  }

  static String _getSearchByLabel(String language) {
    return switch (language) {
      'id' => 'Kamu dapat mencari berdasarkan:',
      'en' => 'You can search by:',
      'zh' => '您可以按以下方式搜索：',
      'ja' => '次の方法で検索できます：',
      _ => 'You can search by:',
    };
  }

  static String _getSurahExample(String language) {
    return switch (language) {
      'id' => 'Al-Fatihah, Al-Baqarah, dll.',
      'en' => 'Al-Fatihah, Al-Baqarah, etc.',
      'zh' => '开端章、黄牛章等',
      'ja' => 'アル・ファーティハ、アル・バカラなど',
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
      _ => '$pageLabel 604, $pageLabel 1, etc.',
    };
  }

  static String _getVerseExample(String language) {
    return switch (language) {
      'id' => '2:255, 3:190, dll.',
      'en' => '2:255, 3:190, etc.',
      'zh' => '2:255、3:190 等',
      'ja' => '2:255、3:190 など',
      _ => '2:255, 3:190, etc.',
    };
  }

  static String _getTranslationExample(String language) {
    return switch (language) {
      'id' => 'Kata apa pun dalam teks terjemahan',
      'en' => 'Any word in translation text',
      'zh' => '翻译文本中的任何单词',
      'ja' => '翻訳テキスト内の任意の単語',
      _ => 'Any word in translation text',
    };
  }

  static String _getVerseLabel(String language) {
    return switch (language) {
      'id' => 'Ayat',
      'en' => 'Verse',
      'zh' => '经文',
      'ja' => '節',
      _ => 'Verse',
    };
  }

  static String _getTranslationLabel(String language) {
    return switch (language) {
      'id' => 'Terjemahan',
      'en' => 'Translation',
      'zh' => '翻译',
      'ja' => '翻訳',
      _ => 'Translation',
    };
  }

  static String _getArabicSearchLabel(String language) {
    return switch (language) {
      'id' => 'Teks Arab ayat',
      'en' => 'Arabic verse text',
      'zh' => '阿拉伯文经文',
      'ja' => 'アラビア語の節',
      _ => 'Arabic verse text',
    };
  }

  static String _getArabicSearchExample(String language) {
    return switch (language) {
      'id' => 'Fragmen seperti الرحمن (tanpa harakat juga bisa)',
      'en' => 'A fragment such as الرحمن (works without diacritics too)',
      'zh' => '例如 الرحمن（可无音标）',
      'ja' => '例: الرحمن（短音符なしでも可）',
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
      _ => 'No results found',
    };
  }

  static String _getSearchShowAllFilter(String language) {
    return switch (language) {
      'id' => 'Tampilkan semua hasil',
      'en' => 'Show all results',
      'zh' => '显示全部结果',
      'ja' => 'すべての結果を表示',
      _ => 'Show all results',
    };
  }

  static String getAiSearchHeading(String language) {
    return switch (language) {
      'id' => 'Temukan di Al-Qur\'an',
      'en' => 'Find in the Qur\'an',
      'zh' => '在古兰经中查找',
      'ja' => 'クルアーンで見つける',
      _ => 'Find in the Qur\'an',
    };
  }

  static String getAiSearchScreenSubtitle(String language) {
    return switch (language) {
      'id' => 'Dari ayat, tafsir, doa, dan Asmaul Husna',
      'en' => 'From verses, tafsir, dua, and the Names of Allah',
      'zh' => '来自经文、经注、祈祷和真主的美名',
      'ja' => '節、タフスィール、祈り、アッラーの美名から',
      _ => 'From verses, tafsir, dua, and the Names of Allah',
    };
  }

  static String getAiSearchPlaceholder(String language) {
    return switch (language) {
      'id' => 'Cari sabar, rezeki, atau 2:255',
      'en' => 'Search patience, provision, or 2:255',
      'zh' => '搜索忍耐、供养或 2:255',
      'ja' => '忍耐、糧、または 2:255 を検索',
      _ => 'Search patience, provision, or 2:255',
    };
  }

  static String getAiSearchTryLabel(String language) {
    return switch (language) {
      'id' => 'Coba',
      'en' => 'Try',
      'zh' => '试试',
      'ja' => '試す',
      _ => 'Try',
    };
  }

  static String getAiSearchLandingHint(String language) {
    return switch (language) {
      'id' => 'Bisa juga ketik 2:255, juz 30, halaman 5, atau teks Arab.',
      'en' => 'You can also type 2:255, juz 30, page 5, or Arabic text.',
      'zh' => '也可以输入 2:255、juz 30、第 5 页或阿拉伯文。',
      'ja' => '2:255、juz 30、5ページ、アラビア語も入力できます。',
      _ => 'You can also type 2:255, juz 30, page 5, or Arabic text.',
    };
  }

  static String getAiSearchTypeHintLabel(String language) {
    return switch (language) {
      'id' => 'Cara ketik',
      'en' => 'How to type',
      'zh' => '输入方式',
      'ja' => '入力の仕方',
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
      _ => 'Go directly',
    };
  }

  static String getAiSearchArabicGroup(String language) {
    return switch (language) {
      'id' => 'Teks Arab',
      'en' => 'Arabic text',
      'zh' => '阿拉伯文',
      'ja' => 'アラビア語',
      _ => 'Arabic text',
    };
  }

  static String getAiSearchSeeTranslations(String language) {
    return switch (language) {
      'id' => 'Lihat hasil terjemahan',
      'en' => 'See translation results',
      'zh' => '查看译文结果',
      'ja' => '翻訳結果を見る',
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
      _ => 'Nothing found',
    };
  }

  static String getAiSearchSeeAll(String language) {
    return switch (language) {
      'id' => 'Lihat semua',
      'en' => 'See all',
      'zh' => '查看全部',
      'ja' => 'すべて見る',
      _ => 'See all',
    };
  }

  static String getAiSearchTranslationJump(String language, int count) {
    return switch (language) {
      'id' => 'Hasil terjemahan ($count)',
      'en' => 'Translation results ($count)',
      'zh' => '译文结果 ($count)',
      'ja' => '翻訳結果 ($count)',
      _ => 'Translation results ($count)',
    };
  }

  static String getAiSearchKurasiBadge(String language) {
    return switch (language) {
      'id' => 'Penjelasan kurasi',
      'en' => 'Curated explanation',
      'zh' => '编辑说明',
      'ja' => '編集による解説',
      _ => 'Curated explanation',
    };
  }

  static String getAiSearchTypeLabel(String type, String language) {
    return switch (type) {
      'ayah' => switch (language) {
          'id' => 'Ayat',
          'zh' => '经文',
          'ja' => '節',
          _ => 'Verse',
        },
      'tafsir' => getTafsirPanelTitle(language),
      'surah_info' => getSurahHeaderAboutSurah(language),
      'dua' => switch (language) {
          'id' => 'Doa Nabi',
          'zh' => '先知祈祷',
          'ja' => '預言者の祈り',
          _ => 'Prophetic dua',
        },
      'quran_dua' => switch (language) {
          'id' => 'Doa dari Al-Qur\'an',
          'en' => 'Dua from the Qur\'an',
          'zh' => '古兰经中的祈祷',
          'ja' => 'クルアーンの祈り',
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
      _ => 'Surah $surah',
    };
  }

  static String getDoaNeedTitle(String language) {
    return switch (language) {
      'id' => 'Doa sesuai kebutuhan',
      'en' => 'Dua for your need',
      'zh' => '按需要查找祈祷',
      'ja' => '必要に応じた祈り',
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
      _ => 'Related verses — not a dua formula',
    };
  }

  static String getDoaNeedTier3bHeader(String language) {
    return switch (language) {
      'id' => 'Asmaul Husna terkait',
      'en' => 'Related Names of Allah',
      'zh' => '相关的真主美名',
      'ja' => '関連するアッラーの美名',
      _ => 'Related Names of Allah',
    };
  }

  static String getDoaNeedEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ditemukan doa untuk kebutuhan ini',
      'en' => 'No dua found for this need yet',
      'zh' => '尚未找到符合此需要的祈祷',
      'ja' => 'この必要に合う祈りはまだ見つかりません',
      _ => 'No dua found for this need yet',
    };
  }

  static String getRelatedContentTitle(String language) {
    return switch (language) {
      'id' => 'Jelajah terkait',
      'en' => 'Related content',
      'zh' => '相关内容',
      'ja' => '関連コンテンツ',
      _ => 'Related content',
    };
  }

  static String getRelatedContentEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada konten terkait',
      'en' => 'No related content yet',
      'zh' => '暂无相关内容',
      'ja' => '関連コンテンツはまだありません',
      _ => 'No related content yet',
    };
  }

  static String getDoaNeedEmptyLink(String language) {
    return switch (language) {
      'id' => 'Lihat Doa Nabi',
      'en' => 'See prophetic duas',
      'zh' => '查看先知祈祷',
      'ja' => '預言者の祈りを見る',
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
      'credits_line1' => _getCreditsLine1(language),
      'credits_line2' => _getCreditsLine2(language),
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
      _ => 'Settings',
    };
  }

  static String _getQuranSettingsHeader(String language) {
    return switch (language) {
      'id' => 'Pengaturan Al-Qur\'an',
      'en' => 'Qur\'an Settings',
      'zh' => '古兰经设置',
      'ja' => 'コーラン設定',
      _ => 'Qur\'an Settings',
    };
  }

  static String _getLanguageTitle(String language) {
    return switch (language) {
      'id' => 'Bahasa',
      'en' => 'Language',
      'zh' => '语言',
      'ja' => '言語',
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
      _ => 'Menus, translation, tafsir, and surah info follow this language.',
    };
  }

  static String _getTranslationLanguageTitle(String language) {
    return switch (language) {
      'id' => 'Bahasa Terjemahan',
      'en' => 'Translation Language',
      'zh' => '翻译语言',
      'ja' => '翻訳言語',
      _ => 'Translation Language',
    };
  }

  static String _getTranslationLanguageSubtitle(String language) {
    return switch (language) {
      'id' => 'Bahasa yang digunakan untuk teks terjemahan Al-Qur\'an.',
      'en' => 'Language used for Qur\'an translation text.',
      'zh' => '用于古兰经翻译文本的语言。',
      'ja' => 'コーラン翻訳テキストに使用される言語。',
      _ => 'Language used for Qur\'an translation text.',
    };
  }

  static String _getShowTransliterationTitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan Transliterasi',
      'en' => 'Show Transliteration',
      'zh' => '显示音译',
      'ja' => '音訳を表示',
      _ => 'Show Transliteration',
    };
  }

  static String _getShowTransliterationSubtitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan transliterasi Latin di bawah ayat Arab.',
      'en' => 'Show Latin transliteration under Arabic verses.',
      'zh' => '在阿拉伯经文下方显示拉丁音译。',
      'ja' => 'アラビア語の節の下にラテン音訳を表示。',
      _ => 'Show Latin transliteration under Arabic verses.',
    };
  }

  static String _getShowTranslationTitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan Terjemahan',
      'en' => 'Show Translation',
      'zh' => '显示翻译',
      'ja' => '翻訳を表示',
      _ => 'Show Translation',
    };
  }

  static String _getShowTranslationSubtitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan terjemahan untuk setiap ayat',
      'en' => 'Show translation for each verse',
      'zh' => '显示每节经文的翻译',
      'ja' => '各節の翻訳を表示',
      _ => 'Show translation for each verse',
    };
  }

  static String _getShowTafsirTitle(String language) {
    return switch (language) {
      'id' => 'Tampilkan tafsir',
      'en' => 'Show tafsir',
      'zh' => '显示经注',
      'ja' => 'タフスィールを表示',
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
          _ => '$count $ayah until the end of the surah',
        },
      ResumeBoundaryKind.juzEndAyahs => switch (language) {
          'id' => '$count ayat lagi sampai akhir Juz $juz',
          'en' => '$count $ayah until the end of Juz $juz',
          'zh' => '距离第 $juz 卷结束还有 $count 节',
          'ja' => 'ジュズ $juz の終わりまであと $count 節',
          _ => '$count $ayah until the end of Juz $juz',
        },
      ResumeBoundaryKind.juzEndPages => switch (language) {
          'id' => '$count halaman lagi sampai akhir Juz $juz',
          'en' => '$count $page until the end of Juz $juz',
          'zh' => '距离第 $juz 卷结束还有 $count 页',
          'ja' => 'ジュズ $juz の終わりまであと $count ページ',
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
      _ => 'Tafsir',
    };
  }

  static String getTafsirReadAction(String language) {
    return switch (language) {
      'id' => 'Baca tafsir ayat ini',
      'en' => 'Read tafsir for this verse',
      'zh' => '阅读本节经注',
      'ja' => 'この節のタフスィールを読む',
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
      _ => 'Tafsir for $ref',
    };
  }

  static String getTafsirRangeLabel(String language, String range) {
    return switch (language) {
      'id' => 'Mencakup ayat $range',
      'en' => 'Covers verses $range',
      'zh' => '涵盖经文 $range',
      'ja' => '対象: $range',
      _ => 'Covers verses $range',
    };
  }

  static String getTafsirUnavailable(String language) {
    return switch (language) {
      'id' => 'Tafsir tidak tersedia untuk ayat ini.',
      'en' => 'Tafsir not available for this verse.',
      'zh' => '此节暂无经注。',
      'ja' => 'この節のタフスィールはありません。',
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
      _ => isMadani ? 'Madaniyah' : 'Makkiyah',
    };
  }

  static String _getAppSettingsHeader(String language) {
    return switch (language) {
      'id' => 'Pengaturan Aplikasi',
      'en' => 'App Settings',
      'zh' => '应用设置',
      'ja' => 'アプリ設定',
      _ => 'App Settings',
    };
  }

  static String _getRemindersHeader(String language) {
    return switch (language) {
      'id' => 'Pengingat',
      'en' => 'Reminders',
      'zh' => '提醒',
      'ja' => 'リマインダー',
      _ => 'Reminders',
    };
  }

  static String _getWeeklyReminderTitle(String language) {
    return switch (language) {
      'id' => 'Pengingat baca mingguan',
      'en' => 'Weekly reading reminder',
      'zh' => '每周阅读提醒',
      'ja' => '週間読書リマインダー',
      _ => 'Weekly reading reminder',
    };
  }

  static String _getWeeklyReminderSubtitle(String language) {
    return switch (language) {
      'id' => 'Setiap Jumat sore — cek apakah kamu sudah membaca minggu ini.',
      'en' => 'Every Friday afternoon — check if you\'ve read this week.',
      'zh' => '每周五下午 — 检查本周是否已阅读。',
      'ja' => '毎週金曜午後 — 今週読んだか確認します。',
      _ => 'Every Friday afternoon — check if you\'ve read this week.',
    };
  }

  static String _getWeeklyReminderTimeTitle(String language) {
    return switch (language) {
      'id' => 'Waktu pengingat',
      'en' => 'Reminder time',
      'zh' => '提醒时间',
      'ja' => 'リマインダー時刻',
      _ => 'Reminder time',
    };
  }

  static String _getWeeklyReminderTimeHint(String language) {
    return switch (language) {
      'id' => 'Waktu Ashar bervariasi — sesuaikan jika perlu.',
      'en' => 'Asr time varies — adjust if needed.',
      'zh' => '晡礼时间因地区而异 — 可按需调整。',
      'ja' => 'アスルの時間は地域により異なります — 必要に応じて調整してください。',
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
      _ => 'App Language',
    };
  }

  static String _getAppLanguageSubtitle(String language) {
    return switch (language) {
      'id' => 'Bahasa untuk menu dan antarmuka aplikasi.',
      'en' => 'Language for menus and app interface.',
      'zh' => '菜单和应用界面的语言。',
      'ja' => 'メニューとアプリインターフェースの言語。',
      _ => 'Language for menus and app interface.',
    };
  }

  static String _getThemeTitle(String language) {
    return switch (language) {
      'id' => 'Tema',
      'en' => 'Theme',
      'zh' => '主题',
      'ja' => 'テーマ',
      _ => 'Theme',
    };
  }

  static String _getThemeSubtitle(String language) {
    return switch (language) {
      'id' => 'Pilih Terang, Gelap, atau default Sistem.',
      'en' => 'Choose Light, Dark, or System default.',
      'zh' => '选择浅色、深色或系统默认。',
      'ja' => 'ライト、ダーク、またはシステムデフォルトを選択。',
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
      _ => 'Menu and content in Indonesian',
    };
  }

  static String _getLanguageEnglishDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Inggris',
      'en' => 'Menu and content in English',
      'zh' => '菜单和内容使用英语',
      'ja' => 'メニューとコンテンツは英語',
      _ => 'Menu and content in English',
    };
  }

  static String _getLanguageChineseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Mandarin',
      'en' => 'Menu and content in Chinese',
      'zh' => '菜单和内容使用中文',
      'ja' => 'メニューとコンテンツは中国語',
      _ => 'Menu and content in Chinese',
    };
  }

  static String _getLanguageUrduDesc(String language) {
    return switch (language) {
      'id' => "Terjemahan (Junagarhi), tafsir (As-Sa'di) dan info surat dalam bahasa Urdu. Menu tidak berubah",
      'en' => "Translation (Junagarhi), tafsir (As-Sa'di) and surah info in Urdu. Menus stay as they are",
      'zh' => "乌尔都语译本（Junagarhi）、经注（As-Sa'di）和章节简介。菜单不变",
      'ja' => "ウルドゥー語の訳（Junagarhi）、タフスィール（As-Sa'di）、スーラ解説。メニューはそのまま",
      _ => "Translation (Junagarhi), tafsir (As-Sa'di) and surah info in Urdu. Menus stay as they are",
    };
  }

  static String _getLanguageJapaneseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan konten dalam bahasa Jepang',
      'en' => 'Menu and content in Japanese',
      'zh' => '菜单和内容使用日语',
      'ja' => 'メニューとコンテンツは日本語',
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
      _ => 'Menu and interface in Indonesian',
    };
  }

  static String _getAppLanguageEnglishDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Inggris',
      'en' => 'Menu and interface in English',
      'zh' => '菜单和界面使用英语',
      'ja' => 'メニューとインターフェースは英語',
      _ => 'Menu and interface in English',
    };
  }

  static String _getAppLanguageChineseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Mandarin',
      'en' => 'Menu and interface in Chinese',
      'zh' => '菜单和界面使用中文',
      'ja' => 'メニューとインターフェースは中国語',
      _ => 'Menu and interface in Chinese',
    };
  }

  static String _getAppLanguageJapaneseDesc(String language) {
    return switch (language) {
      'id' => 'Menu dan antarmuka dalam bahasa Jepang',
      'en' => 'Menu and interface in Japanese',
      'zh' => '菜单和界面使用日语',
      'ja' => 'メニューとインターフェースは日本語',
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
      _ => 'Follow device system theme settings',
    };
  }

  static String _getThemeLightDesc(String language) {
    return switch (language) {
      'id' => 'Tema terang untuk penggunaan di siang hari',
      'en' => 'Light theme for daytime use',
      'zh' => '浅色主题，适合白天使用',
      'ja' => '昼間の使用に適したライトテーマ',
      _ => 'Light theme for daytime use',
    };
  }

  static String _getThemeDarkDesc(String language) {
    return switch (language) {
      'id' => 'Tema gelap untuk penggunaan di malam hari',
      'en' => 'Dark theme for nighttime use',
      'zh' => '深色主题，适合夜间使用',
      'ja' => '夜間の使用に適したダークテーマ',
      _ => 'Dark theme for nighttime use',
    };
  }

  static String _getAboutHeader(String language) {
    return switch (language) {
      'id' => 'Tentang',
      'en' => 'About',
      'zh' => '关于',
      'ja' => 'について',
      _ => 'About',
    };
  }

  static String _getVersionTitle(String language) {
    return switch (language) {
      'id' => 'Versi aplikasi',
      'en' => 'Version',
      'zh' => '版本',
      'ja' => 'バージョン',
      _ => 'Version',
    };
  }

  static String _getSupportTitle(String language) {
    return switch (language) {
      'id' => 'Dukung Quran Offline',
      'en' => 'Support Quran Offline',
      'zh' => '支持 Quran Offline',
      'ja' => 'Quran Offline をサポート',
      _ => 'Support Quran Offline',
    };
  }

  static String _getSupportSubtitle(String language) {
    return switch (language) {
      'id' => 'Donasi opsional — bantu app tetap gratis & tanpa iklan',
      'en' => 'Optional donation — keep the app free & ad-free',
      'zh' => '可选捐赠 — 帮助应用保持免费且无广告',
      'ja' => '任意の寄付 — 無料・広告なしのまま維持',
      _ => 'Optional donation — keep the app free & ad-free',
    };
  }

  static String _getPrivacyTitle(String language) {
    return switch (language) {
      'id' => 'Kebijakan Privasi',
      'en' => 'Privacy Policy',
      'zh' => '隐私政策',
      'ja' => 'プライバシーポリシー',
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
      _ => 'Read how we handle privacy (no ads, no tracking).',
    };
  }

  static String _getTermsTitle(String language) {
    return switch (language) {
      'id' => 'Ketentuan Layanan',
      'en' => 'Terms of Service',
      'zh' => '服务条款',
      'ja' => '利用規約',
      _ => 'Terms of Service',
    };
  }

  static String _getTermsSubtitle(String language) {
    return switch (language) {
      'id' => 'Tinjau ketentuan untuk menggunakan aplikasi.',
      'en' => 'Review the terms for using the app.',
      'zh' => '查看使用应用的条款。',
      'ja' => 'アプリを使用するための条件を確認。',
      _ => 'Review the terms for using the app.',
    };
  }

  static String _getRateAppTitle(String language) {
    return switch (language) {
      'id' => 'Beri ulasan',
      'en' => 'Rate this app',
      'zh' => '评价此应用',
      'ja' => 'このアプリを評価',
      _ => 'Rate this app',
    };
  }

  static String _getRateAppSubtitle(String language) {
    return switch (language) {
      'id' => 'Bantu kami dengan ulasan kamu di Google Play.',
      'en' => 'Support us with a review on Google Play.',
      'zh' => '在 Google Play 留下你的评价。',
      'ja' => 'Google Play でレビューをお願いします。',
      _ => 'Support us with a review on Google Play.',
    };
  }

  static String _getShareAppTitle(String language) {
    return switch (language) {
      'id' => 'Bagikan Quran Offline',
      'en' => 'Share Quran Offline',
      'zh' => '分享 Quran Offline',
      'ja' => 'Quran Offline を共有',
      _ => 'Share Quran Offline',
    };
  }

  static String _getShareAppSubtitle(String language) {
    return switch (language) {
      'id' => 'Undang teman memakai app ini',
      'en' => 'Invite friends to use this app',
      'zh' => '邀请好友使用此应用',
      'ja' => '友だちにこのアプリを紹介',
      _ => 'Invite friends to use this app',
    };
  }

  static String _getAboutAppSection(String language) {
    return switch (language) {
      'id' => 'Aplikasi',
      'en' => 'App',
      'zh' => '应用',
      'ja' => 'アプリ',
      _ => 'App',
    };
  }

  static String _getRamadanPromoBadgeDays(String language) {
    return switch (language) {
      'id' => 'Ramadan %d hari lagi',
      'en' => 'Ramadan in %d days',
      'zh' => '距斋月还有 %d 天',
      'ja' => 'ラマダーンまであと %d 日',
      _ => 'Ramadan in %d days',
    };
  }

  static String _getRamadanPromoBadgeToday(String language) {
    return switch (language) {
      'id' => 'Ramadan dimulai hari ini',
      'en' => 'Ramadan starts today',
      'zh' => '斋月今天开始',
      'ja' => 'ラマダーン開始',
      _ => 'Ramadan starts today',
    };
  }

  static String _getRamadanPromoBadgeActive(String language) {
    return switch (language) {
      'id' => 'Sedang Ramadan',
      'en' => 'Ramadan is here',
      'zh' => '斋月进行中',
      'ja' => 'ラマダーン中',
      _ => 'Ramadan is here',
    };
  }

  static String _getRamadanPromoTitle(String language) {
    return switch (language) {
      'id' => 'Siap sambut Ramadan?',
      'en' => 'Ready for Ramadan?',
      'zh' => '准备好迎接斋月了吗？',
      'ja' => 'ラマダーンの準備はできましたか？',
      _ => 'Ready for Ramadan?',
    };
  }

  static String _getRamadanPromoBody(String language) {
    return switch (language) {
      'id' => 'Lacak puasa, tarawih, dan tadarus dalam satu app.',
      'en' => 'Track fasting, tarawih, and Quran reading in one app.',
      'zh' => '在一个应用中记录斋戒、塔拉威和古兰经诵读。',
      'ja' => '断食・タラウィーフ・クルアーン読誦を一つのアプリで。',
      _ => 'Track fasting, tarawih, and Quran reading in one app.',
    };
  }

  static String _getRamadanPromoCtaTry(String language) {
    return switch (language) {
      'id' => 'Coba Ramadan Tracker',
      'en' => 'Try Ramadan Tracker',
      'zh' => '试试 Ramadan Tracker',
      'ja' => 'Ramadan Tracker を試す',
      _ => 'Try Ramadan Tracker',
    };
  }

  static String _getRamadanPromoCtaOpen(String language) {
    return switch (language) {
      'id' => 'Buka Ramadan Tracker',
      'en' => 'Open Ramadan Tracker',
      'zh' => '打开 Ramadan Tracker',
      'ja' => 'Ramadan Tracker を開く',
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
      _ => 'Support',
    };
  }

  static String _getAboutLegalSection(String language) {
    return switch (language) {
      'id' => 'Legal',
      'en' => 'Legal',
      'zh' => '法律信息',
      'ja' => '法的情報',
      _ => 'Legal',
    };
  }

  static String _getAboutFeedbackSection(String language) {
    return switch (language) {
      'id' => 'Umpan balik',
      'en' => 'Feedback',
      'zh' => '反馈',
      'ja' => 'フィードバック',
      _ => 'Feedback',
    };
  }

  static String _getDataSourcesTitle(String language) {
    return switch (language) {
      'id' => 'Sumber data',
      'en' => 'Data sources',
      'zh' => '数据来源',
      'ja' => 'データソース',
      _ => 'Data sources',
    };
  }

  static String _getCreditsLine1(String language) {
    return switch (language) {
      'id' =>
        'Al Quran dan Terjemahan dari Quran Foundation dan QUL (Quranic Universal Library)',
      'en' =>
        'Al-Quran and translations from Quran Foundation and QUL (Quranic Universal Library)',
      'zh' => '古兰经与翻译来自 Quran Foundation 与 QUL（Quranic Universal Library）',
      'ja' => 'クルアーンと翻訳: Quran Foundation および QUL（Quranic Universal Library）',
      _ =>
        'Al-Quran and translations from Quran Foundation and QUL (Quranic Universal Library)',
    };
  }

  static String _getCreditsLine2(String language) {
    return switch (language) {
      'id' => 'Al Quran Recitation Audio dari EveryAyah',
      'en' => 'Al Quran Recitation Audio from EveryAyah',
      'zh' => '古兰经朗诵音频来自 EveryAyah',
      'ja' => 'クルアーン朗読音声: EveryAyah',
      _ => 'Al Quran Recitation Audio from EveryAyah',
    };
  }

  static String _getSelectThemeDialog(String language) {
    return switch (language) {
      'id' => 'Pilih Tema',
      'en' => 'Select Theme',
      'zh' => '选择主题',
      'ja' => 'テーマを選択',
      _ => 'Select Theme',
    };
  }

  static String _getThemeSystem(String language) {
    return switch (language) {
      'id' => 'Sistem',
      'en' => 'System',
      'zh' => '系统',
      'ja' => 'システム',
      _ => 'System',
    };
  }

  static String _getThemeLight(String language) {
    return switch (language) {
      'id' => 'Terang',
      'en' => 'Light',
      'zh' => '浅色',
      'ja' => 'ライト',
      _ => 'Light',
    };
  }

  static String _getThemeDark(String language) {
    return switch (language) {
      'id' => 'Gelap',
      'en' => 'Dark',
      'zh' => '深色',
      'ja' => 'ダーク',
      _ => 'Dark',
    };
  }

  static String _getSupportDialogTitle(String language) {
    return switch (language) {
      'id' => 'Dukung pengembang',
      'en' => 'Support the developer',
      'zh' => '支持开发者',
      'ja' => '開発者をサポート',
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
      _ => 'Suggest a feature',
    };
  }

  static String _getSuggestFeatureSubtitle(String language) {
    return switch (language) {
      'id' => 'Kirim ide fitur ke tim pengembang',
      'en' => 'Send a feature idea to the team',
      'zh' => '向开发团队发送功能建议',
      'ja' => '開発チームに機能アイデアを送る',
      _ => 'Send a feature idea to the team',
    };
  }

  static String _getReportBugTitle(String language) {
    return switch (language) {
      'id' => 'Laporkan masalah',
      'en' => 'Report a problem',
      'zh' => '报告问题',
      'ja' => '問題を報告',
      _ => 'Report a problem',
    };
  }

  static String _getReportBugSubtitle(String language) {
    return switch (language) {
      'id' => 'Bug, tampilan salah, atau perilaku tidak wajar',
      'en' => 'Bugs, display issues, or unexpected behavior',
      'zh' => '错误、显示异常或意外行为',
      'ja' => 'バグ、表示の問題、想定外の動作',
      _ => 'Bugs, display issues, or unexpected behavior',
    };
  }

  static String _getReportProblemAction(String language) {
    return switch (language) {
      'id' => 'Laporkan masalah',
      'en' => 'Report a problem',
      'zh' => '报告问题',
      'ja' => '問題を報告',
      _ => 'Report a problem',
    };
  }

  static String _getFeedbackFormTitleFeature(String language) {
    return switch (language) {
      'id' => 'Ajukan fitur baru',
      'en' => 'Suggest a feature',
      'zh' => '建议新功能',
      'ja' => '新機能を提案',
      _ => 'Suggest a feature',
    };
  }

  static String _getFeedbackFormTitleBug(String language) {
    return switch (language) {
      'id' => 'Laporkan masalah',
      'en' => 'Report a problem',
      'zh' => '报告问题',
      'ja' => '問題を報告',
      _ => 'Report a problem',
    };
  }

  static String _getFeedbackTitleLabel(String language) {
    return switch (language) {
      'id' => 'Judul',
      'en' => 'Title',
      'zh' => '标题',
      'ja' => 'タイトル',
      _ => 'Title',
    };
  }

  static String _getFeedbackTitleHintFeature(String language) {
    return switch (language) {
      'id' => 'Mis. mode malam untuk Mushaf',
      'en' => 'e.g. Night mode for Mushaf',
      'zh' => '例如： Mushaf 夜间模式',
      'ja' => '例： Mushaf のナイトモード',
      _ => 'e.g. Night mode for Mushaf',
    };
  }

  static String _getFeedbackTitleHintBug(String language) {
    return switch (language) {
      'id' => 'Mis. Warna tajweed salah di QS 56:91',
      'en' => 'e.g. Wrong tajweed color on QS 56:91',
      'zh' => '例如： 56:91 泰吉维德颜色错误',
      'ja' => '例： 56:91 のタジウィード色が誤り',
      _ => 'e.g. Wrong tajweed color on QS 56:91',
    };
  }

  static String _getFeedbackDescriptionLabel(String language) {
    return switch (language) {
      'id' => 'Deskripsi',
      'en' => 'Description',
      'zh' => '描述',
      'ja' => '説明',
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
      _ => 'Describe in detail. For bugs, include steps to reproduce.',
    };
  }

  static String _getFeedbackSubmit(String language) {
    return switch (language) {
      'id' => 'Kirim',
      'en' => 'Submit',
      'zh' => '提交',
      'ja' => '送信',
      _ => 'Submit',
    };
  }

  static String _getFeedbackSubmitting(String language) {
    return switch (language) {
      'id' => 'Mengirim…',
      'en' => 'Submitting…',
      'zh' => '提交中…',
      'ja' => '送信中…',
      _ => 'Submitting…',
    };
  }

  static String _getFeedbackSuccess(String language) {
    return switch (language) {
      'id' => 'Terima kasih! Laporan kamu telah dikirim.',
      'en' => 'Thank you! Your report was submitted.',
      'zh' => '谢谢！您的反馈已提交。',
      'ja' => 'ありがとうございます。報告を送信しました。',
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
      _ => 'Could not submit. Check your connection and try again.',
    };
  }

  static String _getFeedbackErrorRateLimited(String language) {
    return switch (language) {
      'id' => 'Terlalu banyak pengiriman. Coba lagi nanti.',
      'en' => 'Too many submissions. Please try again later.',
      'zh' => '提交次数过多，请稍后再试。',
      'ja' => '送信回数が多すぎます。しばらくしてから再試行してください。',
      _ => 'Too many submissions. Please try again later.',
    };
  }

  static String _getFeedbackTitleRequired(String language) {
    return switch (language) {
      'id' => 'Judul wajib diisi',
      'en' => 'Title is required',
      'zh' => '请填写标题',
      'ja' => 'タイトルは必須です',
      _ => 'Title is required',
    };
  }

  static String _getFeedbackDescriptionRequired(String language) {
    return switch (language) {
      'id' => 'Deskripsi wajib diisi',
      'en' => 'Description is required',
      'zh' => '请填写描述',
      'ja' => '説明は必須です',
      _ => 'Description is required',
    };
  }

  static String _getFeedbackBodyVerse(String language) {
    return switch (language) {
      'id' => 'Ayat: QS {surah}:{ayah}',
      'en' => 'Verse: QS {surah}:{ayah}',
      'zh' => '经文: {surah}:{ayah}',
      'ja' => '節: {surah}:{ayah}',
      _ => 'Verse: QS {surah}:{ayah}',
    };
  }

  static String _getFeedbackBodyReference(String language) {
    return switch (language) {
      'id' => 'Referensi quran.com: {url}',
      'en' => 'quran.com reference: {url}',
      'zh' => 'quran.com 参考: {url}',
      'ja' => 'quran.com 参照: {url}',
      _ => 'quran.com reference: {url}',
    };
  }

  static String _getFeedbackBodyArabic(String language) {
    return switch (language) {
      'id' => 'Teks Arab (di aplikasi):',
      'en' => 'Arabic text (in app):',
      'zh' => '阿拉伯文（应用中）:',
      'ja' => 'アラビア語（アプリ内）:',
      _ => 'Arabic text (in app):',
    };
  }

  static String _getFeedbackBodyMeta(String language) {
    return switch (language) {
      'id' => 'Aplikasi: {version}\nData: {dataVersion}',
      'en' => 'App: {version}\nData: {dataVersion}',
      'zh' => '应用: {version}\n数据: {dataVersion}',
      'ja' => 'アプリ: {version}\nデータ: {dataVersion}',
      _ => 'App: {version}\nData: {dataVersion}',
    };
  }

  static String _getFeedbackEmailSubjectBugVerse(String language) {
    return switch (language) {
      'id' => 'Laporan masalah — QS {surah}:{ayah}',
      'en' => 'Problem report — QS {surah}:{ayah}',
      'zh' => '问题报告 — {surah}:{ayah}',
      'ja' => '問題報告 — {surah}:{ayah}',
      _ => 'Problem report — QS {surah}:{ayah}',
    };
  }

  static String _getFeedbackEmailSubjectBug(String language) {
    return switch (language) {
      'id' => 'Laporan masalah — Quran Offline',
      'en' => 'Problem report — Quran Offline',
      'zh' => '问题报告 — Quran Offline',
      'ja' => '問題報告 — Quran Offline',
      _ => 'Problem report — Quran Offline',
    };
  }

  static String _getFeedbackEmailSubjectFeature(String language) {
    return switch (language) {
      'id' => 'Usulan fitur — Quran Offline',
      'en' => 'Feature request — Quran Offline',
      'zh' => '功能建议 — Quran Offline',
      'ja' => '機能提案 — Quran Offline',
      _ => 'Feature request — Quran Offline',
    };
  }

  static String _getFeedbackEmailHeaderFeature(String language) {
    return switch (language) {
      'id' => 'Usulan fitur — Quran Offline',
      'en' => 'Feature request — Quran Offline',
      'zh' => '功能建议 — Quran Offline',
      'ja' => '機能提案 — Quran Offline',
      _ => 'Feature request — Quran Offline',
    };
  }

  static String _getFeedbackEmailHeaderBug(String language) {
    return switch (language) {
      'id' => 'Laporan masalah — Quran Offline',
      'en' => 'Problem report — Quran Offline',
      'zh' => '问题报告 — Quran Offline',
      'ja' => '問題報告 — Quran Offline',
      _ => 'Problem report — Quran Offline',
    };
  }

  static String _getFeedbackEmailFailed(String language) {
    return switch (language) {
      'id' => 'Tidak bisa mengirim atau membuka aplikasi email',
      'en' => 'Could not submit or open email app',
      'zh' => '无法提交或打开邮件应用',
      'ja' => '送信またはメールアプリを開けませんでした',
      _ => 'Could not submit or open email app',
    };
  }

  static String _getNoteTitle(String language) {
    return switch (language) {
      'id' => 'Catatan',
      'en' => 'Note',
      'zh' => '笔记',
      'ja' => 'メモ',
      _ => 'Note',
    };
  }

  static String _getNoteHint(String language) {
    return switch (language) {
      'id' => 'Tulis catatan untuk ayat ini...',
      'en' => 'Write a note for this verse...',
      'zh' => '为这节经文写笔记...',
      'ja' => 'この節のメモを書く...',
      _ => 'Write a note for this verse...',
    };
  }

  static String _getDeleteNoteTitle(String language) {
    return switch (language) {
      'id' => 'Hapus catatan?',
      'en' => 'Delete note?',
      'zh' => '删除笔记？',
      'ja' => 'メモを削除しますか？',
      _ => 'Delete note?',
    };
  }

  static String _getDeleteNoteMessage(String language) {
    return switch (language) {
      'id' => 'Catatan ini akan dihapus secara permanen.',
      'en' => 'This note will be permanently deleted.',
      'zh' => '此笔记将被永久删除。',
      'ja' => 'このメモは完全に削除されます。',
      _ => 'This note will be permanently deleted.',
    };
  }

  static String _getHighlightTitle(String language) {
    return switch (language) {
      'id' => 'Pilih Warna Highlight',
      'en' => 'Select Highlight Color',
      'zh' => '选择高亮颜色',
      'ja' => 'ハイライト色を選択',
      _ => 'Select Highlight Color',
    };
  }

  static String _getRemoveHighlight(String language) {
    return switch (language) {
      'id' => 'Hapus Highlight',
      'en' => 'Remove Highlight',
      'zh' => '移除高亮',
      'ja' => 'ハイライトを削除',
      _ => 'Remove Highlight',
    };
  }

  static String _getSave(String language) {
    return switch (language) {
      'id' => 'Simpan',
      'en' => 'Save',
      'zh' => '保存',
      'ja' => '保存',
      _ => 'Save',
    };
  }

  static String _getCancel(String language) {
    return switch (language) {
      'id' => 'Batal',
      'en' => 'Cancel',
      'zh' => '取消',
      'ja' => 'キャンセル',
      _ => 'Cancel',
    };
  }

  static String _getDelete(String language) {
    return switch (language) {
      'id' => 'Hapus',
      'en' => 'Delete',
      'zh' => '删除',
      'ja' => '削除',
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
      _ => 'Folder',
    };
  }

  static String _getBookmarkTag(String language) {
    return switch (language) {
      'id' => 'Tag',
      'en' => 'Tag',
      'zh' => '标签',
      'ja' => 'タグ',
      _ => 'Tag',
    };
  }

  static String _getBookmarkColor(String language) {
    return switch (language) {
      'id' => 'Warna',
      'en' => 'Color',
      'zh' => '颜色',
      'ja' => '色',
      _ => 'Color',
    };
  }

  static String _getBookmarkNote(String language) {
    return switch (language) {
      'id' => 'Catatan',
      'en' => 'Note',
      'zh' => '笔记',
      'ja' => 'メモ',
      _ => 'Note',
    };
  }

  static String _getBookmarkOrganize(String language) {
    return switch (language) {
      'id' => 'Atur penanda',
      'en' => 'Organize Bookmark',
      'zh' => '整理书签',
      'ja' => 'ブックマークを整理',
      _ => 'Organize Bookmark',
    };
  }

  static String _getSortBy(String language) {
    return switch (language) {
      'id' => 'Urutkan berdasarkan',
      'en' => 'Sort by',
      'zh' => '排序方式',
      'ja' => '並び替え',
      _ => 'Sort by',
    };
  }

  static String _getFilterBy(String language) {
    return switch (language) {
      'id' => 'Filter berdasarkan',
      'en' => 'Filter by',
      'zh' => '筛选方式',
      'ja' => 'フィルター',
      _ => 'Filter by',
    };
  }

  static String _getSortDate(String language) {
    return switch (language) {
      'id' => 'Tanggal',
      'en' => 'Date',
      'zh' => '日期',
      'ja' => '日付',
      _ => 'Date',
    };
  }

  static String _getSortSurah(String language) {
    return switch (language) {
      'id' => 'Surah',
      'en' => 'Surah',
      'zh' => '章节',
      'ja' => 'スーラ',
      _ => 'Surah',
    };
  }

  static String _getSortCategory(String language) {
    return switch (language) {
      'id' => 'Kategori',
      'en' => 'Category',
      'zh' => '类别',
      'ja' => 'カテゴリ',
      _ => 'Category',
    };
  }

  static String _getFilterAll(String language) {
    return switch (language) {
      'id' => 'Semua',
      'en' => 'All',
      'zh' => '全部',
      'ja' => 'すべて',
      _ => 'All',
    };
  }

  static String _getFilterFolder(String language) {
    return switch (language) {
      'id' => 'Folder',
      'en' => 'Folder',
      'zh' => '文件夹',
      'ja' => 'フォルダ',
      _ => 'Folder',
    };
  }

  static String _getFilterTag(String language) {
    return switch (language) {
      'id' => 'Tag',
      'en' => 'Tag',
      'zh' => '标签',
      'ja' => 'タグ',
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
      _ => 'Text Settings',
    };
  }

  static String _getTextSettingsArabicSize(String language) {
    return switch (language) {
      'id' => 'Ukuran Huruf Arab',
      'en' => 'Arabic Font Size',
      'zh' => '阿拉伯文字体大小',
      'ja' => 'アラビア文字フォントサイズ',
      _ => 'Arabic Font Size',
    };
  }

  static String _getTextSettingsTranslationSize(String language) {
    return switch (language) {
      'id' => 'Ukuran Huruf Terjemahan',
      'en' => 'Translation Font Size',
      'zh' => '翻译字体大小',
      'ja' => '翻訳フォントサイズ',
      _ => 'Translation Font Size',
    };
  }

  static String _getTextSettingsSizeLabel(String language) {
    return switch (language) {
      'id' => 'Ukuran',
      'en' => 'Size',
      'zh' => '大小',
      'ja' => 'サイズ',
      _ => 'Size',
    };
  }

  static String _getApply(String language) {
    return switch (language) {
      'id' => 'Terapkan',
      'en' => 'Apply',
      'zh' => '应用',
      'ja' => '適用',
      _ => 'Apply',
    };
  }

  static String _getMushafTwoPageTitle(String language) {
    return switch (language) {
      'id' => 'Tampilan dua halaman',
      'en' => 'Two-page view',
      'zh' => '双页显示',
      'ja' => '2ページ表示',
      _ => 'Two-page view',
    };
  }

  static String _getMushafDisplayTitle(String language) {
    return switch (language) {
      'id' => 'Tampilan Mushaf',
      'en' => 'Mushaf display',
      'zh' => '古兰经显示',
      'ja' => 'ムスハフの表示',
      _ => 'Mushaf display',
    };
  }

  static String _getPageTurnTitle(String language) {
    return switch (language) {
      'id' => 'Efek ganti halaman Mushaf',
      'en' => 'Mushaf page turn',
      'zh' => '古兰经页面翻页效果',
      'ja' => 'ムスハフのページめくり効果',
      _ => 'Mushaf page turn',
    };
  }

  static String _getPageTurnSubtitle(String language) {
    return switch (language) {
      'id' => 'Pilih cara halaman berganti saat kamu membaca Mushaf.',
      'en' => 'Choose how pages change while you read the Mushaf.',
      'zh' => '选择阅读古兰经时页面切换的方式。',
      'ja' => 'ムスハフを読むときのページの切り替え方を選びます。',
      _ => 'Choose how pages change while you read the Mushaf.',
    };
  }

  static String _getPageTurnCurl(String language) {
    return switch (language) {
      'id' => 'Seperti buku',
      'en' => 'Like a book',
      'zh' => '翻书',
      'ja' => '本のように',
      _ => 'Like a book',
    };
  }

  static String _getPageTurnSlide(String language) {
    return switch (language) {
      'id' => 'Geser',
      'en' => 'Slide',
      'zh' => '滑动',
      'ja' => 'スライド',
      _ => 'Slide',
    };
  }

  static String _getPageTurnNone(String language) {
    return switch (language) {
      'id' => 'Langsung',
      'en' => 'Instant',
      'zh' => '即时',
      'ja' => 'すぐに',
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
      _ => 'Pages slide sideways.',
    };
  }

  static String _getPageTurnHintNone(String language) {
    return switch (language) {
      'id' => 'Halaman langsung berganti tanpa animasi.',
      'en' => 'Pages change instantly, without animation.',
      'zh' => '页面立即切换，没有动画。',
      'ja' => 'アニメーションなしで、すぐにページが切り替わります。',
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
      _ => 'Transliteration style',
    };
  }

  static String _getTransliterationStyleOriginal(String language) {
    return switch (language) {
      'id' => 'Tanpa tajwid',
      'en' => 'Without tajweed',
      'zh' => '无泰吉威德',
      'ja' => 'タジウィードなし',
      _ => 'Without tajweed',
    };
  }

  static String _getTransliterationStyleReadable(String language) {
    return switch (language) {
      'id' => 'Mudah dibaca (Disarankan)',
      'en' => 'Readable (Recommended)',
      'zh' => '易读（推荐）',
      'ja' => '読みやすい（推奨）',
      _ => 'Readable (Recommended)',
    };
  }

  static String _getTransliterationStyleRaw(String language) {
    return switch (language) {
      'id' => 'Persis (teks asli)',
      'en' => 'Raw (exact text)',
      'zh' => '原始文本',
      'ja' => 'そのまま',
      _ => 'Raw (exact text)',
    };
  }

  static String _getTransliterationSourceTitle(String language) {
    return switch (language) {
      'id' => 'Sumber transliterasi',
      'en' => 'Transliteration source',
      'zh' => '音译来源',
      'ja' => '音訳ソース',
      _ => 'Transliteration source',
    };
  }

  static String _getTransliterationSourceTajweed(String language) {
    return switch (language) {
      'id' => 'Tajwid',
      'en' => 'Tajweed',
      'zh' => '塔吉维德',
      'ja' => 'タジウィード',
      _ => 'Tajweed',
    };
  }

  static String _getTransliterationSourceTajweedSub(String language) {
    return switch (language) {
      'id' => 'Pelafalan sesuai tajwid · disarankan',
      'en' => 'Pronunciation with tajweed · recommended',
      'zh' => '符合塔吉维德发音 · 推荐',
      'ja' => 'タジウィードに沿った発音 · 推奨',
      _ => 'Pronunciation with tajweed · recommended',
    };
  }

  static String _getTransliterationSourceSimple(String language) {
    return switch (language) {
      'id' => 'Mudah dibaca',
      'en' => 'Easy to read',
      'zh' => '易读',
      'ja' => '読みやすい',
      _ => 'Easy to read',
    };
  }

  static String _getTransliterationSourceSimpleSub(String language) {
    return switch (language) {
      'id' => 'Latin halus tanpa penanda tajwid',
      'en' => 'Smooth Latin without tajweed marks',
      'zh' => '无塔吉维德标记的流畅拉丁转写',
      'ja' => 'タジウィード記号なしの読みやすいラテン',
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
      _ => 'Without tajweed',
    };
  }

  static String _getTransliterationChoiceTitle(String language) {
    return switch (language) {
      'id' => 'Transliterasi',
      'en' => 'Transliteration',
      'zh' => '音译',
      'ja' => '音訳',
      _ => 'Transliteration',
    };
  }

  static String _getLanguageNameIndonesian(String language) {
    return switch (language) {
      'id' => 'Bahasa Indonesia',
      'en' => 'Indonesian',
      'zh' => '印度尼西亚语',
      'ja' => 'インドネシア語',
      _ => 'Indonesian',
    };
  }

  static String _getLanguageNameEnglish(String language) {
    return switch (language) {
      'id' => 'Bahasa Inggris',
      'en' => 'English',
      'zh' => '英语',
      'ja' => '英語',
      _ => 'English',
    };
  }

  static String _getLanguageNameChinese(String language) {
    return switch (language) {
      'id' => 'Bahasa Mandarin',
      'en' => 'Chinese',
      'zh' => '中文',
      'ja' => '中国語',
      _ => 'Chinese',
    };
  }

  static String _getLanguageNameUrdu(String language) {
    return switch (language) {
      'id' => 'Bahasa Urdu',
      'en' => 'Urdu',
      'zh' => '乌尔都语',
      'ja' => 'ウルドゥー語',
      _ => 'Urdu',
    };
  }

  static String _getLanguageNameJapanese(String language) {
    return switch (language) {
      'id' => 'Bahasa Jepang',
      'en' => 'Japanese',
      'zh' => '日语',
      'ja' => '日本語',
      _ => 'Japanese',
    };
  }

  static String _getNotesSubtitle(String language) {
    return switch (language) {
      'id' => 'Catatan pribadi kamu',
      'en' => 'Your personal notes',
      'zh' => '您的个人笔记',
      'ja' => 'あなたの個人的なメモ',
      _ => 'Your personal notes',
    };
  }

  static String _getNotesSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari catatan...',
      'en' => 'Search notes...',
      'zh' => '搜索笔记...',
      'ja' => 'メモを検索...',
      _ => 'Search notes...',
    };
  }

  static String _getNotesEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada catatan',
      'en' => 'No notes yet',
      'zh' => '还没有笔记',
      'ja' => 'メモがまだありません',
      _ => 'No notes yet',
    };
  }

  static String _getNotesNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      _ => 'No results found',
    };
  }

  static String _getNotes(String language) {
    return switch (language) {
      'id' => 'Catatan',
      'en' => 'Notes',
      'zh' => '笔记',
      'ja' => 'メモ',
      _ => 'Notes',
    };
  }

  static String _getHighlights(String language) {
    return switch (language) {
      'id' => 'Sorotan',
      'en' => 'Highlights',
      'zh' => '高亮',
      'ja' => 'ハイライト',
      _ => 'Highlights',
    };
  }

  static String _getHighlightsSearchHint(String language) {
    return switch (language) {
      'id' => 'Cari sorotan...',
      'en' => 'Search highlights...',
      'zh' => '搜索高亮...',
      'ja' => 'ハイライトを検索...',
      _ => 'Search highlights...',
    };
  }

  static String _getHighlightsEmpty(String language) {
    return switch (language) {
      'id' => 'Belum ada sorotan',
      'en' => 'No highlights yet',
      'zh' => '还没有高亮',
      'ja' => 'ハイライトがまだありません',
      _ => 'No highlights yet',
    };
  }

  static String _getHighlightsNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
      _ => 'No results found',
    };
  }

  static String _getLibrarySubtitle(String language) {
    return switch (language) {
      'id' => 'Koleksi pribadi kamu',
      'en' => 'Your personal collection',
      'zh' => '您的个人收藏',
      'ja' => 'あなたの個人的なコレクション',
      _ => 'Your personal collection',
    };
  }

  static String _getDuaSubtitle(String language) {
    return switch (language) {
      'id' => 'Doa, sains, Asmaul Husna, tema hidup',
      'en' => 'Prayers, science, names of Allah, life themes',
      'zh' => '祈祷、科学、真主美名、生活主题',
      'ja' => '祈り、科学、アッラーの美名、生活のテーマ',
      _ => 'Prayers, science, names of Allah, life themes',
    };
  }

  static String _getLibrary(String language) {
    return switch (language) {
      'id' => 'Perpustakaan',
      'en' => 'My Library',
      'zh' => '我的图书馆',
      'ja' => 'マイライブラリ',
      _ => 'My Library',
    };
  }

  static String _getLibraryNav(String language) {
    return switch (language) {
      'id' => 'Koleksi',
      'en' => 'Library',
      'zh' => '收藏',
      'ja' => 'ライブラリ',
      _ => 'Library',
    };
  }

  static String _getSettingsNav(String language) {
    return switch (language) {
      'id' => 'Atur',
      'en' => 'Settings',
      'zh' => '设置',
      'ja' => '設定',
      _ => 'Settings',
    };
  }

  static String _getDua(String language) {
    return switch (language) {
      'id' => 'Jelajahi',
      'en' => 'Explore',
      'zh' => '探索',
      'ja' => '探求',
      _ => 'Explore',
    };
  }

  static String _getLibrarySearchHint(String language) {
    return switch (language) {
      'id' => 'Cari di semua koleksi...',
      'en' => 'Search all collections...',
      'zh' => '搜索所有收藏...',
      'ja' => 'すべてのコレクションを検索...',
      _ => 'Search all collections...',
    };
  }

  static String _getLibraryNoResults(String language) {
    return switch (language) {
      'id' => 'Tidak ada hasil ditemukan',
      'en' => 'No results found',
      'zh' => '未找到结果',
      'ja' => '結果が見つかりません',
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
      _ => 'Yellow',
    };
  }

  static String _getHighlightColorYellowDesc(String language) {
    return switch (language) {
      'id' => 'Favorit atau ayat penting',
      'en' => 'Favorite or important verses',
      'zh' => '收藏或重要经文',
      'ja' => 'お気に入りまたは重要な節',
      _ => 'Favorite or important verses',
    };
  }

  static String _getHighlightColorOrange(String language) {
    return switch (language) {
      'id' => 'Jingga',
      'en' => 'Orange',
      'zh' => '橙色',
      'ja' => 'オレンジ',
      _ => 'Orange',
    };
  }

  static String _getHighlightColorOrangeDesc(String language) {
    return switch (language) {
      'id' => 'Ayat yang menginspirasi atau memotivasi',
      'en' => 'Inspiring or motivating verses',
      'zh' => '鼓舞或激励的经文',
      'ja' => 'インスピレーションを与えるまたは動機付けする節',
      _ => 'Inspiring or motivating verses',
    };
  }

  static String _getHighlightColorPink(String language) {
    return switch (language) {
      'id' => 'Merah Muda',
      'en' => 'Pink',
      'zh' => '粉色',
      'ja' => 'ピンク',
      _ => 'Pink',
    };
  }

  static String _getHighlightColorPinkDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang cinta dan kasih sayang',
      'en' => 'Verses about love and compassion',
      'zh' => '关于爱与慈悲的经文',
      'ja' => '愛と慈悲についての節',
      _ => 'Verses about love and compassion',
    };
  }

  static String _getHighlightColorRed(String language) {
    return switch (language) {
      'id' => 'Merah',
      'en' => 'Red',
      'zh' => '红色',
      'ja' => '赤',
      _ => 'Red',
    };
  }

  static String _getHighlightColorRedDesc(String language) {
    return switch (language) {
      'id' => 'Ayat penting atau peringatan',
      'en' => 'Important verses or warnings',
      'zh' => '重要经文或警告',
      'ja' => '重要な節または警告',
      _ => 'Important verses or warnings',
    };
  }

  static String _getHighlightColorPurple(String language) {
    return switch (language) {
      'id' => 'Ungu',
      'en' => 'Purple',
      'zh' => '紫色',
      'ja' => '紫',
      _ => 'Purple',
    };
  }

  static String _getHighlightColorPurpleDesc(String language) {
    return switch (language) {
      'id' => 'Ayat untuk dihafal atau dipelajari',
      'en' => 'Verses to memorize or study',
      'zh' => '需要记忆或学习的经文',
      'ja' => '暗記または学習する節',
      _ => 'Verses to memorize or study',
    };
  }

  static String _getHighlightColorBlue(String language) {
    return switch (language) {
      'id' => 'Biru',
      'en' => 'Blue',
      'zh' => '蓝色',
      'ja' => '青',
      _ => 'Blue',
    };
  }

  static String _getHighlightColorBlueDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang pengetahuan atau hikmah',
      'en' => 'Verses about knowledge or wisdom',
      'zh' => '关于知识或智慧的经文',
      'ja' => '知識や知恵についての節',
      _ => 'Verses about knowledge or wisdom',
    };
  }

  static String _getHighlightColorCyan(String language) {
    return switch (language) {
      'id' => 'Cyan',
      'en' => 'Cyan',
      'zh' => '青色',
      'ja' => 'シアン',
      _ => 'Cyan',
    };
  }

  static String _getHighlightColorCyanDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang ketenangan atau kedamaian',
      'en' => 'Verses about tranquility or peace',
      'zh' => '关于宁静或和平的经文',
      'ja' => '静けさや平和についての節',
      _ => 'Verses about tranquility or peace',
    };
  }

  static String _getHighlightColorGreen(String language) {
    return switch (language) {
      'id' => 'Hijau',
      'en' => 'Green',
      'zh' => '绿色',
      'ja' => '緑',
      _ => 'Green',
    };
  }

  static String _getHighlightColorGreenDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang harapan atau keberhasilan',
      'en' => 'Verses about hope or success',
      'zh' => '关于希望或成功的经文',
      'ja' => '希望や成功についての節',
      _ => 'Verses about hope or success',
    };
  }

  static String _getHighlightColorTeal(String language) {
    return switch (language) {
      'id' => 'Teal',
      'en' => 'Teal',
      'zh' => '青绿色',
      'ja' => 'ティール',
      _ => 'Teal',
    };
  }

  static String _getHighlightColorTealDesc(String language) {
    return switch (language) {
      'id' => 'Ayat tentang alam atau ciptaan',
      'en' => 'Verses about nature or creation',
      'zh' => '关于自然或创造的经文',
      'ja' => '自然や創造についての節',
      _ => 'Verses about nature or creation',
    };
  }

  static String _getHighlightColorOther(String language) {
    return switch (language) {
      'id' => 'Lainnya',
      'en' => 'Other',
      'zh' => '其他',
      'ja' => 'その他',
      _ => 'Other',
    };
  }

  static String _getHighlightColorOtherDesc(String language) {
    return switch (language) {
      'id' => 'Kategori khusus kamu',
      'en' => 'Your custom category',
      'zh' => '您的自定义类别',
      'ja' => 'カスタムカテゴリ',
      _ => 'Your custom category',
    };
  }

  static String _getSelected(String language) {
    return switch (language) {
      'id' => 'terpilih',
      'en' => 'selected',
      'zh' => '已选择',
      'ja' => '選択済み',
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
      _ => 'Ayah',
    };
  }

  static String getReaderTitle(String language) {
    return switch (language) {
      'id' => 'Pembaca',
      'en' => 'Reader',
      'zh' => '阅读',
      'ja' => 'リーダー',
      _ => 'Reader',
    };
  }

  static String getReaderSelectHint(String language) {
    return switch (language) {
      'id' => 'Pilih surat, juz, atau halaman untuk membaca',
      'en' => 'Select a surah, juz, or page to read',
      'zh' => '选择章节、卷或页开始阅读',
      'ja' => 'スーラ、ジュズ、またはページを選んで読み始めてください',
      _ => 'Select a surah, juz, or page to read',
    };
  }

  static String getGoToAyahTooltip(String language) {
    return switch (language) {
      'id' => 'Ke ayat',
      'en' => 'Go to ayah',
      'zh' => '跳转到节',
      'ja' => '節へ移動',
      _ => 'Go to ayah',
    };
  }

  static String getGoToAyahSheetTitle(String language) {
    return switch (language) {
      'id' => 'Ke ayat berapa?',
      'en' => 'Go to which ayah?',
      'zh' => '跳转到第几节？',
      'ja' => 'どの節へ移動しますか？',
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
      _ => 'Start',
    };
  }

  static String getGoToAyahShortcutMiddle(String language) {
    return switch (language) {
      'id' => 'Tengah',
      'en' => 'Middle',
      'zh' => '中间',
      'ja' => '中間',
      _ => 'Middle',
    };
  }

  static String getGoToAyahShortcutEnd(String language) {
    return switch (language) {
      'id' => 'Akhir',
      'en' => 'End',
      'zh' => '末尾',
      'ja' => '末尾',
      _ => 'End',
    };
  }

  static String getGoToAyahShortcutKursi(String language) {
    return switch (language) {
      'id' => 'Ayat Kursi',
      'en' => 'Ayat al-Kursi',
      'zh' => '宝座节',
      'ja' => 'アーヤトゥル・クルスィー',
      _ => 'Ayat al-Kursi',
    };
  }

  static String formatGoToAyahJump(String language, int ayahNo) {
    return switch (language) {
      'id' => 'Loncat ke ayat $ayahNo',
      'en' => 'Jump to ayah $ayahNo',
      'zh' => '跳转到第 $ayahNo 节',
      'ja' => '第 $ayahNo 節へ移動',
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
          _ => 'Highlight',
        },
      'change_highlight' => switch (language) {
          'id' => 'Ubah sorotan',
          'en' => 'Change highlight',
          'zh' => '更改高亮',
          'ja' => 'ハイライトを変更',
          _ => 'Change highlight',
        },
      'add_note' => switch (language) {
          'id' => 'Tambah catatan',
          'en' => 'Add note',
          'zh' => '添加笔记',
          'ja' => 'メモを追加',
          _ => 'Add note',
        },
      'edit_note' => switch (language) {
          'id' => 'Edit catatan',
          'en' => 'Edit note',
          'zh' => '编辑笔记',
          'ja' => 'メモを編集',
          _ => 'Edit note',
        },
      'bookmark' => switch (language) {
          'id' => 'Simpan penanda',
          'en' => 'Bookmark',
          'zh' => '添加书签',
          'ja' => 'ブックマークに追加',
          _ => 'Bookmark',
        },
      'remove_bookmark' => switch (language) {
          'id' => 'Hapus penanda',
          'en' => 'Remove bookmark',
          'zh' => '移除书签',
          'ja' => 'ブックマークを解除',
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
      _ => 'Share',
    };
  }

  static String getSharePlayStoreCta(String language) {
    return switch (language) {
      'id' => 'Unduh gratis di Google Play',
      'en' => 'Get it free on Google Play',
      'zh' => '在 Google Play 免费下载',
      'ja' => 'Google Playで無料ダウンロード',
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
      _ => 'Read the Quran offline by Surah, Juz, or Page with translation',
    };
  }

  static String getSplashPleaseWait(String language) {
    return switch (language) {
      'id' => 'Mohon tunggu, menyiapkan aplikasi…',
      'en' => 'Please wait, getting things ready…',
      'zh' => '请稍候，正在准备…',
      'ja' => '準備中です。少々お待ちください…',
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
      _ => 'Welcome',
    };
  }

  static String getOnboardingLanguageHeadline(String language) {
    return switch (language) {
      'id' => 'Pilih bahasa kamu',
      'en' => 'Choose your language',
      'zh' => '选择您的语言',
      'ja' => '言語を選択',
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
          _ => 'Back',
        },
      'clear' => switch (language) {
          'id' => 'Hapus',
          'en' => 'Clear',
          'zh' => '清除',
          'ja' => 'クリア',
          _ => 'Clear',
        },
      'close' => switch (language) {
          'id' => 'Tutup',
          'en' => 'Close',
          'zh' => '关闭',
          'ja' => '閉じる',
          _ => 'Close',
        },
      'previous_ayah' => switch (language) {
          'id' => 'Ayat sebelumnya',
          'en' => 'Previous ayah',
          'zh' => '上一节',
          'ja' => '前の節',
          _ => 'Previous ayah',
        },
      'next_ayah' => switch (language) {
          'id' => 'Ayat berikutnya',
          'en' => 'Next ayah',
          'zh' => '下一节',
          'ja' => '次の節',
          _ => 'Next ayah',
        },
      'stop_recitation' => switch (language) {
          'id' => 'Hentikan tilawah',
          'en' => 'Stop recitation',
          'zh' => '停止诵读',
          'ja' => '朗読を停止',
          _ => 'Stop recitation',
        },
      'play' => switch (language) {
          'id' => 'Putar',
          'en' => 'Play',
          'zh' => '播放',
          'ja' => '再生',
          _ => 'Play',
        },
      'pause' => switch (language) {
          'id' => 'Jeda',
          'en' => 'Pause',
          'zh' => '暂停',
          'ja' => '一時停止',
          _ => 'Pause',
        },
      'stop' => switch (language) {
          'id' => 'Berhenti',
          'en' => 'Stop',
          'zh' => '停止',
          'ja' => '停止',
          _ => 'Stop',
        },
      'play_surah' => switch (language) {
          'id' => 'Putar surat',
          'en' => 'Play surah',
          'zh' => '播放章节',
          'ja' => 'スーラを再生',
          _ => 'Play surah',
        },
      'play_bismillah' => switch (language) {
          'id' => 'Putar Bismillah',
          'en' => 'Play Bismillah',
          'zh' => '播放 Bismillah',
          'ja' => 'Bismillahを再生',
          _ => 'Play Bismillah',
        },
      'select_all' => switch (language) {
          'id' => 'Pilih semua',
          'en' => 'Select all',
          'zh' => '全选',
          'ja' => 'すべて選択',
          _ => 'Select all',
        },
      'delete_selected' => switch (language) {
          'id' => 'Hapus yang dipilih',
          'en' => 'Delete selected',
          'zh' => '删除所选',
          'ja' => '選択項目を削除',
          _ => 'Delete selected',
        },
      'close_search' => switch (language) {
          'id' => 'Tutup pencarian',
          'en' => 'Close search',
          'zh' => '关闭搜索',
          'ja' => '検索を閉じる',
          _ => 'Close search',
        },
      'view_notes' => switch (language) {
          'id' => 'Lihat catatan',
          'en' => 'View notes',
          'zh' => '查看笔记',
          'ja' => 'メモを表示',
          _ => 'View notes',
        },
      'sort_and_filter' => switch (language) {
          'id' => 'Urutkan & filter',
          'en' => 'Sort & Filter',
          'zh' => '排序和筛选',
          'ja' => '並べ替えとフィルター',
          _ => 'Sort & Filter',
        },
      'delete_bookmark' => switch (language) {
          'id' => 'Hapus penanda',
          'en' => 'Delete bookmark',
          'zh' => '删除书签',
          'ja' => 'ブックマークを削除',
          _ => 'Delete bookmark',
        },
      'cancel_selection' => switch (language) {
          'id' => 'Batalkan pilihan',
          'en' => 'Cancel selection',
          'zh' => '取消选择',
          'ja' => '選択を解除',
          _ => 'Cancel selection',
        },
      'select_bookmarks' => switch (language) {
          'id' => 'Pilih penanda',
          'en' => 'Select bookmarks',
          'zh' => '选择书签',
          'ja' => 'ブックマークを選択',
          _ => 'Select bookmarks',
        },
      'clear_filter' => switch (language) {
          'id' => 'Hapus filter',
          'en' => 'Clear filter',
          'zh' => '清除筛选',
          'ja' => 'フィルターをクリア',
          _ => 'Clear filter',
        },
      'edit_note' => switch (language) {
          'id' => 'Edit catatan',
          'en' => 'Edit note',
          'zh' => '编辑笔记',
          'ja' => 'メモを編集',
          _ => 'Edit note',
        },
      'highlight_color_guide' => switch (language) {
          'id' => 'Panduan warna sorotan',
          'en' => 'Highlight color guide',
          'zh' => '高亮颜色指南',
          'ja' => 'ハイライト色のガイド',
          _ => 'Highlight color guide',
        },
      'change_color' => switch (language) {
          'id' => 'Ubah warna',
          'en' => 'Change color',
          'zh' => '更改颜色',
          'ja' => '色を変更',
          _ => 'Change color',
        },
      'search_all' => switch (language) {
          'id' => 'Cari semua',
          'en' => 'Search all',
          'zh' => '搜索全部',
          'ja' => 'すべて検索',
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
      _ => 'Recitation',
    };
  }

  static String _recReciter(String language) {
    return switch (language) {
      'id' => 'Qari',
      'en' => 'Reciter',
      'zh' => '诵读者',
      'ja' => '朗読者',
      _ => 'Reciter',
    };
  }

  static String _recSaveRecitationAudio(String language) {
    return switch (language) {
      'id' => 'Simpan audio tilawah',
      'en' => 'Save recitation audio',
      'zh' => '保存诵读音频',
      'ja' => '朗読音声を保存',
      _ => 'Save recitation audio',
    };
  }

  static String _recRecitationDownloads(String language) {
    return switch (language) {
      'id' => 'Unduhan Tilawah',
      'en' => 'Recitation Downloads',
      'zh' => '诵读下载',
      'ja' => '朗読のダウンロード',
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
      _ => 'SELECTED RECITER',
    };
  }

  static String _recSurahsSectionLabel(String language) {
    return switch (language) {
      'id' => '114 SURAH',
      'en' => '114 SURAHS',
      'zh' => '114 章',
      'ja' => '114 章',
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
        _ => '$size on device · no surahs saved yet',
      };
    }
    return switch (language) {
      'id' => '$size di perangkat · $savedCount/$total surah tersimpan',
      'en' => '$size on device · $savedCount/$total surahs saved',
      'zh' => '设备 $size · 已保存 $savedCount/$total 章',
      'ja' => '端末 $size · $savedCount/$total 章を保存済み',
      _ => '$size on device · $savedCount/$total surahs saved',
    };
  }

  static String _recSavedOnDevice(String language) {
    return switch (language) {
      'id' => 'Tersimpan di perangkat',
      'en' => 'Saved on device',
      'zh' => '已保存到设备',
      'ja' => '端末に保存済み',
      _ => 'Saved on device',
    };
  }

  static String _recNotSaved(String language) {
    return switch (language) {
      'id' => 'Belum tersimpan',
      'en' => 'Not saved',
      'zh' => '未保存',
      'ja' => '未保存',
      _ => 'Not saved',
    };
  }

  static String _recFailedRetry(String language) {
    return switch (language) {
      'id' => 'Gagal - ketuk untuk coba lagi',
      'en' => 'Failed - tap to retry',
      'zh' => '失败 - 点按重试',
      'ja' => '失敗 - タップして再試行',
      _ => 'Failed - tap to retry',
    };
  }

  static String _recSaveRetry(String language) {
    return switch (language) {
      'id' => 'Coba lagi',
      'en' => 'Retry',
      'zh' => '重试',
      'ja' => '再試行',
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
      _ => 'Save surah',
    };
  }

  static String _recSaveAll114(String language) {
    return switch (language) {
      'id' => 'Unduh semua surah',
      'en' => 'Download all surahs',
      'zh' => '下载全部章节',
      'ja' => '全章をダウンロード',
      _ => 'Download all surahs',
    };
  }

  static String _recCancelSaveAll(String language) {
    return switch (language) {
      'id' => 'Batalkan simpan semua',
      'en' => 'Cancel save all',
      'zh' => '取消全部保存',
      'ja' => 'すべての保存をキャンセル',
      _ => 'Cancel save all',
    };
  }

  static String _recRecommendedSmooth(String language) {
    return switch (language) {
      'id' => 'Untuk pemutaran offline tanpa jeda.',
      'en' => 'For offline playback without buffering.',
      'zh' => '离线播放，无需等待加载。',
      'ja' => 'オフライン再生で待ち時間なし。',
      _ => 'For offline playback without buffering.',
    };
  }

  static String _recStorageOnPhone(String language) {
    return switch (language) {
      'id' => 'Penyimpanan',
      'en' => 'Storage',
      'zh' => '存储',
      'ja' => 'ストレージ',
      _ => 'Storage',
    };
  }

  static String _recStoragePhoneDesc(String language) {
    return switch (language) {
      'id' => 'Setiap qari disimpan terpisah.',
      'en' => 'Each reciter is stored separately.',
      'zh' => '每位诵读者单独存储。',
      'ja' => '朗読者ごとに別々に保存されます。',
      _ => 'Each reciter is stored separately.',
    };
  }

  static String _recNoFilesSaved(String language) {
    return switch (language) {
      'id' => 'Belum ada unduhan.',
      'en' => 'No downloads yet.',
      'zh' => '尚无下载。',
      'ja' => 'まだダウンロードがありません。',
      _ => 'No downloads yet.',
    };
  }

  static String _recDeleteAllQuestion(String language) {
    return switch (language) {
      'id' => 'Hapus semua audio tilawah?',
      'en' => 'Delete all recitation audio?',
      'zh' => '删除所有诵读音频？',
      'ja' => 'すべての朗読音声を削除しますか？',
      _ => 'Delete all recitation audio?',
    };
  }

  static String _recSelectedForPlayback(String language) {
    return switch (language) {
      'id' => 'dipilih untuk pemutaran',
      'en' => 'selected for playback',
      'zh' => '已选用于播放',
      'ja' => '再生用に選択済み',
      _ => 'selected for playback',
    };
  }

  static String _recAllSurahsSaved(String language) {
    return switch (language) {
      'id' => 'Semua surah tersimpan — tilawah offline siap.',
      'en' => 'All surahs saved — ready for offline playback.',
      'zh' => '全部章节已保存，可离线播放。',
      'ja' => '全章保存済み — オフライン再生できます。',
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
      _ => '$saved/$total surahs saved',
    };
  }

  static String recReciterSeparateHeader(String name, String language) {
    return switch (language) {
      'id' => 'Audio qari disimpan terpisah.',
      'en' => 'Each reciter is stored separately.',
      'zh' => '每位诵读者单独存储。',
      'ja' => '朗読者ごとに別々に保存されます。',
      _ => 'Each reciter is stored separately.',
    };
  }

  static String recSavedForThisReciter(int saved, int total, String language) {
    return switch (language) {
      'id' => '$saved/$total surah',
      'en' => '$saved/$total surahs',
      'zh' => '$saved/$total 章',
      'ja' => '$saved/$total 章',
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
      _ => '$saved/$total surahs · $size',
    };
  }

  static String recOtherRecitersUseSpace(int count, String language) {
    return switch (language) {
      'id' => '+$count qari lain',
      'en' => '+$count other reciter(s)',
      'zh' => '另有 $count 位诵读者',
      'ja' => '他 $count 人の朗読者',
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
      _ => 'Saving surah $surahId ($done/$total)',
    };
  }

  static String recDeleteAllAudioForReciter(String name, String language) {
    return switch (language) {
      'id' => 'Hapus semua',
      'en' => 'Delete all',
      'zh' => '全部删除',
      'ja' => 'すべて削除',
      _ => 'Delete all',
    };
  }

  static String recDeleteAllRecitationAudioBtn(String size, String language) {
    return switch (language) {
      'id' => 'Hapus semua audio tilawah ($size)',
      'en' => 'Delete all recitation audio ($size)',
      'zh' => '删除所有诵读音频（$size）',
      'ja' => 'すべての朗読音声を削除（$size）',
      _ => 'Delete all recitation audio ($size)',
    };
  }

  static String recSurahsMarkedSaved(int count, String language) {
    return switch (language) {
      'id' => '$count surah ditandai tersimpan',
      'en' => '$count surahs marked saved',
      'zh' => '$count 章已标记保存',
      'ja' => '$count 章を保存済みとマーク',
      _ => '$count surahs marked saved',
    };
  }

  static String recDeleteReciterTitle(String name, String language) {
    return switch (language) {
      'id' => 'Hapus audio $name?',
      'en' => 'Delete $name audio?',
      'zh' => '删除 $name 的音频？',
      'ja' => '$name の音声を削除しますか？',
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
      _ => 'Downloading $done/$total',
    };
  }

  static String recError(Object error, String language) {
    return switch (language) {
      'id' => 'Kesalahan: $error',
      'en' => 'Error: $error',
      'zh' => '错误：$error',
      'ja' => 'エラー：$error',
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
      _ => 'p. $page',
    };
  }

  static String getWidgetContinueButton(int page, String language) {
    return switch (language) {
      'id' => 'Lanjutkan · Hal. $page',
      'zh' => '继续 · 第$page页',
      'ja' => '続き · $pageページ',
      _ => 'Continue · p. $page',
    };
  }

  static String getWidgetReadReflection(String language) {
    return switch (language) {
      'id' => 'Baca renungan',
      'zh' => '阅读思考',
      'ja' => '黙想を読む',
      _ => 'Read reflection',
    };
  }

  static String formatWidgetAyahPosition(int index, int total, String language) {
    return switch (language) {
      'id' => '$index dari $total ayat',
      'zh' => '第$index节，共$total节',
      'ja' => '$total節中$index節目',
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
      _ => 'Start reading',
    };
  }

  static String getWidgetStartReadingHint(String language) {
    return switch (language) {
      'id' => 'Posisi bacaan kamu akan muncul di sini',
      'zh' => '你的阅读位置会显示在这里',
      'ja' => 'あなたの読んでいる位置がここに表示されます',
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
      ('surah', _) => "You've read $percent% of this surah",
      ('juz', _) => "You've read $percent% of this juz",
      _ => 'Reading position: $percent% through the Quran',
    };
  }
}
