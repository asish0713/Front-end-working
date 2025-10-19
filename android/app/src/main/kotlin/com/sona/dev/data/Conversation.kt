package com.sona.dev.data

import org.json.JSONObject

/**
 * Data class representing a conversation entry from the AI service.
 * This class contains the response data from an AI conversation, including
 * the generated output, metadata about the prompt used, and identifiers
 * for tracking the conversation and specific output.
 * 
 * @property output The AI-generated response text
 * @property promptUsed The prompt or input that was used to generate this response
 * @property version Version identifier of the AI model or service used
 * @property conversationId Unique identifier for the conversation thread
 * @property outputId Unique identifier for this specific output within the conversation
 */
data class Conversation(
    /** The AI-generated response text */
    val output: String,
    /** The prompt or input that was used to generate this response */
    val promptUsed: String,
    /** Version identifier of the AI model or service used */
    val version: String,
    /** Unique identifier for the conversation thread */
    val conversationId: String,
    /** Unique identifier for this specific output within the conversation */
    val outputId: String
) {
    companion object {
        /**
         * Creates a Conversation instance from a JSON object.
         * 
         * @param obj The JSON object containing the conversation data
         * @return Conversation instance parsed from the JSON
         */
        fun fromJson(obj: JSONObject) = Conversation(
            output = obj.optString("output", ""),
            promptUsed = obj.optString("prompt_used", ""),
            version = obj.optString("version", ""),
            conversationId = obj.optString("conversationId", ""),
            outputId = obj.optString("outputId", "")
        )
    }
}
