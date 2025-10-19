package com.sona.dev.data

import android.content.Context
import android.util.Log
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import com.sona.dev.StandaloneKeyboardApiService
import com.sona.dev.data.toPersonaChipModels
import com.sona.dev.data.toToneChipModels
import com.sona.dev.model.ToneChipModel
import com.sona.dev.model.PersonaChipModel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/**
 * Service to sync tone and persona data from Flutter app to keyboard extension
 */
object ToneAndPersonaSyncService {
    private const val TAG = "ToneAndPersonaSyncService"
    private const val PREFS_NAME = "tone_persona_cache"
    private const val KEY_TONES = "cached_tones"
    private const val KEY_PERSONAS = "cached_personas"
    private const val KEY_LAST_SYNC = "last_sync_timestamp"
    private const val KEY_LAST_API_FETCH = "last_api_fetch_timestamp"
    private const val KEY_API_FETCH_SUCCESS = "api_fetch_success"

    private val gson = Gson()

    // Cache duration constants
    private const val CACHE_DURATION_HOURS = 24L // 24 hours for regular cache
    private const val API_FETCH_INTERVAL_MINUTES = 15L // 15 minutes between API fetches
    
    // Guard to prevent multiple simultaneous API calls
    @Volatile
    private var isApiFetchInProgress = false

