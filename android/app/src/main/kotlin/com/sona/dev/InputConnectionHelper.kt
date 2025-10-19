package com.sona.dev

import android.inputmethodservice.InputMethodService
import android.os.Build
import android.util.Log
import android.view.inputmethod.InputConnection

/**
 * Helper class to handle input connection operations
 */
class InputConnectionHelper(private val inputMethodService: InputMethodService) {
    
    companion object {
        private const val TAG = "InputConnectionHelper"
        
        // Text detection buffer sizes
        private const val LARGE_BUFFER_SIZE = 10000
        private const val MEDIUM_BUFFER_SIZE = 1000
        
        // Text detection flags
        private const val DEFAULT_FLAGS = 0
        private const val STYLES_FLAGS = InputConnection.GET_TEXT_WITH_STYLES
        
        // Text input constants
        private const val CURSOR_POSITION_OFFSET = 1
    }
    
    /**
     * Safely commit text to the input connection, handling API compatibility
     */
    fun commitText(text: String) {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.CUPCAKE) {
                inputMethodService.getCurrentInputConnection()?.commitText(text, CURSOR_POSITION_OFFSET)
            } else {
                // Fallback for older API levels
                inputMethodService.currentInputConnection?.commitText(text, CURSOR_POSITION_OFFSET)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error committing text: ${e.message}")
        }
    }

    /**
     * Safely delete surrounding text, handling API compatibility
     */
    fun deleteSurroundingText(beforeLength: Int, afterLength: Int) {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.CUPCAKE) {
                inputMethodService.getCurrentInputConnection()?.deleteSurroundingText(beforeLength, afterLength)
            } else {
                // Fallback for older API levels
                inputMethodService.currentInputConnection?.deleteSurroundingText(beforeLength, afterLength)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error deleting surrounding text: ${e.message}")
        }
    }

    /**
     * Get current text from input connection
     */
    fun getCurrentText(): String {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.CUPCAKE) {
                val inputConnection = inputMethodService.getCurrentInputConnection()
                if (inputConnection != null) {
                    // Try to get the full text using getTextBeforeCursor with a large number
                    // This should work even when text is selected
                    val fullText = inputConnection.getTextBeforeCursor(LARGE_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                    val afterText = inputConnection.getTextAfterCursor(LARGE_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                    val result = "$fullText$afterText"
                    
                    // If we still get empty result, try alternative method
                    if (result.isEmpty()) {
                        // Try getting text around cursor with different approach
                        val beforeText = inputConnection.getTextBeforeCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                        val afterTextAlt = inputConnection.getTextAfterCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                        "$beforeText$afterTextAlt"
                    } else {
                        result
                    }
                } else {
                    ""
                }
            } else {
                // Fallback for older API levels
                val inputConnection = inputMethodService.currentInputConnection
                val beforeText = inputConnection?.getTextBeforeCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                val afterText = inputConnection?.getTextAfterCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                "$beforeText$afterText"
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error getting current input text: ${e.message}")
            ""
        }
    }
    
    /**
     * Get the full text content from the input field
     * This method tries different approaches to get the complete text, including selected text
     */
    fun getFullTextContent(): String {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.CUPCAKE) {
                val inputConnection = inputMethodService.getCurrentInputConnection()
                if (inputConnection != null) {
                    // Method 1: Try to get all text before cursor (should include selected text)
                    val allTextBefore = inputConnection.getTextBeforeCursor(LARGE_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                    val allTextAfter = inputConnection.getTextAfterCursor(LARGE_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                    val combined = "$allTextBefore$allTextAfter"
                    
                    if (combined.isNotEmpty()) {
                        return combined
                    }
                    
                    // Method 2: Try with styles flag (better for selected text)
                    val beforeTextWithStyles = inputConnection.getTextBeforeCursor(LARGE_BUFFER_SIZE, STYLES_FLAGS) ?: ""
                    val afterTextWithStyles = inputConnection.getTextAfterCursor(LARGE_BUFFER_SIZE, STYLES_FLAGS) ?: ""
                    val combinedWithStyles = "$beforeTextWithStyles$afterTextWithStyles"
                    
                    if (combinedWithStyles.isNotEmpty()) {
                        return combinedWithStyles
                    }
                    
                    // Method 3: Try to get selected text specifically
                    val selectedText = inputConnection.getSelectedText(STYLES_FLAGS)?.toString() ?: ""
                    if (selectedText.isNotEmpty()) {
                        return selectedText
                    }
                    
                    // Method 4: Try with smaller buffer
                    val beforeText = inputConnection.getTextBeforeCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                    val afterText = inputConnection.getTextAfterCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) ?: ""
                    "$beforeText$afterText"
                } else {
                    ""
                }
            } else {
                ""
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error getting full text content: ${e.message}")
            ""
        }
    }
    
    /**
     * Generic function to try multiple text detection methods
     */
    private fun tryTextDetectionMethods(inputConnection: InputConnection): Boolean {
        val textDetectionMethods = listOf(
            { inputConnection.getTextBeforeCursor(LARGE_BUFFER_SIZE, DEFAULT_FLAGS) },
            { inputConnection.getTextAfterCursor(LARGE_BUFFER_SIZE, DEFAULT_FLAGS) },
            { inputConnection.getTextBeforeCursor(MEDIUM_BUFFER_SIZE, DEFAULT_FLAGS) },
            { inputConnection.getTextBeforeCursor(LARGE_BUFFER_SIZE, STYLES_FLAGS) },
            { inputConnection.getTextAfterCursor(LARGE_BUFFER_SIZE, STYLES_FLAGS) },
            { inputConnection.getSelectedText(STYLES_FLAGS) }
        )
        
        return textDetectionMethods.any { method ->
            try {
                val text = method()
                !text.isNullOrEmpty()
            } catch (e: Exception) {
                false
            }
        }
    }
    
    /**
     * Check if there is any text content in the input field, including selected text
     * This method is more robust for detecting text presence
     */
    fun hasAnyTextContent(): Boolean {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.CUPCAKE) {
                val inputConnection = inputMethodService.getCurrentInputConnection() ?: return false
                tryTextDetectionMethods(inputConnection)
            } else {
                false
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error checking for text content: ${e.message}")
            false
        }
    }
    
    /**
     * Get the current input connection for direct access
     */
    fun getCurrentInputConnection(): InputConnection? {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.CUPCAKE) {
                inputMethodService.getCurrentInputConnection()
            } else {
                inputMethodService.currentInputConnection
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error getting current input connection: ${e.message}")
            null
        }
    }
    
    /**
     * Delete all text in the input field by selecting all and replacing with empty string
     * This method is more reliable than deleteSurroundingText for complete text replacement
     */
    fun deleteAllText(): Boolean {
        return try {
            val inputConnection = getCurrentInputConnection() ?: return false
            
            // Get the full text content to determine the length
            val fullText = getFullTextContent()
            
            if (fullText.isNotEmpty()) {
                // Select all text and replace with empty string
                inputConnection.setSelection(0, fullText.length)
                inputConnection.commitText("", 1)
                true
            } else {
                // If we can't get the text, try to delete with large buffer
                deleteSurroundingText(10000, 10000)
                true
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error deleting all text: ${e.message}")
            false
        }
    }
}
