package com.sona.dev.model

/**
 * Data class representing a message in the conversation history.
 * This model is used for displaying and managing individual messages within
 * a conversation thread, including navigation information for pagination.
 * 
 * @property conversationId Unique identifier for the conversation thread this message belongs to
 * @property output The actual message content or AI response text
 * @property outputId Unique identifier for this specific message within the conversation
 * @property isFirst Whether this is the first message in the conversation sequence
 * @property hasNext Whether there are more messages after this one in the sequence
 * @property hasPrevious Whether there are messages before this one in the sequence
 */
data class MessageModel(
    /** Unique identifier for the conversation thread this message belongs to */
    var conversationId: String,
    /** The actual message content or AI response text */
    val output: String,
    /** Unique identifier for this specific message within the conversation */
    var outputId: String,
    /** Whether this is the first message in the conversation sequence */
    val isFirst: Boolean,
    /** Whether there are more messages after this one in the sequence */
    val hasNext: Boolean,
    /** Whether there are messages before this one in the sequence */
    val hasPrevious: Boolean,
)