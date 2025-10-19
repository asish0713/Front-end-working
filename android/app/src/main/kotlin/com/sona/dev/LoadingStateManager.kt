package com.sona.dev

import android.util.Log
import android.view.View
import android.widget.ImageButton
import androidx.recyclerview.widget.RecyclerView
import com.sona.dev.adapter.ToneChipAdapter
import com.sona.dev.adapter.PersonaChipAdapter
import com.sona.dev.constants.ChipType
import com.sona.dev.constants.ChipConstants

/**
 * Manages loading states for multiple buttons and chips
 */
class LoadingStateManager {
    
    companion object {
        private const val TAG = "LoadingStateManager"
    }
    
    // Global loading state to prevent multiple API calls
    private var isAnyActionLoading = false
    
    // Loading states for different components
    private var isFormattingLoading = false
    private var isTranslateLoading = false
    private var isRegeneratedLoading = false
    private var isUndoLoading = false
    private var isRedoLoading = false
    
    // Loading states for tone chips (position -> loading state)
    private val toneLoadingStates = mutableMapOf<Int, Boolean>()
    
    // Loading states for persona chips (position -> loading state)
    private val personaLoadingStates = mutableMapOf<Int, Boolean>()
    
    // Callbacks for different actions
    private var onFormattingAction: (() -> Unit)? = null
    private var onTranslateAction: (() -> Unit)? = null
    private var onRegeneratedAction: (() -> Unit)? = null
    private var onUndoAction: (() -> Unit)? = null
    private var onRedoAction: (() -> Unit)? = null
    private var onToneAction: ((Int, String) -> Unit)? = null
    private var onPersonaAction: ((Int, String) -> Unit)? = null
    
    // Callback for global loading state changes
    private var onGlobalLoadingStateChanged: (() -> Unit)? = null
    
    // Adapters for updating UI
    private var toneChipAdapter: ToneChipAdapter? = null
    private var personaChipAdapter: PersonaChipAdapter? = null
    
    // Button references for enabling/disabling
    private var formattingButton: ImageButton? = null
    private var translateButton: ImageButton? = null
    private var regeneratedButton: ImageButton? = null
    private var undoButton: ImageButton? = null
    private var redoButton: ImageButton? = null
    
    /**
     * Set up action callbacks
     */
    fun setActionCallbacks(
        onFormatting: (() -> Unit)? = null,
        onTranslate: (() -> Unit)? = null,
        onRegenerated: (() -> Unit)? = null,
        onUndo: (() -> Unit)? = null,
        onRedo: (() -> Unit)? = null,
        onTone: ((Int, String) -> Unit)? = null,
        onPersona: ((Int, String) -> Unit)? = null,
        onGlobalLoadingStateChanged: (() -> Unit)? = null
    ) {
        onFormattingAction = onFormatting
        onTranslateAction = onTranslate
        onRegeneratedAction = onRegenerated
        onUndoAction = onUndo
        onRedoAction = onRedo
        onToneAction = onTone
        onPersonaAction = onPersona
        this.onGlobalLoadingStateChanged = onGlobalLoadingStateChanged
    }
    
    /**
     * Set adapters for UI updates
     */
    fun setAdapters(
        toneAdapter: ToneChipAdapter? = null,
        personaAdapter: PersonaChipAdapter? = null
    ) {
        toneChipAdapter = toneAdapter
        personaChipAdapter = personaAdapter
    }
    
    /**
     * Set button references for enabling/disabling
     */
    fun setButtons(
        formatting: ImageButton? = null,
        translate: ImageButton? = null,
        regenerated: ImageButton? = null,
        undo: ImageButton? = null,
        redo: ImageButton? = null
    ) {
        formattingButton = formatting
        translateButton = translate
        regeneratedButton = regenerated
        undoButton = undo
        redoButton = redo
    }
    
    /**
     * Check if button is enabled and not already loading
     */
    private fun canProcessButtonClick(
        button: ImageButton,
        isLoading: Boolean,
        buttonName: String
    ): Boolean {
        if (isAnyActionLoading) {
            return false
        }
        
        if (isLoading) {
            return false
        }
        
        if (!button.isEnabled) {
            return false
        }
        
        return true
    }
    
    /**
     * Handle button click with loading state management
     */
    private fun handleButtonClick(
        button: ImageButton,
        loadingContainer: View,
        loadingDots: LoadingDotsView,
        isLoading: Boolean,
        setLoading: (Boolean) -> Unit,
        action: () -> Unit,
        buttonName: String
    ): Boolean {
        if (!canProcessButtonClick(button, isLoading, buttonName)) {
            return false
        }
        
        // Set global loading state
        isAnyActionLoading = true
        
        showLoadingState(button, loadingContainer, loadingDots)
        setLoading(true)
        action()
        
        // Disable all buttons when any action is loading
        disableAllButtons()
        
        return true
    }
    
    /**
     * Handle formatting button click
     */
    fun handleFormattingClick(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView): Boolean {
        return handleButtonClick(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            isLoading = isFormattingLoading,
            setLoading = { isFormattingLoading = it },
            action = { onFormattingAction?.invoke() },
            buttonName = "Formatting"
        )
    }
    
