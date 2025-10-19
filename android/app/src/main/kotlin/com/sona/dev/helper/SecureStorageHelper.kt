package com.sona.dev

import android.content.Context
import android.util.Log
import androidx.security.crypto.EncryptedSharedPreferences
import androidx.security.crypto.MasterKey

/**
 * Secure storage helper using EncryptedSharedPreferences
 * Provides encrypted storage for sensitive data like auth tokens
 */
class SecureStorageHelper(context: Context) {
    companion object {
        private const val TAG = "SecureStorageHelper"
        private const val SECURE_PREFS_NAME = "secure_prefs"
        
        // Auth token keys
        private const val KEY_ACCESS_TOKEN = "access_token"
        private const val KEY_REFRESH_TOKEN = "refresh_token"
        
        // Configuration keys
        private const val KEY_API_BASE_URL = "api_base_url"
        private const val KEY_API_TIMEOUT = "api_timeout"
    }

    private val masterKey = MasterKey.Builder(context)
        .setKeyScheme(MasterKey.KeyScheme.AES256_GCM)
        .build()

    private val encryptedPrefs = EncryptedSharedPreferences.create(
        context,
        SECURE_PREFS_NAME,
        masterKey,
        EncryptedSharedPreferences.PrefKeyEncryptionScheme.AES256_SIV,
        EncryptedSharedPreferences.PrefValueEncryptionScheme.AES256_GCM
    )

    /**
     * Store access token securely
     */
    fun storeAccessToken(token: String): Boolean {
        return try {
            encryptedPrefs.edit().putString(KEY_ACCESS_TOKEN, token).apply()
            Log.d(TAG, "Access token stored securely")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Error storing access token: ${e.message}")
            false
        }
    }

    /**
     * Retrieve access token securely
     */
    fun getAccessToken(): String? {
        return try {
            encryptedPrefs.getString(KEY_ACCESS_TOKEN, null)
        } catch (e: Exception) {
            Log.e(TAG, "Error retrieving access token: ${e.message}")
            null
        }
    }

    /**
     * Store refresh token securely
     */
    fun storeRefreshToken(token: String): Boolean {
        return try {
            encryptedPrefs.edit().putString(KEY_REFRESH_TOKEN, token).apply()
            Log.d(TAG, "Refresh token stored securely")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Error storing refresh token: ${e.message}")
            false
        }
    }

    /**
     * Retrieve refresh token securely
     */
    fun getRefreshToken(): String? {
        return try {
            encryptedPrefs.getString(KEY_REFRESH_TOKEN, null)
        } catch (e: Exception) {
            Log.e(TAG, "Error retrieving refresh token: ${e.message}")
            null
        }
    }

    /**
     * Store API base URL securely
     */
    fun storeApiBaseUrl(url: String): Boolean {
        return try {
            encryptedPrefs.edit().putString(KEY_API_BASE_URL, url).apply()
            Log.d(TAG, "API base URL stored securely")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Error storing API base URL: ${e.message}")
            false
        }
    }

    /**
     * Retrieve API base URL securely
     */
    fun getApiBaseUrl(): String? {
        return try {
            encryptedPrefs.getString(KEY_API_BASE_URL, null)
        } catch (e: Exception) {
            Log.e(TAG, "Error retrieving API base URL: ${e.message}")
            null
        }
    }

    /**
     * Store API timeout securely
     */
    fun storeApiTimeout(timeoutSeconds: Long): Boolean {
        return try {
            encryptedPrefs.edit().putLong(KEY_API_TIMEOUT, timeoutSeconds).apply()
            Log.d(TAG, "API timeout stored securely")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Error storing API timeout: ${e.message}")
            false
        }
    }

    /**
     * Retrieve API timeout securely
     */
    fun getApiTimeout(): Long? {
        return try {
            val timeout = encryptedPrefs.getLong(KEY_API_TIMEOUT, -1)
            if (timeout != -1L) timeout else null
        } catch (e: Exception) {
            Log.e(TAG, "Error retrieving API timeout: ${e.message}")
            null
        }
    }

    /**
     * Clear all stored data
     */
    fun clearAllData(): Boolean {
        return try {
            encryptedPrefs.edit().clear().apply()
            Log.d(TAG, "All secure data cleared")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Error clearing secure data: ${e.message}")
            false
        }
    }

    /**
     * Clear only auth tokens
     */
    fun clearAuthTokens(): Boolean {
        return try {
            encryptedPrefs.edit()
                .remove(KEY_ACCESS_TOKEN)
                .remove(KEY_REFRESH_TOKEN)
                .apply()
            Log.d(TAG, "Auth tokens cleared")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Error clearing auth tokens: ${e.message}")
            false
        }
    }

    /**
     * Check if access token exists
     */
    fun hasAccessToken(): Boolean {
        return getAccessToken() != null
    }

    /**
     * Check if refresh token exists
     */
    fun hasRefreshToken(): Boolean {
        return getRefreshToken() != null
    }

    /**
     * Get all stored data as a map (for debugging purposes only)
     */
    fun getAllData(): Map<String, Any?> {
        return try {
            mapOf(
                "hasAccessToken" to hasAccessToken(),
                "hasRefreshToken" to hasRefreshToken(),
                "apiBaseUrl" to getApiBaseUrl(),
                "apiTimeout" to getApiTimeout()
            )
        } catch (e: Exception) {
            Log.e(TAG, "Error getting all data: ${e.message}")
            emptyMap()
        }
    }
}
