package com.sona.dev.helper

import android.util.Log
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView

/**
 * Scroll listener that provides haptic feedback during chip list scrolling
 */
class ChipScrollListener(
    private val hapticHelper: HapticFeedbackHelper,
    private val adapterName: String
) : RecyclerView.OnScrollListener() {
    
    companion object {
        private const val TAG = "ChipScrollListener"
        private const val SCROLL_THRESHOLD = 20 // Reduced threshold for more responsive feedback
        private const val HAPTIC_COOLDOWN_MS = 50L // Reduced cooldown for smoother feedback
        private const val POSITION_CHANGE_THRESHOLD = 0.3f // Trigger when 30% of item is scrolled
    }
    
    private var lastHapticTime = 0L
    private var lastScrollPosition = 0
    private var lastScrollOffset = 0f
    private var isUserScrolling = false
    private var totalScrollDistance = 0
    
    override fun onScrollStateChanged(recyclerView: RecyclerView, newState: Int) {
        super.onScrollStateChanged(recyclerView, newState)
        
        when (newState) {
            RecyclerView.SCROLL_STATE_DRAGGING -> {
                // User started scrolling
                isUserScrolling = true
                Log.d(TAG, "$adapterName - User started scrolling")
            }
            RecyclerView.SCROLL_STATE_IDLE -> {
                // Scrolling stopped
                isUserScrolling = false
                Log.d(TAG, "$adapterName - Scrolling stopped")
            }
            RecyclerView.SCROLL_STATE_SETTLING -> {
                // Scrolling is settling (fling)
                Log.d(TAG, "$adapterName - Scrolling settling")
            }
        }
    }
    
    override fun onScrolled(recyclerView: RecyclerView, dx: Int, dy: Int) {
        super.onScrolled(recyclerView, dx, dy)
        
        // Only provide haptic feedback during user scrolling
        if (!isUserScrolling) return
        
        val layoutManager = recyclerView.layoutManager as? LinearLayoutManager ?: return
        val currentPosition = layoutManager.findFirstVisibleItemPosition()
        val currentOffset = layoutManager.findViewByPosition(currentPosition)?.left?.toFloat() ?: 0f
        
        // Accumulate scroll distance for smoother feedback
        totalScrollDistance += kotlin.math.abs(dx)
        
        // Check haptic cooldown to avoid excessive feedback
        val currentTime = System.currentTimeMillis()
        if (currentTime - lastHapticTime < HAPTIC_COOLDOWN_MS) return
        
        // Trigger haptic feedback based on multiple conditions:
        // 1. Position changed (new item visible)
        // 2. Significant scroll distance accumulated
        // 3. Significant offset change within same position
        val positionChanged = currentPosition != lastScrollPosition
        val significantScroll = totalScrollDistance >= SCROLL_THRESHOLD
        val significantOffsetChange = kotlin.math.abs(currentOffset - lastScrollOffset) >= SCROLL_THRESHOLD
        
        if (positionChanged || (significantScroll && significantOffsetChange)) {
            // Provide haptic feedback
            Log.d(TAG, "$adapterName - Triggering haptic feedback: posChanged=$positionChanged, scroll=$significantScroll, offset=$significantOffsetChange")
            hapticHelper.scrollHaptic()
            lastHapticTime = currentTime
            lastScrollPosition = currentPosition
            lastScrollOffset = currentOffset
            totalScrollDistance = 0 // Reset accumulated distance
            
            Log.d(TAG, "$adapterName - Haptic feedback triggered: position=$currentPosition, dx=$dx, totalScroll=$totalScrollDistance")
        }
    }
    
    /**
     * Reset the scroll tracking state
     */
    fun reset() {
        lastHapticTime = 0L
        lastScrollPosition = 0
        lastScrollOffset = 0f
        isUserScrolling = false
        totalScrollDistance = 0
    }
}
