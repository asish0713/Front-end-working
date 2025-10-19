package com.sona.dev

import com.sona.dev.data.NearbyResponse
import com.sona.dev.data.ResultData
import org.json.JSONObject

/**
 * Data class representing the response from tone and persona API calls.
 * This response structure is used when the keyboard communicates with the service
 * to retrieve or update tone and persona settings for AI conversations.
 * 
 * @property message Status or informational message from the API response
 * @property result Optional ResultData containing the actual response payload
 */
data class TonePersonaResponse(
    /** Status or informational message from the API response */
    val message: String,
    /** Optional ResultData containing the actual response payload */
    val result: ResultData?
) {
    companion object {
        /**
         * Creates a TonePersonaResponse instance from a JSON object.
         * Note: This method returns a NearbyResponse for compatibility with existing code.
         * 
         * @param jsonObject The JSON object containing the response data
         * @return NearbyResponse instance parsed from the JSON (for compatibility)
         */
        fun fromJson(jsonObject: JSONObject): NearbyResponse {
            val message = jsonObject.optString("message", "")
            val result = jsonObject.optJSONObject("result")?.let { ResultData.fromJson(it) }
            return NearbyResponse(message = message, result = result)
        }
    }
}
