package com.sona.dev.helper

import android.content.Context
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.Log
import android.view.HapticFeedbackConstants
import android.view.View
import com.sona.dev.KeyboardConstants.PREF_KEY_ENABLE_HAPTIC_FEEDBACK
import com.sona.dev.KeyboardConstants.KEYBOARD_SETTINGS_KEY

/**
 * Helper class for managing haptic feedback across the keyboard
 */
class HapticFeedbackHelper(private val context: Context) {
    
    companion object {
        private const val TAG = "HapticFeedbackHelper"
        
        // Haptic feedback intensities
        private const val LIGHT_HAPTIC_DURATION = 10L
        private const val MEDIUM_HAPTIC_DURATION = 20L
        private const val STRONG_HAPTIC_DURATION = 30L
        
        // Scroll haptic feedback settings
        private const val SCROLL_HAPTIC_DURATION = 25L // Increased duration for more noticeable feedback
        private const val SCROLL_HAPTIC_AMPLITUDE = 100 // 0-255, increased intensity for better feel
    }
    
    private val vibrator: Vibrator? by lazy {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val vibratorManager = context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
            vibratorManager.defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            context.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
        }
    }
    
    private var isHapticEnabled: Boolean = true
    
    init {
        updateHapticSettings()
    }
    
    /**
     * Update haptic feedback settings from preferences
     */
    fun updateHapticSettings() {
        val prefs = context.getSharedPreferences(KEYBOARD_SETTINGS_KEY, Context.MODE_PRIVATE)
        isHapticEnabled = prefs.getBoolean(PREF_KEY_ENABLE_HAPTIC_FEEDBACK, true)
        Log.d(TAG, "Haptic feedback enabled: $isHapticEnabled")
    }
    
    /**
     * Provide light haptic feedback for subtle interactions
     */
    fun lightHaptic() {
        if (!isHapticEnabled) return
        
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator?.vibrate(VibrationEffect.createOneShot(LIGHT_HAPTIC_DURATION, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                @Suppress("DEPRECATION")
                vibrator?.vibrate(LIGHT_HAPTIC_DURATION)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error providing light haptic feedback", e)
        }
    }
    
    /**
     * Provide medium haptic feedback for standard interactions
     */
    fun mediumHaptic() {
        Log.d(TAG, "mediumHaptic() called - isHapticEnabled: $isHapticEnabled, vibrator: $vibrator")
        if (!isHapticEnabled) {
            Log.d(TAG, "Haptic feedback disabled, skipping medium haptic")
            return
        }
        
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                Log.d(TAG, "Using VibrationEffect.createOneShot($MEDIUM_HAPTIC_DURATION, DEFAULT_AMPLITUDE)")
                vibrator?.vibrate(VibrationEffect.createOneShot(MEDIUM_HAPTIC_DURATION, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                Log.d(TAG, "Using legacy vibrate($MEDIUM_HAPTIC_DURATION)")
                @Suppress("DEPRECATION")
                vibrator?.vibrate(MEDIUM_HAPTIC_DURATION)
            }
            Log.d(TAG, "Medium haptic feedback triggered successfully")
        } catch (e: Exception) {
            Log.e(TAG, "Error providing medium haptic feedback", e)
        }
    }
    
    /**
     * Provide strong haptic feedback for important interactions
     */
    fun strongHaptic() {
        if (!isHapticEnabled) return
        
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator?.vibrate(VibrationEffect.createOneShot(STRONG_HAPTIC_DURATION, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                @Suppress("DEPRECATION")
                vibrator?.vibrate(STRONG_HAPTIC_DURATION)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error providing strong haptic feedback", e)
        }
    }
    
    /**
     * Provide haptic feedback specifically for scrolling interactions
     */
    fun scrollHaptic() {
        Log.d(TAG, "scrollHaptic() called - isHapticEnabled: $isHapticEnabled, vibrator: $vibrator")
        if (!isHapticEnabled) {
            Log.d(TAG, "Haptic feedback disabled, skipping scroll haptic")
            return
        }
        
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                Log.d(TAG, "Using VibrationEffect.createOneShot($SCROLL_HAPTIC_DURATION, $SCROLL_HAPTIC_AMPLITUDE)")
                vibrator?.vibrate(VibrationEffect.createOneShot(SCROLL_HAPTIC_DURATION, SCROLL_HAPTIC_AMPLITUDE))
            } else {
                Log.d(TAG, "Using legacy vibrate($SCROLL_HAPTIC_DURATION)")
                @Suppress("DEPRECATION")
                vibrator?.vibrate(SCROLL_HAPTIC_DURATION)
            }
            Log.d(TAG, "Scroll haptic feedback triggered successfully")
        } catch (e: Exception) {
            Log.e(TAG, "Error providing scroll haptic feedback", e)
        }
    }
}
