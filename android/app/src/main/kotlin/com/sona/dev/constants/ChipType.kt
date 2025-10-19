package com.sona.dev.constants

/**
 * Enum representing different types of chips in the keyboard
 */
enum class ChipType(val value: String) {
    TONE("Tone"),
    PERSONA("Persona");
    
    companion object {
        /**
         * Get chip type from string value
         */
        fun fromString(value: String): ChipType? {
            return values().find { it.value == value }
        }
    }
}

/**
 * Constants for chip configuration
 */
object ChipConstants {
    // Default values for API calls
    const val DEFAULT_TONE = "Neutral"
    const val DEFAULT_PERSONA = "Neutral"
}
