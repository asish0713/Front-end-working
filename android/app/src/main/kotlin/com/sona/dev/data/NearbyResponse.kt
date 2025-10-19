package com.sona.dev.data

import org.json.JSONObject

/**
 * Data class representing the response from a nearby device or service API call.
 * This response structure is used when the keyboard communicates with nearby devices
 * or services to retrieve conversation data or other information.
 * 
 * @property message Status or informational message from the API response
 * @property result Optional ResultData containing the actual response payload
 */
data class NearbyResponse(
    /** Status or informational message from the API response */
    val message: String,
    /** Optional ResultData containing the actual response payload */
    val result: ResultData?
) {
    companion object {
        /**
         * Creates a NearbyResponse instance from a JSON object.
         * 
         * @param jsonObject The JSON object containing the response data
         * @return NearbyResponse instance parsed from the JSON
         */
        fun fromJson(jsonObject: JSONObject): NearbyResponse {
            val message = jsonObject.optString("message", "")
            val result = jsonObject.optJSONObject("result")?.let { ResultData.fromJson(it) }
            return NearbyResponse(message = message, result = result)
        }
    }
}