    /**
     * Sync tones from Flutter to native storage
     */
    fun syncTones(context: Context, tonesJson: String): Boolean {
        return try {
            // Check if we already have recent data to avoid unnecessary syncs
            if (hasRecentCachedData(context, maxAgeHours = 1)) {
                // Data is recent (within 1 hour), no need to sync
                return true
            }
            
            val tones = parseTonesFromJson(tonesJson)
            if (tones.isNotEmpty()) {
                val success = saveTonesToPreferences(context, tones)
                if (success) {
                    updateLastSyncTimestamp(context)
                }
                success
            } else {
                false
            }
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Force sync tones from Flutter to native storage (bypasses cache check)
     */
    fun forceSyncTones(context: Context, tonesJson: String): Boolean {
        return try {
            val tones = parseTonesFromJson(tonesJson)
            if (tones.isNotEmpty()) {
                val success = saveTonesToPreferences(context, tones)
                if (success) {
                    updateLastSyncTimestamp(context)
                }
                success
            } else {
                false
            }
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Sync personas from Flutter to native storage
     */
    fun syncPersonas(context: Context, personasJson: String): Boolean {
        return try {
            // Check if we already have recent data to avoid unnecessary syncs
            if (hasRecentCachedData(context, maxAgeHours = 1)) {
                // Data is recent (within 1 hour), no need to sync
                return true
            }
            
            val personas = parsePersonasFromJson(personasJson)
            if (personas.isNotEmpty()) {
                val success = savePersonasToPreferences(context, personas)
                if (success) {
                    updateLastSyncTimestamp(context)
                }
                success
            } else {
                false
            }
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Force sync personas from Flutter to native storage (bypasses cache check)
     */
    fun forceSyncPersonas(context: Context, personasJson: String): Boolean {
        return try {
            val personas = parsePersonasFromJson(personasJson)
            if (personas.isNotEmpty()) {
                val success = savePersonasToPreferences(context, personas)
                if (success) {
                    updateLastSyncTimestamp(context)
                }
                success
            } else {
                false
            }
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Sync both tones and personas in a single call
     */
    fun syncToneAndPersona(context: Context, tonesJson: String, personasJson: String): Boolean {
        return try {
            // Check if we already have recent data to avoid unnecessary syncs
            if (hasRecentCachedData(context, maxAgeHours = 1)) {
                // Data is recent (within 1 hour), no need to sync
                return true
            }
            
            val tonesSuccess = syncTones(context, tonesJson)
            val personasSuccess = syncPersonas(context, personasJson)

            tonesSuccess && personasSuccess
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Force sync both tones and personas in a single call (bypasses cache check)
     */
    fun forceSyncToneAndPersona(context: Context, tonesJson: String, personasJson: String): Boolean {
        return try {
            val tonesSuccess = forceSyncTones(context, tonesJson)
            val personasSuccess = forceSyncPersonas(context, personasJson)

            tonesSuccess && personasSuccess
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Get cached tones from native storage
     */
    fun getCachedTones(context: Context): List<ToneChipModel> {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val tonesJson = prefs.getString(KEY_TONES, "[]")
            parseTonesFromJson(tonesJson ?: "[]")
        } catch (e: Exception) {
            emptyList()
        }
    }

    /**
     * Get cached personas from native storage
     */
    fun getCachedPersonas(context: Context): List<PersonaChipModel> {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val personasJson = prefs.getString(KEY_PERSONAS, "[]")
            parsePersonasFromJson(personasJson ?: "[]")
        } catch (e: Exception) {
            emptyList()
        }
    }

    /**
     * Clear all cached tone and persona data
     */
    fun clearCachedData(context: Context): Boolean {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val editor = prefs.edit()
            editor.remove(KEY_TONES)
            editor.remove(KEY_PERSONAS)
            editor.remove(KEY_LAST_SYNC)
            val success = editor.commit()

            success
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Check if cached data exists and is recent
     */
    fun hasRecentCachedData(context: Context, maxAgeHours: Long = 24): Boolean {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val lastSync = prefs.getLong(KEY_LAST_SYNC, 0)
            val currentTime = System.currentTimeMillis()
            val maxAgeMs = maxAgeHours * 60 * 60 * 1000

            val hasRecentData = (currentTime - lastSync) < maxAgeMs

            hasRecentData
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Check if sync is needed based on data freshness
     * @param context Android context
     * @param maxAgeHours Maximum age of cached data in hours before sync is needed
     * @return true if sync is needed, false if data is fresh
     */
    fun shouldSyncData(context: Context, maxAgeHours: Long = 1): Boolean {
        return !hasRecentCachedData(context, maxAgeHours)
    }

    /**
     * Get the age of cached data in hours
     * @param context Android context
     * @return Age of cached data in hours, or -1 if no data exists
     */
    fun getCachedDataAge(context: Context): Long {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val lastSync = prefs.getLong(KEY_LAST_SYNC, 0)
            
            if (lastSync == 0L) {
                -1L // No data exists
            } else {
                val currentTime = System.currentTimeMillis()
                val ageMs = currentTime - lastSync
                ageMs / (60 * 60 * 1000) // Convert to hours
            }
        } catch (e: Exception) {
            -1L
        }
    }

    /**
     * Get sync statistics for monitoring and debugging
     * @param context Android context
     * @return Map containing sync statistics
     */
    fun getSyncStatistics(context: Context): Map<String, Any> {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val lastSync = prefs.getLong(KEY_LAST_SYNC, 0)
            val tonesJson = prefs.getString(KEY_TONES, "[]")
            val personasJson = prefs.getString(KEY_PERSONAS, "[]")
            
            val tones = parseTonesFromJson(tonesJson ?: "[]")
            val personas = parsePersonasFromJson(personasJson ?: "[]")
            
            val currentTime = System.currentTimeMillis()
            val dataAge = if (lastSync > 0) (currentTime - lastSync) / (60 * 60 * 1000) else -1L
            
            mapOf(
                "lastSyncTimestamp" to lastSync,
                "dataAgeHours" to dataAge,
                "cachedTonesCount" to tones.size,
                "cachedPersonasCount" to personas.size,
                "hasRecentData" to hasRecentCachedData(context, 1),
                "shouldSync" to shouldSyncData(context, 1)
            )
        } catch (e: Exception) {
            mapOf(
                "error" to (e.message ?: "Unknown error"),
                "lastSyncTimestamp" to 0L,
                "dataAgeHours" to -1L,
                "cachedTonesCount" to 0,
                "cachedPersonasCount" to 0,
                "hasRecentData" to false,
                "shouldSync" to true
            )
        }
    }

    // Private helper methods

    private fun parseTonesFromJson(json: String): List<ToneChipModel> {
        return try {
            val type = object : TypeToken<List<ToneChipModel>>() {}.type
            gson.fromJson(json, type) ?: emptyList()
        } catch (e: Exception) {
            emptyList()
        }
    }

    private fun parsePersonasFromJson(json: String): List<PersonaChipModel> {
        return try {
            val type = object : TypeToken<List<PersonaChipModel>>() {}.type
            gson.fromJson(json, type) ?: emptyList()
        } catch (e: Exception) {
            emptyList()
        }
    }

    private fun saveTonesToPreferences(context: Context, tones: List<ToneChipModel>): Boolean {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val tonesJson = gson.toJson(tones)
            val editor = prefs.edit()
            editor.putString(KEY_TONES, tonesJson)
            editor.commit()
        } catch (e: Exception) {
            false
        }
    }

    private fun savePersonasToPreferences(
        context: Context,
        personas: List<PersonaChipModel>
    ): Boolean {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val personasJson = gson.toJson(personas)
            val editor = prefs.edit()
            editor.putString(KEY_PERSONAS, personasJson)
            editor.commit()
        } catch (e: Exception) {
            false
        }
    }

    private fun updateLastSyncTimestamp(context: Context) {
        try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val editor = prefs.edit()
            editor.putLong(KEY_LAST_SYNC, System.currentTimeMillis())
            editor.apply()
        } catch (e: Exception) {
            Log.e(TAG, "Error updating last sync timestamp", e)
        }
    }

    // ==================== NEW API FETCHING METHODS ====================

    /**
     * Fetch tones and personas from API and cache them
     * This is the main method to get fresh data from the server
     */
    suspend fun fetchAndCacheFromApi(context: Context): Boolean = withContext(Dispatchers.IO) {
        return@withContext try {
            // Prevent multiple simultaneous API calls
            if (isApiFetchInProgress) {
                Log.d(TAG, "API fetch already in progress, skipping duplicate call")
                return@withContext false
            }
            
            isApiFetchInProgress = true
            Log.d(TAG, "Starting API fetch for tones and personas")
            
            val apiService = StandaloneKeyboardApiService(context)
            
            // Check if user is authenticated
            Log.d(TAG, "Checking authentication status...")
            val isAuthenticated = apiService.isAuthenticated()
            Log.d(TAG, "Authentication status: $isAuthenticated")
            
            if (!isAuthenticated) {
                Log.w(TAG, "User not authenticated, cannot fetch from API")
                isApiFetchInProgress = false
                return@withContext false
            }

            Log.d(TAG, "Making API call to fetchTonesAndPersonas...")
            val response = apiService.fetchTonesAndPersonas()
            Log.d(TAG, "API call completed. Response: ${if (response != null) "not null" else "null"}")
            
            if (response != null) {
                Log.d(TAG, "Response success: ${response.success}, message: ${response.message}")
            }
            
            if (response?.success == true) {
                Log.d(TAG, "API fetch successful, caching data")
                Log.d(TAG, "Response has ${response.data.tones.size} tones and ${response.data.personas.size} personas")
                
                // Convert API models to chip models
                Log.d(TAG, "Converting API models to chip models...")
                val toneChips = response.data.tones.toToneChipModels()
                val personaChips = response.data.personas.toPersonaChipModels()
                Log.d(TAG, "Converted to ${toneChips.size} tone chips and ${personaChips.size} persona chips")
                
                // Cache the data
                Log.d(TAG, "Saving data to preferences...")
                val tonesSuccess = saveTonesToPreferences(context, toneChips)
                val personasSuccess = savePersonasToPreferences(context, personaChips)
                Log.d(TAG, "Save results - tones: $tonesSuccess, personas: $personasSuccess")
                
                if (tonesSuccess && personasSuccess) {
                    updateLastApiFetchTimestamp(context, true)
                    updateLastSyncTimestamp(context)
                    Log.d(TAG, "Successfully cached ${toneChips.size} tones and ${personaChips.size} personas from API")
                    true
                } else {
                    Log.e(TAG, "Failed to cache API data locally - tones: $tonesSuccess, personas: $personasSuccess")
                    updateLastApiFetchTimestamp(context, false)
                    false
                }
            } else {
                Log.e(TAG, "API fetch failed: ${response?.message ?: "Response was null"}")
                if (response != null) {
                    Log.e(TAG, "Response success field: ${response.success}")
                }
                updateLastApiFetchTimestamp(context, false)
                false
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error fetching from API", e)
            Log.e(TAG, "Exception details: ${e.javaClass.simpleName}: ${e.message}")
            e.printStackTrace()
            updateLastApiFetchTimestamp(context, false)
            false
        } finally {
            // Always clear the progress flag
            isApiFetchInProgress = false
        }
    }

    /**
     * Get tones and personas with smart caching
     * 1. Check if cached data is fresh (< 15 minutes)
     * 2. If not fresh or last fetch failed, try to fetch from API
     * 3. If API fails or user not authenticated, use cached data
     * 4. If no cached data, return defaults
     */
    suspend fun getTonesAndPersonasWithSmartCache(context: Context): Pair<List<ToneChipModel>, List<PersonaChipModel>> = withContext(Dispatchers.IO) {
        return@withContext try {
            Log.d(TAG, "Getting tones and personas with smart cache")
            
            val cachedTones = getCachedTones(context)
            val cachedPersonas = getCachedPersonas(context)
            
            // Check if we should fetch from API
            if (shouldFetchFromApi(context)) {
                Log.d(TAG, "Cache is stale or API fetch needed, attempting API fetch")
                
                val apiSuccess = fetchAndCacheFromApi(context)
                
                if (apiSuccess) {
                    // Return fresh data from cache after API fetch
                    val freshTones = getCachedTones(context)
                    val freshPersonas = getCachedPersonas(context)
                    Log.d(TAG, "Returning fresh data from API: ${freshTones.size} tones, ${freshPersonas.size} personas")
                    Pair(freshTones, freshPersonas)
                } else {
                    Log.d(TAG, "API fetch failed, using cached data: ${cachedTones.size} tones, ${cachedPersonas.size} personas")
                    Pair(cachedTones, cachedPersonas)
                }
            } else {
                Log.d(TAG, "Using cached data: ${cachedTones.size} tones, ${cachedPersonas.size} personas")
                Pair(cachedTones, cachedPersonas)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error in smart cache logic", e)
            // Fallback to cached data
            Pair(getCachedTones(context), getCachedPersonas(context))
        }
    }

    /**
     * Background sync - non-blocking API fetch
     */
    fun syncInBackground(context: Context, scope: CoroutineScope) {
        scope.launch {
            try {
                Log.d(TAG, "syncInBackground called - checking if fetch needed...")
                if (shouldFetchFromApi(context)) {
                    Log.d(TAG, "Starting background sync")
                    fetchAndCacheFromApi(context)
                } else {
                    Log.d(TAG, "Background sync not needed - data is fresh or fetch in progress")
                }
            } catch (e: Exception) {
                Log.e(TAG, "Error in background sync", e)
            }
        }
    }

    /**
     * Check if we should fetch from API
     */
    private fun shouldFetchFromApi(context: Context): Boolean {
        return try {
            // Don't fetch if already in progress
            if (isApiFetchInProgress) {
                Log.d(TAG, "shouldFetchFromApi - API fetch already in progress")
                return false
            }
            
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val lastApiFetch = prefs.getLong(KEY_LAST_API_FETCH, 0)
            val lastApiSuccess = prefs.getBoolean(KEY_API_FETCH_SUCCESS, false)
            val currentTime = System.currentTimeMillis()
            
            Log.d(TAG, "shouldFetchFromApi - Current time: $currentTime")
            Log.d(TAG, "shouldFetchFromApi - Last API fetch: $lastApiFetch")
            Log.d(TAG, "shouldFetchFromApi - Last API success: $lastApiSuccess")
            Log.d(TAG, "shouldFetchFromApi - API fetch in progress: $isApiFetchInProgress")
            
            // If never fetched from API, try to fetch
            if (lastApiFetch == 0L) {
                Log.d(TAG, "Never fetched from API, should fetch")
                return true
            }
            
            val timeSinceLastFetch = currentTime - lastApiFetch
            val hoursSinceLastFetch = timeSinceLastFetch / (60 * 60 * 1000)
            Log.d(TAG, "shouldFetchFromApi - Hours since last fetch: $hoursSinceLastFetch")
            
            // If last fetch failed, always allow retry until success
            if (!lastApiSuccess) {
                Log.d(TAG, "Last API fetch failed, allowing retry immediately (waited ${hoursSinceLastFetch}h)")
                return true
            }
            
            // If last fetch was successful, check if it's time for refresh (15 minutes)
            val timeSinceLastFetchMinutes = timeSinceLastFetch / (60 * 1000)
            val shouldRefresh = timeSinceLastFetch > (API_FETCH_INTERVAL_MINUTES * 60 * 1000)
            Log.d(TAG, "Last API fetch was successful, should refresh: $shouldRefresh (waited ${timeSinceLastFetchMinutes}min, need ${API_FETCH_INTERVAL_MINUTES}min)")
            return shouldRefresh
        } catch (e: Exception) {
            Log.e(TAG, "Error checking if should fetch from API", e)
            true // Default to fetching if error
        }
    }

    /**
     * Update last API fetch timestamp and success status
     */
    private fun updateLastApiFetchTimestamp(context: Context, success: Boolean) {
        try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val editor = prefs.edit()
            editor.putLong(KEY_LAST_API_FETCH, System.currentTimeMillis())
            editor.putBoolean(KEY_API_FETCH_SUCCESS, success)
            editor.apply()
            Log.d(TAG, "Updated last API fetch timestamp, success: $success")
        } catch (e: Exception) {
            Log.e(TAG, "Error updating last API fetch timestamp", e)
        }
    }

    /**
     * Get cache age in hours
     */
    fun getCacheAgeHours(context: Context): Long {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val lastSync = prefs.getLong(KEY_LAST_SYNC, 0)
            
            if (lastSync == 0L) {
                -1L // No cache exists
            } else {
                val currentTime = System.currentTimeMillis()
                val ageMs = currentTime - lastSync
                ageMs / (60 * 60 * 1000) // Convert to hours
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error getting cache age", e)
            -1L
        }
    }

    /**
     * Get API fetch status info for debugging
     */
    fun getApiFetchStatus(context: Context): Map<String, Any> {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val lastApiFetch = prefs.getLong(KEY_LAST_API_FETCH, 0)
            val lastApiSuccess = prefs.getBoolean(KEY_API_FETCH_SUCCESS, false)
            val lastSync = prefs.getLong(KEY_LAST_SYNC, 0)
            
            mapOf(
                "lastApiFetch" to lastApiFetch,
                "lastApiSuccess" to lastApiSuccess,
                "lastSync" to lastSync,
                "shouldFetch" to shouldFetchFromApi(context),
                "cacheAge" to getCacheAgeHours(context)
            )
        } catch (e: Exception) {
            Log.e(TAG, "Error getting API fetch status", e)
            emptyMap()
        }
    }

    /**
     * Clear failed API state to force immediate retry - useful for debugging
     */
    fun clearFailedApiState(context: Context) {
        try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val editor = prefs.edit()
            editor.remove(KEY_LAST_API_FETCH)
            editor.remove(KEY_API_FETCH_SUCCESS)
            editor.apply()
            Log.d(TAG, "Cleared failed API state - next call will attempt immediately")
        } catch (e: Exception) {
            Log.e(TAG, "Error clearing failed API state", e)
        }
    }

    /**
     * Diagnostic method to check current state and force a test API call
     */
    suspend fun runDiagnostic(context: Context): String {
        return try {
            val sb = StringBuilder()
            sb.appendLine("=== TONE/PERSONA API DIAGNOSTIC ===")
            
            // Check authentication
            val apiService = StandaloneKeyboardApiService(context)
            val isAuth = apiService.isAuthenticated()
            sb.appendLine("Authentication: $isAuth")
            
            // Check cache status
            val status = getApiFetchStatus(context)
            sb.appendLine("Cache Status:")
            status.forEach { (key, value) ->
                sb.appendLine("  $key: $value")
            }
            
            // Check cached data
            val cachedTones = getCachedTones(context)
            val cachedPersonas = getCachedPersonas(context)
            sb.appendLine("Cached Data:")
            sb.appendLine("  Tones: ${cachedTones.size}")
            sb.appendLine("  Personas: ${cachedPersonas.size}")
            
            // Try a test API call if authenticated
            if (isAuth) {
                sb.appendLine("\n=== TESTING API CALL ===")
                
                // Clear failed state to ensure we can make the call
                sb.appendLine("Clearing any failed API state...")
                clearFailedApiState(context)
                
                val success = fetchAndCacheFromApi(context)
                sb.appendLine("Test API call result: $success")
                
                if (success) {
                    val newTones = getCachedTones(context)
                    val newPersonas = getCachedPersonas(context)
                    sb.appendLine("New cached data:")
                    sb.appendLine("  Tones: ${newTones.size}")
                    sb.appendLine("  Personas: ${newPersonas.size}")
                }
            } else {
                sb.appendLine("Skipping API test - not authenticated")
            }
            
            sb.toString()
        } catch (e: Exception) {
            "Diagnostic failed: ${e.message}"
        }
    }
}
