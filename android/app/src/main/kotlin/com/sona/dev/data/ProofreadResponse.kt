package com.sona.dev

import org.json.JSONObject

/**
 * Response model for proofread API calls
 * Matches the structure returned by the API: {"output":"Hi", "prompt_used": "...", "version":"proofread-v1"}
 */
data class ProofreadResponse(
    val output: String,
    val promptUsed: String?,
    val version: String?,
    val conversationId: String?,
) {
    companion object {
        /**
         * Parse JSON response to ProofreadResponse
         */
        fun fromJson(jsonObject: JSONObject): ProofreadResponse {
            return ProofreadResponse(
                output = jsonObject.optString("output", ""),
                promptUsed = jsonObject.optString("prompt_used", null).takeIf { it.isNotEmpty() },
                version = jsonObject.optString("version", null).takeIf { it.isNotEmpty() },
                conversationId = jsonObject.optString("conversationId", null)
                    .takeIf { it.isNotEmpty() }
            )
        }
    }
}