    /**
     * Handle translate button click
     */
    fun handleTranslateClick(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView): Boolean {
        return handleButtonClick(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            isLoading = isTranslateLoading,
            setLoading = { isTranslateLoading = it },
            action = { onTranslateAction?.invoke() },
            buttonName = "Translate"
        )
    }
    
    /**
     * Handle regenerated button click
     */
    fun handleRegeneratedClick(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView): Boolean {
        return handleButtonClick(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            isLoading = isRegeneratedLoading,
            setLoading = { isRegeneratedLoading = it },
            action = { onRegeneratedAction?.invoke() },
            buttonName = "Regenerated"
        )
    }
    
    /**
     * Handle undo button click
     */
    fun handleUndoClick(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView): Boolean {
        return handleButtonClick(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            isLoading = isUndoLoading,
            setLoading = { isUndoLoading = it },
            action = { onUndoAction?.invoke() },
            buttonName = "Undo"
        )
    }
    
    /**
     * Handle redo button click
     */
    fun handleRedoClick(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView): Boolean {
        return handleButtonClick(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            isLoading = isRedoLoading,
            setLoading = { isRedoLoading = it },
            action = { onRedoAction?.invoke() },
            buttonName = "Redo"
        )
    }
    
    /**
     * Handle tone chip click
     */
    fun handleToneClick(position: Int, title: String): Boolean {
        return handleChipClick(
            position = position,
            title = title,
            loadingStates = toneLoadingStates,
            adapter = toneChipAdapter,
            chipType = ChipType.TONE
        )
    }
    
    /**
     * Handle persona chip click
     */
    fun handlePersonaClick(position: Int, title: String): Boolean {
        return handleChipClick(
            position = position,
            title = title,
            loadingStates = personaLoadingStates,
            adapter = personaChipAdapter,
            chipType = ChipType.PERSONA
        )
    }

    /**
     * Generic chip click handler
     */
    private fun handleChipClick(
        position: Int,
        title: String,
        loadingStates: MutableMap<Int, Boolean>,
        adapter: RecyclerView.Adapter<*>?,
        chipType: ChipType
    ): Boolean {
        Log.d(TAG, "handle${chipType.value}Click: position=$position, title='$title'")
        
        // Check global loading state first
        if (isAnyActionLoading) {
            Log.d(TAG, "handle${chipType.value}Click: Global loading state active, preventing click")
            return false
        }
        
        if (loadingStates[position] == true) {
            Log.d(TAG, "handle${chipType.value}Click: Already loading, returning false")
            return false
        }
        
        // Check if the chip is enabled based on chip type
        when (chipType) {
            ChipType.TONE -> {
                val toneChip = toneChipAdapter?.getToneChipAtPosition(position)
                Log.d(TAG, "handle${chipType.value}Click: toneChip=$toneChip, enabled=${toneChip?.isEnabled}")
                if (toneChip != null && !toneChip.isEnabled) {
                    Log.d(TAG, "handle${chipType.value}Click: Chip is disabled, returning false")
                    return false
                }
            }
            ChipType.PERSONA -> {
                val personaChip = personaChipAdapter?.getPersonaChipAtPosition(position)
                Log.d(TAG, "handle${chipType.value}Click: personaChip=$personaChip, enabled=${personaChip?.isEnabled}")
                if (personaChip != null && !personaChip.isEnabled) {
                    Log.d(TAG, "handle${chipType.value}Click: Chip is disabled, returning false")
                    return false
                }
            }
        }
        
        // Set global loading state
        isAnyActionLoading = true
        

        loadingStates[position] = true
        
        if (adapter != null) {
            adapter.notifyItemChanged(position)
        } else {
            Log.e(TAG, "${chipType.value.lowercase()}ChipAdapter is null! Cannot notify adapter")
        }
        
        // Disable all buttons when any action is loading
        disableAllButtons()
        
        return true
    }
    
    /**
     * Hide loading state for a button
     */
    private fun hideButtonLoading(
        button: ImageButton,
        loadingContainer: View,
        loadingDots: LoadingDotsView,
        setLoading: (Boolean) -> Unit
    ) {
        hideLoadingState(button, loadingContainer, loadingDots)
        setLoading(false)
        clearGlobalLoadingState()
    }
    
    /**
     * Hide formatting loading state
     */
    fun hideFormattingLoading(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        hideButtonLoading(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            setLoading = { isFormattingLoading = it }
        )
    }
    
    /**
     * Hide translate loading state
     */
    fun hideTranslateLoading(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        hideButtonLoading(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            setLoading = { isTranslateLoading = it }
        )
    }
    
    /**
     * Hide regenerated loading state
     */
    fun hideRegeneratedLoading(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        hideButtonLoading(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            setLoading = { isRegeneratedLoading = it }
        )
    }
    
    /**
     * Hide undo loading state
     */
    fun hideUndoLoading(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        hideButtonLoading(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            setLoading = { isUndoLoading = it }
        )
    }
    
