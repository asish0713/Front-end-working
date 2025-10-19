package com.sona.dev.data
import org.json.JSONObject

/**
 * Data class representing the result data structure from API responses.
 * This class contains pagination information and the actual conversation data
 * when retrieving conversation history or AI responses from the service.
 * 
 * @property currentPosition Current position in the paginated results (0-based index)
 * @property totalOutputs Total number of outputs available in the result set
 * @property hasNext Whether there are more results after the current position
 * @property hasPrevious Whether there are results before the current position
 * @property isFirst Whether the current result is the first in the sequence
 * @property isLast Whether the current result is the last in the sequence
 * @property conversation Optional Conversation object containing the actual conversation data
 */
data class ResultData(
    /** Current position in the paginated results (0-based index) */
    val currentPosition: Int,
    /** Total number of outputs available in the result set */
    val totalOutputs: Int,
    /** Whether there are more results after the current position */
    val hasNext: Boolean,
    /** Whether there are results before the current position */
    val hasPrevious: Boolean,
    /** Whether the current result is the first in the sequence */
    val isFirst: Boolean,
    /** Whether the current result is the last in the sequence */
    val isLast: Boolean,
    /** Optional Conversation object containing the actual conversation data */
    val conversation: Conversation?
) {
    companion object {
        /**
         * Creates a ResultData instance from a JSON object.
         * 
         * @param obj The JSON object containing the result data
         * @return ResultData instance parsed from the JSON
         */
        fun fromJson(obj: JSONObject): ResultData {
            val conv = obj.optJSONObject("conversation")?.let { Conversation.fromJson(it) }
            return ResultData(
                currentPosition = obj.optInt("currentPosition", 0),
                totalOutputs = obj.optInt("totalOutputs", 0),
                hasNext = obj.optBoolean("hasNext", false),
                hasPrevious = obj.optBoolean("hasPrevious", false),
                isFirst = obj.optBoolean("isFirst", false),
                isLast = obj.optBoolean("isLast", false),
                conversation = conv
            )
        }
    }
}