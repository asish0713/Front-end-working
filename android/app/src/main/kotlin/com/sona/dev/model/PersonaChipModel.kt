package com.sona.dev.model

/**
 * Data class representing a persona selection chip in the keyboard interface.
 * This model is used for displaying and managing persona options that users can select
 * to customize the AI's personality or role in their conversations (e.g., professional,
 * casual, creative, etc.).
 * 
 * @property id Unique identifier for the persona option
 * @property title Display name of the persona option
 * @property value Internal value used for API calls or processing
 * @property isSelected Whether this persona option is currently selected by the user
 * @property isEnabled Whether this persona option is available for selection
 */
data class PersonaChipModel(
    /** Unique identifier for the persona option */
    val id: Int,
    /** Display name of the persona option */
    val title: String,
    /** Internal value used for API calls or processing */
    val value: String,
    /** Whether this persona option is currently selected by the user */
    var isSelected: Boolean = false,
    /** Whether this persona option is available for selection */
    var isEnabled: Boolean = false
)