    /**
     * Hide redo loading state
     */
    fun hideRedoLoading(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        hideButtonLoading(
            button = button,
            loadingContainer = loadingContainer,
            loadingDots = loadingDots,
            setLoading = { isRedoLoading = it }
        )
    }

    /**
     * Hide all button loading states
     */
    fun hideAllButtonLoadingStates(
        formattingButton: ImageButton,
        formattingContainer: View,
        formattingDots: LoadingDotsView,
        translateButton: ImageButton,
        translateContainer: View,
        translateDots: LoadingDotsView,
        regeneratedButton: ImageButton,
        regeneratedContainer: View,
        regeneratedDots: LoadingDotsView,
        undoButton: ImageButton,
        undoContainer: View,
        undoDots: LoadingDotsView,
        redoButton: ImageButton,
        redoContainer: View,
        redoDots: LoadingDotsView
    ) {
        hideFormattingLoading(formattingButton, formattingContainer, formattingDots)
        hideTranslateLoading(translateButton, translateContainer, translateDots)
        hideRegeneratedLoading(regeneratedButton, regeneratedContainer, regeneratedDots)
        hideUndoLoading(undoButton, undoContainer, undoDots)
        hideRedoLoading(redoButton, redoContainer, redoDots)
    }
    
    /**
     * Hide tone loading state
     */
    fun hideToneLoading(position: Int) {
        Log.d(TAG, "hideToneLoading: position=$position")
        toneLoadingStates[position] = false
        toneChipAdapter?.notifyItemChanged(position)
        clearGlobalLoadingState()
    }
    
    /**
     * Hide persona loading state
     */
    fun hidePersonaLoading(position: Int) {
        Log.d(TAG, "hidePersonaLoading: position=$position")
        personaLoadingStates[position] = false
        personaChipAdapter?.notifyItemChanged(position)
        clearGlobalLoadingState()
    }

    /**
     * Hide all chip loading states
     */
    fun hideAllChipLoadingStates() {
        // Hide all tone loading states
        val toneChipCount = toneChipAdapter?.itemCount ?: 0
        for (i in 0 until toneChipCount) {
            hideToneLoading(i)
        }
        
        // Hide all persona loading states
        val personaChipCount = personaChipAdapter?.itemCount ?: 0
        for (i in 0 until personaChipCount) {
            hidePersonaLoading(i)
        }
    }
    
    /**
     * Check if tone is loading
     */
    fun isToneLoading(position: Int): Boolean {
        return toneLoadingStates[position] == true
    }
    
    /**
     * Check if persona is loading
     */
    fun isPersonaLoading(position: Int): Boolean {
        return personaLoadingStates[position] == true
    }
    
    /**
     * Check if any action is currently loading
     */
    fun isAnyActionLoading(): Boolean {
        return isAnyActionLoading
    }
    
    /**
     * Disable all buttons when any action is loading
     */
    private fun disableAllButtons() {
        // Notify about global loading state change - the service will handle button state updates
        onGlobalLoadingStateChanged?.invoke()
        
        // Notify adapters about global loading state change
        notifyAdaptersOfGlobalStateChange()
    }
    
    /**
     * Enable all buttons when no action is loading
     */
    private fun enableAllButtons() {
        // Notify about global loading state change - the service will handle button state updates
        onGlobalLoadingStateChanged?.invoke()
        
        // Notify adapters about global loading state change
        notifyAdaptersOfGlobalStateChange()
    }
    
    /**
     * Notify adapters about global loading state change
     */
    private fun notifyAdaptersOfGlobalStateChange() {
        toneChipAdapter?.notifyDataSetChanged()
        personaChipAdapter?.notifyDataSetChanged()
    }
    
    /**
     * Clear global loading state
     */
    private fun clearGlobalLoadingState() {
        if (isAnyActionLoading) {
            isAnyActionLoading = false
            // Re-enable all buttons when global loading state is cleared
            enableAllButtons()
        }
    }
    
    /**
     * Reset all loading states
     */
    fun resetAllLoadingStates() {
        isFormattingLoading = false
        isTranslateLoading = false
        isRegeneratedLoading = false
        isUndoLoading = false
        isRedoLoading = false
        toneLoadingStates.clear()
        personaLoadingStates.clear()
        clearGlobalLoadingState()
    }
    
    /**
     * Show loading state for a button
     */
    private fun showLoadingState(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        try {
            loadingContainer.visibility = View.VISIBLE
            loadingDots.startAnimation()
            // Note: Button enabled state is now managed globally, not here
        } catch (e: Exception) {
            Log.e(TAG, "Error showing loading state: ${e.message}")
        }
    }
    
    /**
     * Hide loading state for a button
     */
    private fun hideLoadingState(button: ImageButton, loadingContainer: View, loadingDots: LoadingDotsView) {
        try {
            loadingDots.stopAnimation()
            loadingContainer.visibility = View.GONE
            // Note: Button enabled state is now managed globally, not here
        } catch (e: Exception) {
            Log.e(TAG, "Error hiding loading state: ${e.message}")
        }
    }
}
