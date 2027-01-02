package com.tursinalabs.quranoffline.reading

/**
 * Last reading position, taken from the preferences `LastReadNotifier` (Dart) saves.
 *
 * [kind] says which fields are set: "ayah" ([surah], [ayah], and [juz] when read by juz),
 * "page" ([page], Mushaf) or "juz" ([juz], opened but not scrolled).
 */
data class ReadingPosition(
    val kind: String,
    val surah: Int? = null,
    val ayah: Int? = null,
    val page: Int? = null,
    val juz: Int? = null,
) {
    /** Values in the order of [COLUMNS]. */
    fun toRow(): Array<Any?> = arrayOf(VERSION, kind, surah, ayah, page, juz)

    companion object {
        const val VERSION = 1
        val COLUMNS = arrayOf("v", "kind", "surah", "ayah", "page", "juz")

        private const val KEY = "flutter.last_read_position"
        private const val OWN_PACKAGE = "com.tursinalabs.quranoffline"
        private const val CALLER_PACKAGE = "com.tursinalabs.ramadan.tracker"

        private val SURAHS = 1L..114L
        private val AYAHS = 1L..286L
        private val PAGES = 1L..604L
        private val JUZS = 1L..30L

        /** Null when nothing was read yet or a saved value is not usable. */
        fun fromPrefs(prefs: Map<String, *>): ReadingPosition? {
            // A present value of the wrong type is damage, not "not saved".
            for (key in listOf("${KEY}_id", "${KEY}_ayahNo", "${KEY}_surahId")) {
                val value = prefs[key]
                if (value != null && value !is Long) return null
            }
            val id = prefs["${KEY}_id"] as Long? ?: return null
            val ayah = prefs["${KEY}_ayahNo"] as Long?
            val surahId = prefs["${KEY}_surahId"] as Long?

            return when (prefs["${KEY}_type"]) {
                "surah" -> ayahPosition(surah = id, ayah = ayah ?: 1L)
                // The saved ayah is only the first one on the page.
                "page" -> id.within(PAGES)?.let { ReadingPosition("page", page = it) }
                "juz" -> {
                    val juz = id.within(JUZS) ?: return null
                    if (ayah == null || surahId == null) {
                        ReadingPosition("juz", juz = juz)
                    } else {
                        ayahPosition(surahId, ayah)?.copy(juz = juz)
                    }
                }
                // Here _id is the surah and _surahId is the juz.
                "surah_in_juz" -> {
                    val juz = surahId?.within(JUZS) ?: return null
                    ayahPosition(surah = id, ayah = ayah ?: 1L)?.copy(juz = juz)
                }
                else -> null
            }
        }

        /** Ramadan Tracker only. A DEV build (package suffix) pairs only with a DEV build. */
        fun isAllowedCaller(ownPackage: String, caller: String?): Boolean =
            caller == CALLER_PACKAGE + ownPackage.removePrefix(OWN_PACKAGE)

        private fun ayahPosition(surah: Long, ayah: Long): ReadingPosition? {
            val s = surah.within(SURAHS) ?: return null
            val a = ayah.within(AYAHS) ?: return null
            return ReadingPosition("ayah", surah = s, ayah = a)
        }

        private fun Long.within(range: LongRange): Int? = if (this in range) toInt() else null
    }
}
