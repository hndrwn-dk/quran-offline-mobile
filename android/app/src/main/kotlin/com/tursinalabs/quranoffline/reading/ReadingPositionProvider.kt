package com.tursinalabs.quranoffline.reading

import android.content.ContentProvider
import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri

/**
 * Read-only: gives Ramadan Tracker the last reading position, as one row or none.
 *
 * Exported, so every app can reach [query]; the caller check there is the only gate.
 */
class ReadingPositionProvider : ContentProvider() {

    /** Runs at every app start, so it does no work. */
    override fun onCreate(): Boolean = true

    override fun query(
        uri: Uri,
        projection: Array<out String>?,
        selection: String?,
        selectionArgs: Array<out String>?,
        sortOrder: String?,
    ): Cursor {
        val cursor = MatrixCursor(ReadingPosition.COLUMNS, 1)
        val context = context ?: return cursor
        // Android checks that callingPackage really belongs to the calling app.
        if (!ReadingPosition.isAllowedCaller(context.packageName, callingPackage)) return cursor

        val prefs = context.getSharedPreferences(FLUTTER_PREFS, Context.MODE_PRIVATE)
        ReadingPosition.fromPrefs(prefs.all)?.let { cursor.addRow(it.toRow()) }
        return cursor
    }

    override fun getType(uri: Uri): String? = null

    override fun insert(uri: Uri, values: ContentValues?): Uri? = null

    override fun update(
        uri: Uri,
        values: ContentValues?,
        selection: String?,
        selectionArgs: Array<out String>?,
    ): Int = 0

    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = 0

    private companion object {
        /** File used by the shared_preferences plugin. */
        const val FLUTTER_PREFS = "FlutterSharedPreferences"
    }
}
