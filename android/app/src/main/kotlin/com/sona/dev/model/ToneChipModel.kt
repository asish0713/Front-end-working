package com.sona.dev.model

/**
 * Data class representing a tone selection chip in the keyboard interface.
 * This model is used for displaying and managing tone options that users can select
 * to customize the AI's response style or personality in their conversations.
 * 
 * @property id Unique identifier for the tone option
 * @property title Display name of the tone option
 * @property value Internal value used for API calls or processing
 * @property isSelected Whether this tone option is currently selected by the user
 * @property isEnabled Whether this tone option is available for selection
 */
data class ToneChipModel(
    /** Unique identifier for the tone option */
    val id: Int,
    /** Display name of the tone option */
    val title: String,
    /** Internal value used for API calls or processing */
    val value: String,
    /** Whether this tone option is currently selected by the user */
    var isSelected: Boolean = false,
    /** Whether this tone option is available for selection */
    var isEnabled: Boolean = false
)
