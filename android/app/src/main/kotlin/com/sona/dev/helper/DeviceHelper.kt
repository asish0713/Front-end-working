package com.sona.dev.helper

import android.content.Context
import android.content.res.Configuration
import android.os.Build
import android.util.DisplayMetrics
import android.view.WindowManager
import com.sona.dev.KeyboardConstants
import com.sona.dev.KeyboardConstants.DEBUG_KEY_CONFIG_RESULT
import com.sona.dev.KeyboardConstants.DEBUG_KEY_DENSITY
import com.sona.dev.KeyboardConstants.DEBUG_KEY_DEVICE_TYPE
import com.sona.dev.KeyboardConstants.DEBUG_KEY_DISPLAY_RESULT
import com.sona.dev.KeyboardConstants.DEBUG_KEY_FOLD_STATE
import com.sona.dev.KeyboardConstants.DEBUG_KEY_HEIGHT_PX
import com.sona.dev.KeyboardConstants.DEBUG_KEY_IS_UNFOLDED
import com.sona.dev.KeyboardConstants.DEBUG_KEY_SCREEN_HEIGHT_DP
import com.sona.dev.KeyboardConstants.DEBUG_KEY_SCREEN_RESULT
import com.sona.dev.KeyboardConstants.DEBUG_KEY_SCREEN_WIDTH_DP
import com.sona.dev.KeyboardConstants.DEBUG_KEY_SUPPORT_FOLD_LAYOUT
import com.sona.dev.KeyboardConstants.DEBUG_KEY_WIDTH_PX
import com.sona.dev.KeyboardConstants.DEVICE_NAME_FOLD6
import com.sona.dev.KeyboardConstants.DEVICE_NAME_FOLD7
import com.sona.dev.KeyboardConstants.DEVICE_NAME_S25
import com.sona.dev.KeyboardConstants.DEVICE_NAME_S25_EDGE
import com.sona.dev.KeyboardConstants.DEVICE_NAME_S25_PLUS
import com.sona.dev.KeyboardConstants.DEVICE_NAME_S25_ULTRA
import com.sona.dev.KeyboardConstants.DEVICE_NAME_SAMSUNG_PREFIX
import com.sona.dev.KeyboardConstants.FOLD_DETECTION_MAJORITY_THRESHOLD
import com.sona.dev.KeyboardConstants.FOLD_DETECTION_SCORE_FOLDED
import com.sona.dev.KeyboardConstants.FOLD_DETECTION_SCORE_UNFOLDED
import com.sona.dev.KeyboardConstants.MANUFACTURER_SAMSUNG
import com.sona.dev.KeyboardConstants.MODEL_FOLD6
import com.sona.dev.KeyboardConstants.MODEL_FOLD7
import com.sona.dev.KeyboardConstants.MODEL_S25
import com.sona.dev.KeyboardConstants.MODEL_S25_EDGE
import com.sona.dev.KeyboardConstants.MODEL_S25_PLUS
import com.sona.dev.KeyboardConstants.MODEL_S25_ULTRA
import com.sona.dev.KeyboardConstants.SCREEN_WIDTH_DEFAULT_THRESHOLD
import com.sona.dev.KeyboardConstants.SCREEN_WIDTH_DEFINITELY_FOLDED
import com.sona.dev.KeyboardConstants.SCREEN_WIDTH_DEFINITELY_UNFOLDED
import com.sona.dev.KeyboardConstants.SCREEN_WIDTH_LANDSCAPE_UNFOLDED
import com.sona.dev.KeyboardConstants.SCREEN_WIDTH_PX_DEFINITELY_FOLDED
import com.sona.dev.KeyboardConstants.SCREEN_WIDTH_PX_DEFINITELY_UNFOLDED

object DeviceHelper {

