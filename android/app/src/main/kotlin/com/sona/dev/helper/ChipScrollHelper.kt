package com.sona.dev.helper

import android.os.Handler
import android.os.Looper
import android.util.Log
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView

/**
 * Helper class for centering chips in RecyclerView with smooth scrolling
 */
class ChipScrollHelper {
    
    companion object {
        private const val TAG = "ChipScrollHelper"
        private const val RETRY_DELAY_MS = 100L
    }
    
    /**
     * Smoothly scroll to center the selected chip
     */
    fun scrollToCenterPosition(recyclerView: RecyclerView?, position: Int, adapterName: String) {
        recyclerView?.let { rv ->
            val layoutManager = rv.layoutManager as? LinearLayoutManager ?: return
            
            Log.d(TAG, "$adapterName - scrollToCenterPosition: $position")
            
            // Use post to ensure the layout is complete after notifyDataSetChanged
            rv.post {
                try {
                    // Get RecyclerView dimensions
                    val recyclerViewWidth = rv.width
                    if (recyclerViewWidth <= 0) {
                        Log.d(TAG, "$adapterName - RecyclerView width not available yet, retrying...")
                        // Retry after a short delay if width is not available
                        Handler(Looper.getMainLooper()).postDelayed({
                            scrollToCenterPosition(recyclerView, position, adapterName)
                        }, RETRY_DELAY_MS)
                        return@post
                    }
                    
                    // First, scroll to the position to make sure the view is available
                    layoutManager.scrollToPosition(position)
                    
                    // Wait for the view to be laid out, then center it
                    rv.post {
                        performCenteringScroll(rv, layoutManager, position, recyclerViewWidth, adapterName)
                    }
                    
                } catch (e: Exception) {
                    Log.e(TAG, "$adapterName - Error in scrollToCenterPosition", e)
                    // Fallback to simple scroll if centering fails
                    rv.scrollToPosition(position)
                }
            }
        }
    }
    
    /**
     * Force center scroll for testing - always scrolls regardless of current position
     */
    fun forceCenterScroll(recyclerView: RecyclerView?, position: Int, adapterName: String) {
        Log.d(TAG, "$adapterName - forceCenterScroll: $position")
        recyclerView?.let { rv ->
            val layoutManager = rv.layoutManager as? LinearLayoutManager ?: return
            
            rv.post {
                try {
                    val recyclerViewWidth = rv.width
                    if (recyclerViewWidth <= 0) {
                        Log.d(TAG, "$adapterName - RecyclerView width not available for force scroll, retrying...")
                        Handler(Looper.getMainLooper()).postDelayed({
                            forceCenterScroll(recyclerView, position, adapterName)
                        }, RETRY_DELAY_MS)
                        return@post
                    }
                    
                    // First scroll to position, then center
                    layoutManager.scrollToPosition(position)
                    rv.post {
                        performCenteringScroll(rv, layoutManager, position, recyclerViewWidth, adapterName, isForceScroll = true)
                    }
                } catch (e: Exception) {
                    Log.e(TAG, "$adapterName - Error in forceCenterScroll", e)
                }
            }
        }
    }
    
    /**
     * Performs the actual centering scroll calculation and execution
     */
    private fun performCenteringScroll(
        recyclerView: RecyclerView,
        layoutManager: LinearLayoutManager,
        position: Int,
        recyclerViewWidth: Int,
        adapterName: String,
        isForceScroll: Boolean = false
    ) {
        val targetView = layoutManager.findViewByPosition(position)
        if (targetView != null) {
            // Calculate the exact offset to center the item
            val itemWidth = targetView.width
            val itemLeft = targetView.left
            val recyclerViewCenter = recyclerViewWidth / 2
            val itemCenter = itemLeft + (itemWidth / 2)
            
            // Calculate how much we need to scroll to center the item
            val scrollDistance = itemCenter - recyclerViewCenter
            
            val logPrefix = if (isForceScroll) "Force centering" else "Centering"
            Log.d(TAG, "$adapterName - $logPrefix: itemWidth=$itemWidth, itemLeft=$itemLeft, rvCenter=$recyclerViewCenter, itemCenter=$itemCenter, scrollDistance=$scrollDistance")
            
            // Smooth scroll to center the item
            recyclerView.smoothScrollBy(scrollDistance, 0)
        } else {
            // Fallback: use estimated centering
            val estimatedItemWidth = recyclerViewWidth / 4
            val centerOffset = (recyclerViewWidth - estimatedItemWidth) / 2
            val logPrefix = if (isForceScroll) "Force estimated centering" else "Estimated centering"
            Log.d(TAG, "$adapterName - $logPrefix with offset: $centerOffset")
            layoutManager.scrollToPositionWithOffset(position, centerOffset)
        }
    }
}
