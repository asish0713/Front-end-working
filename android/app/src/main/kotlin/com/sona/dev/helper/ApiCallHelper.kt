package com.sona.dev

import android.content.Context
import android.util.Log
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.*
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONObject
import java.io.IOException

/**
 * Helper class to eliminate code duplication in API calls
 */
class ApiCallHelper(
    private val context: Context,
    private val client: OkHttpClient
) {
    companion object {
        private const val TAG = "ApiCallHelper"
    }

    private val jsonMediaType = "application/json; charset=utf-8".toMediaType()

    /**
     * Generic API call method that handles common logic
     */
    suspend fun <T> makeApiCall(
        endpoint: String,
        requestData: Map<String, Any>? = null,
        responseParser: (JSONObject) -> T,
        apiName: String,
        onTokenRefresh: suspend () -> Unit,
        method: String = "POST"
    ): T? = withContext(Dispatchers.IO) {
        try {
            Log.d(TAG, "Starting $apiName API call...")
            val accessToken = getAccessToken()
            if (accessToken.isNullOrEmpty()) {
                Log.e(TAG, "No access token available for $apiName")
                return@withContext null
            }

            val fullUrl = KeyboardConfig.getApiEndpoint(context, endpoint)
            Log.d(TAG, "$apiName API URL: $fullUrl")

            val builder = Request.Builder()
                .url(fullUrl)
                .addHeader("Authorization", "Bearer $accessToken")
                .addHeader("Content-Type", "application/json")

            if (method == "POST") {
                val requestBody = JSONObject().apply {
                    requestData?.forEach { (key, value) ->
                        when (value) {
                            is String -> put(key, value)
                            is Int -> put(key, value)
                            is Boolean -> put(key, value)
                            is Double -> put(key, value)
                            is Long -> put(key, value)
                            null -> put(key, JSONObject.NULL)
                            else -> put(key, value.toString())
                        }
                    }
                }.toString().toRequestBody(jsonMediaType)
                builder.post(requestBody)
                Log.d(TAG, "$apiName API request body: ${requestBody}")
            } else if (method == "GET") {
                builder.get()
                Log.d(TAG, "$apiName API using GET method")
            }

            val request = builder.build()
            Log.d(TAG, "$apiName API making HTTP request...")
            val response = client.newCall(request).execute()

            Log.d(TAG, "$apiName API response code: ${response.code}")
            Log.d(TAG, "$apiName API response message: ${response.message}")

            if (response.isSuccessful) {
                val responseBody = response.body?.string()
                Log.d(TAG, "$apiName API response body length: ${responseBody?.length ?: 0}")
                Log.d(TAG, "$apiName API response body: $responseBody")

                if (!responseBody.isNullOrEmpty()) {
                    Log.d(TAG, "$apiName API parsing JSON response...")
                    val jsonResponse = JSONObject(responseBody)
                    val result = responseParser(jsonResponse)
                    Log.d(TAG, "$apiName API parsing result: ${if (result != null) "success" else "failed"}")
                    return@withContext result
                } else {
                    Log.w(TAG, "$apiName API response body is empty")
                }
            } else {
                Log.e(TAG, "$apiName API call failed with code: ${response.code}")
                if (response.code == 401) {
                    Log.d(TAG, "Attempting token refresh due to 401 error")
                    onTokenRefresh()
                }
            }
            null
        } catch (e: IOException) {
            Log.e(TAG, "Network error in $apiName API: ${e.message}")
            null
        } catch (e: Exception) {
            Log.e(TAG, "Error calling $apiName API: ${e.message}")
            e.printStackTrace()
            null
        }
    }


    /**
     * Get access token from secure storage
     */
    private suspend fun getAccessToken(): String? {
        return try {
            val secureStorage = SecureStorageHelper(context)
            val accessToken = secureStorage.getAccessToken()
            
            Log.d(TAG, "Retrieved access token: ${accessToken != null}")
            if (accessToken != null) {
                Log.d(TAG, "Access token length: ${accessToken.length}")
            }
            
            accessToken
        } catch (e: Exception) {
            Log.e(TAG, "Error getting access token: ${e.message}")
            null
        }
    }
}