    fun getSamsungDeviceName(): String {
        if (!Build.MANUFACTURER.uppercase().equals(MANUFACTURER_SAMSUNG)) {
            return "${Build.MANUFACTURER} ${Build.MODEL}"
        }

        val model = Build.MODEL.uppercase()

        return when {
            // ============================
            // Galaxy Z Fold series
            // ============================
            model.startsWith(MODEL_FOLD6) -> DEVICE_NAME_FOLD6
            model.startsWith(MODEL_FOLD7) -> DEVICE_NAME_FOLD7

            // ============================
            // Galaxy S25 series
            // ============================
            model.startsWith(MODEL_S25_EDGE) -> DEVICE_NAME_S25_EDGE
            model.startsWith(MODEL_S25_PLUS) -> DEVICE_NAME_S25_PLUS
            model.startsWith(MODEL_S25_ULTRA) -> DEVICE_NAME_S25_ULTRA
            model.startsWith(MODEL_S25) -> DEVICE_NAME_S25

            else -> "$DEVICE_NAME_SAMSUNG_PREFIX ${Build.MODEL}"
        }
    }

    fun isGalaxyZFold6(): Boolean = Build.MODEL.uppercase().startsWith(MODEL_FOLD6)
    fun isGalaxyZFold7(): Boolean = Build.MODEL.uppercase().startsWith(MODEL_FOLD7)
    fun isGalaxyS25Ultra(): Boolean = Build.MODEL.uppercase().startsWith(MODEL_S25_ULTRA)
    fun isGalaxyS25(): Boolean = Build.MODEL.uppercase().startsWith(MODEL_S25)
    fun isGalaxyS25Plus(): Boolean = Build.MODEL.uppercase().startsWith(MODEL_S25_PLUS)
    fun isGalaxyS25Edge(): Boolean = Build.MODEL.uppercase().startsWith(MODEL_S25_EDGE)

    /**
     * Check if the current device should use fold-specific layouts
     * This includes Samsung Fold 6, Fold 7, and Google Pixel Fold devices
     */
    fun shouldUseFoldLayout(): Boolean {
        return isGalaxyZFold7() || isGalaxyZFold6() || isGalaxyS25Ultra() || isGalaxyS25()
                || isGalaxyS25Plus() || isGalaxyS25Ultra() || isGalaxyS25Edge()
    }

    /**
     * Detect if the device is currently in folded or unfolded state (enhanced)
     * @param context Application context
     * @return true if unfolded, false if folded
     */
    fun isDeviceUnfolded(context: Context): Boolean {
        if (!shouldUseFoldLayout()) {
            return true // Standard devices are always unfolded
        }

        return detectFoldStateAdvanced(context)
    }

    /**
     * Advanced fold state detection using multiple methods
     * @param context Application context
     * @return true if unfolded, false if folded
     */
    private fun detectFoldStateAdvanced(context: Context): Boolean {
        // Method 1: Configuration-based detection
        val configResult = detectFoldStateByConfiguration(context)

        // Method 2: Display metrics-based detection
        val displayResult = detectFoldStateByDisplayMetrics(context)

        // Method 3: Screen size-based detection
        val screenResult = detectFoldStateByScreenSize(context)

        // Combine results with weighted scoring
        val unfoldedScore = listOf(
            if (configResult) FOLD_DETECTION_SCORE_UNFOLDED else FOLD_DETECTION_SCORE_FOLDED,
            if (displayResult) FOLD_DETECTION_SCORE_UNFOLDED else FOLD_DETECTION_SCORE_FOLDED,
            if (screenResult) FOLD_DETECTION_SCORE_UNFOLDED else FOLD_DETECTION_SCORE_FOLDED
        ).sum()

        // Majority wins (2 out of 3 methods agree)
        return unfoldedScore >= FOLD_DETECTION_MAJORITY_THRESHOLD
    }

