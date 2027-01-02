package com.tursinalabs.quranoffline.reading

import com.tursinalabs.quranoffline.reading.ReadingPosition.Companion.fromPrefs
import com.tursinalabs.quranoffline.reading.ReadingPosition.Companion.isAllowedCaller
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class ReadingPositionTest {

    /** Saved preferences as Flutter writes them: integers are Longs. */
    private fun prefs(type: String, id: Long, ayah: Long?, surah: Long?): Map<String, Any> =
        buildMap {
            put("flutter.last_read_position_type", type)
            put("flutter.last_read_position_id", id)
            ayah?.let { put("flutter.last_read_position_ayahNo", it) }
            surah?.let { put("flutter.last_read_position_surahId", it) }
        }

    @Test
    fun surahWithAyah() = assertEquals(
        ReadingPosition("ayah", surah = 2, ayah = 142),
        fromPrefs(prefs("surah", 2L, 142L, null)),
    )

    @Test
    fun surahWithoutAyahStartsAtOne() = assertEquals(
        ReadingPosition("ayah", surah = 18, ayah = 1),
        fromPrefs(prefs("surah", 18L, null, null)),
    )

    @Test
    fun mushafIsThePageNotItsFirstAyah() = assertEquals(
        ReadingPosition("page", page = 26),
        fromPrefs(prefs("page", 26L, 170L, 2L)),
    )

    @Test
    fun juzWithAyah() = assertEquals(
        ReadingPosition("ayah", surah = 2, ayah = 200, juz = 2),
        fromPrefs(prefs("juz", 2L, 200L, 2L)),
    )

    @Test
    fun juzNotScrolled() = assertEquals(
        ReadingPosition("juz", juz = 2),
        fromPrefs(prefs("juz", 2L, null, null)),
    )

    @Test
    fun juzWithAyahButNoSurahIsTheJuz() = assertEquals(
        ReadingPosition("juz", juz = 2),
        fromPrefs(prefs("juz", 2L, 200L, null)),
    )

    /** surah_in_juz stores the surah in _id and the juz in _surahId. */
    @Test
    fun surahInJuzKeepsTheJuz() = assertEquals(
        ReadingPosition("ayah", surah = 2, ayah = 1, juz = 2),
        fromPrefs(prefs("surah_in_juz", 2L, null, 2L)),
    )

    @Test
    fun badValuesGiveNothing() {
        assertNull(fromPrefs(emptyMap<String, Any>()))
        assertNull(fromPrefs(prefs("surah", 0L, 1L, null)))
        assertNull(fromPrefs(prefs("surah", 115L, 1L, null)))
        assertNull(fromPrefs(prefs("surah", 2L, 287L, null)))
        assertNull(fromPrefs(prefs("surah", 2L, 0L, null)))
        assertNull(fromPrefs(prefs("page", 0L, null, null)))
        assertNull(fromPrefs(prefs("page", 605L, null, null)))
        assertNull(fromPrefs(prefs("juz", 31L, null, null)))
        assertNull(fromPrefs(prefs("surah_in_juz", 2L, 1L, 31L)))
        assertNull(fromPrefs(prefs("video", 1L, null, null)))
        // Past Int range: must not wrap around into a valid number.
        assertNull(fromPrefs(prefs("page", (1L shl 32) + 26L, null, null)))
    }

    @Test
    fun wrongTypesGiveNothing() {
        assertNull(
            fromPrefs(
                mapOf(
                    "flutter.last_read_position_type" to "page",
                    "flutter.last_read_position_id" to "26",
                ),
            ),
        )
        assertNull(
            fromPrefs(
                mapOf(
                    "flutter.last_read_position_type" to "surah",
                    "flutter.last_read_position_id" to 2L,
                    "flutter.last_read_position_ayahNo" to "142",
                ),
            ),
        )
    }

    @Test
    fun rowMatchesColumns() {
        assertArrayEquals(
            arrayOf("v", "kind", "surah", "ayah", "page", "juz"),
            ReadingPosition.COLUMNS,
        )
        assertArrayEquals(
            arrayOf<Any?>(1, "page", null, null, 26, null),
            ReadingPosition("page", page = 26).toRow(),
        )
        assertArrayEquals(
            arrayOf<Any?>(1, "ayah", 2, 200, null, 3),
            ReadingPosition("ayah", surah = 2, ayah = 200, juz = 3).toRow(),
        )
    }

    @Test
    fun onlyTheMatchingAppMayCall() {
        val store = "com.tursinalabs.quranoffline"
        assertTrue(isAllowedCaller(store, "com.tursinalabs.ramadan.tracker"))
        assertTrue(isAllowedCaller("$store.dev", "com.tursinalabs.ramadan.tracker.dev"))
        assertFalse(isAllowedCaller(store, "com.tursinalabs.ramadan.tracker.dev"))
        assertFalse(isAllowedCaller("$store.dev", "com.tursinalabs.ramadan.tracker"))
        assertFalse(isAllowedCaller(store, "com.example.other"))
        assertFalse(isAllowedCaller(store, null))
    }
}
