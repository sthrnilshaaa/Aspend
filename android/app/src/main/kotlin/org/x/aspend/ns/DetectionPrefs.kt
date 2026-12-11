package org.x.aspend.ns

import android.content.Context

/**
 * Native mirror of the Flutter "auto-detection" setting.
 *
 * The boot receiver, SMS receiver, notification listener and keep-alive service
 * all run without (or before) the Flutter engine, so they cannot read the Hive
 * setting. Flutter pushes the flag here via `setDetectionEnabled`, and every
 * background component checks it before doing any work.
 */
object DetectionPrefs {
    private const val PREFS_NAME = "AspendPrefs"
    private const val KEY_ENABLED = "auto_detection_enabled"

    fun isEnabled(context: Context): Boolean =
        context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .getBoolean(KEY_ENABLED, false)

    fun setEnabled(context: Context, enabled: Boolean) {
        context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .edit()
            .putBoolean(KEY_ENABLED, enabled)
            .apply()
    }
}