    /**
     * Detect fold state using configuration
     */
    private fun detectFoldStateByConfiguration(context: Context): Boolean {
        val configuration = context.resources.configuration
        val screenWidthDp = configuration.screenWidthDp
        val screenHeightDp = configuration.screenHeightDp

        // Samsung Fold 7 specific thresholds
        // Unfolded: ~7.6" screen, typically 600+ dp width
        // Folded: ~6.2" screen, typically 400-500 dp width
        return when {
            screenWidthDp > SCREEN_WIDTH_DEFINITELY_UNFOLDED -> true  // Definitely unfolded
            screenWidthDp < SCREEN_WIDTH_DEFINITELY_FOLDED -> false // Definitely folded
            screenWidthDp > screenHeightDp && screenWidthDp > SCREEN_WIDTH_LANDSCAPE_UNFOLDED -> true // Landscape unfolded
            else -> screenWidthDp > SCREEN_WIDTH_DEFAULT_THRESHOLD // Default threshold
        }
    }

    /**
     * Detect fold state using display metrics
     */
    private fun detectFoldStateByDisplayMetrics(context: Context): Boolean {
        val windowManager = context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
        val displayMetrics = DisplayMetrics()
        windowManager.defaultDisplay.getMetrics(displayMetrics)

        val widthPx = displayMetrics.widthPixels
        val heightPx = displayMetrics.heightPixels
        val density = displayMetrics.density

        val widthDp = widthPx / density
        val heightDp = heightPx / density

        // Samsung Fold 7 specific pixel thresholds
        // Unfolded: ~2200x2480 pixels
        // Folded: ~1080x2480 pixels
        return when {
            widthPx > SCREEN_WIDTH_PX_DEFINITELY_UNFOLDED -> true  // Definitely unfolded
            widthPx < SCREEN_WIDTH_PX_DEFINITELY_FOLDED -> false // Definitely folded
            else -> widthDp > SCREEN_WIDTH_DEFAULT_THRESHOLD   // Use dp threshold
        }
    }

    /**
     * Detect fold state using screen size
     */
    private fun detectFoldStateByScreenSize(context: Context): Boolean {
        val configuration = context.resources.configuration
        val screenLayout = configuration.screenLayout and Configuration.SCREENLAYOUT_SIZE_MASK

        return when (screenLayout) {
            Configuration.SCREENLAYOUT_SIZE_LARGE,
            Configuration.SCREENLAYOUT_SIZE_XLARGE -> true  // Likely unfolded
            Configuration.SCREENLAYOUT_SIZE_NORMAL -> false // Likely folded
            else -> {
                // Fallback to width-based detection
                val screenWidthDp = configuration.screenWidthDp
                screenWidthDp > SCREEN_WIDTH_DEFAULT_THRESHOLD
            }
        }
    }

    /**
     * Get the current fold state as a string constant (with caching)
     * @param context Application context
     * @return KeyboardConstants.FOLD_STATE_UNFOLDED or KeyboardConstants.FOLD_STATE_FOLDED
     */
    fun getCurrentFoldState(context: Context): String {
        return if (isDeviceUnfolded(context)) {
            KeyboardConstants.FOLD_STATE_UNFOLDED
        } else {
            KeyboardConstants.FOLD_STATE_FOLDED
        }
    }

    /**
     * Get detailed fold state information for debugging and optimization
     * @param context Application context
     * @return Map containing detailed fold state information
     */
    fun getDetailedFoldStateInfo(context: Context): Map<String, Any> {
        val configuration = context.resources.configuration
        val windowManager = context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
        val displayMetrics = DisplayMetrics()
        windowManager.defaultDisplay.getMetrics(displayMetrics)

        val isUnfolded = isDeviceUnfolded(context)
        val configResult = detectFoldStateByConfiguration(context)
        val displayResult = detectFoldStateByDisplayMetrics(context)
        val screenResult = detectFoldStateByScreenSize(context)

        return mapOf(
            DEBUG_KEY_IS_UNFOLDED to isUnfolded,
            DEBUG_KEY_FOLD_STATE to if (isUnfolded) KeyboardConstants.FOLD_STATE_UNFOLDED else KeyboardConstants.FOLD_STATE_FOLDED,
            DEBUG_KEY_SCREEN_WIDTH_DP to configuration.screenWidthDp,
            DEBUG_KEY_SCREEN_HEIGHT_DP to configuration.screenHeightDp,
            DEBUG_KEY_WIDTH_PX to displayMetrics.widthPixels,
            DEBUG_KEY_HEIGHT_PX to displayMetrics.heightPixels,
            DEBUG_KEY_DENSITY to displayMetrics.density,
            DEBUG_KEY_CONFIG_RESULT to configResult,
            DEBUG_KEY_DISPLAY_RESULT to displayResult,
            DEBUG_KEY_SCREEN_RESULT to screenResult,
            DEBUG_KEY_DEVICE_TYPE to if (shouldUseFoldLayout()) KeyboardConstants.DEVICE_TYPE_FOLD else KeyboardConstants.DEVICE_TYPE_STANDARD,
            DEBUG_KEY_SUPPORT_FOLD_LAYOUT to shouldUseFoldLayout()
        )
    }

