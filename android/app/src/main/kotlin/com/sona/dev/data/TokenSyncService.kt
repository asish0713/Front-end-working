package com.sona.dev

import android.content.Context
import android.content.Intent
import android.util.Log

/**
 * Service to sync auth tokens from Flutter app to keyboard extension
 */
object TokenSyncService {
    private const val TAG = "TokenSyncService"

    /**
     * Sync tokens directly to secure storage
     */
    fun syncTokens(context: Context, accessToken: String, refreshToken: String): Boolean {
        return try {
            Log.d(TAG, "Attempting to sync tokens. Access token length: ${accessToken.length}, Refresh token length: ${refreshToken.length}")
            
            val secureStorage = SecureStorageHelper(context)
            val success = secureStorage.storeAccessToken(accessToken) && 
                         secureStorage.storeRefreshToken(refreshToken)
            
            if (success) {
                Log.d(TAG, "Tokens synced successfully to secure storage")
                // Verify tokens were stored
                val storedAccessToken = secureStorage.getAccessToken()
                val storedRefreshToken = secureStorage.getRefreshToken()
                Log.d(TAG, "Verification - Stored access token: ${storedAccessToken != null}, Stored refresh token: ${storedRefreshToken != null}")
            } else {
                Log.e(TAG, "Failed to sync tokens to secure storage")
            }
            
            success
        } catch (e: Exception) {
            Log.e(TAG, "Error syncing tokens: ${e.message}")
            false
        }
    }

    /**
     * Clear tokens from secure storage
     */
    fun clearTokens(context: Context): Boolean {
        return try {
            val secureStorage = SecureStorageHelper(context)
            val success = secureStorage.clearAuthTokens()
            
            if (success) {
                Log.d(TAG, "Tokens cleared from secure storage")
            } else {
                Log.e(TAG, "Failed to clear tokens from secure storage")
            }
            
            success
        } catch (e: Exception) {
            Log.e(TAG, "Error clearing tokens: ${e.message}")
            false
        }
    }
}