    /**
     * Check if fold state has changed since last check (for performance optimization)
     * @param context Application context
     * @param lastKnownState The last known fold state
     * @return true if fold state has changed, false otherwise
     */
    fun hasFoldStateChanged(context: Context, lastKnownState: String): Boolean {
        if (!shouldUseFoldLayout()) {
            return false // No changes for standard devices
        }

        val currentState = getCurrentFoldState(context)
        return currentState != lastKnownState
    }

    /**
     * Get the appropriate default layout for the current device and state
     * @param context Application context
     * @return Layout constant string
     */
    fun getDefaultLayoutForDevice(context: Context): String {
        return if (shouldUseFoldLayout()) {
            if (isDeviceUnfolded(context)) {
                KeyboardConstants.LAYOUT_FOLD7_UNFOLD_QWERTY
            } else {
                KeyboardConstants.LAYOUT_FOLD7_FOLD_QWERTY
            }
        } else {
            KeyboardConstants.LAYOUT_QWERTY
        }
    }

    /**
     * Get the appropriate layout for a specific mode on the current device
     * @param context Application context
     * @param mode The keyboard mode (qwerty, symbol, numeric, special)
     * @return Layout constant string
     */
    fun getLayoutForMode(context: Context, mode: String): String {
        val isUnfolded = isDeviceUnfolded(context)

        return if (shouldUseFoldLayout()) {
            when (mode) {
                KeyboardConstants.MODE_QWERTY -> if (isUnfolded) KeyboardConstants.LAYOUT_FOLD7_UNFOLD_QWERTY else KeyboardConstants.LAYOUT_FOLD7_FOLD_QWERTY
                KeyboardConstants.MODE_SYMBOL -> if (isUnfolded) KeyboardConstants.LAYOUT_FOLD7_UNFOLD_SYMBOL else KeyboardConstants.LAYOUT_FOLD7_FOLD_SYMBOL
                KeyboardConstants.MODE_NUMERIC -> if (isUnfolded) KeyboardConstants.LAYOUT_FOLD7_UNFOLD_NUMERIC else KeyboardConstants.LAYOUT_FOLD7_FOLD_NUMERIC
                KeyboardConstants.MODE_SPECIAL -> if (isUnfolded) KeyboardConstants.LAYOUT_FOLD7_UNFOLD_SPECIAL else KeyboardConstants.LAYOUT_FOLD7_FOLD_SPECIAL
                else -> if (isUnfolded) KeyboardConstants.LAYOUT_FOLD7_UNFOLD_QWERTY else KeyboardConstants.LAYOUT_FOLD7_FOLD_QWERTY
            }
        } else {
            when (mode) {
                KeyboardConstants.MODE_QWERTY -> KeyboardConstants.LAYOUT_QWERTY
                KeyboardConstants.MODE_SYMBOL -> KeyboardConstants.LAYOUT_QWERTY // Will be handled by mode switching
                KeyboardConstants.MODE_NUMERIC -> KeyboardConstants.LAYOUT_QWERTY // Will be handled by mode switching
                KeyboardConstants.MODE_SPECIAL -> KeyboardConstants.LAYOUT_QWERTY // Will be handled by mode switching
                else -> KeyboardConstants.LAYOUT_QWERTY
            }
        }
    }
}
