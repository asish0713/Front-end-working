package com.sona.dev.adapter

import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.sona.dev.model.ToneChipModel
import com.sona.dev.databinding.ItemToneChipBinding
import com.sona.dev.LoadingStateManager
import com.sona.dev.helper.ChipScrollHelper
import android.util.Log

class ToneChipAdapter(
    private val onToneChipClick: (ToneChipModel, Int) -> Unit,
    private val loadingStateManager: LoadingStateManager? = null
) : RecyclerView.Adapter<ToneChipAdapter.ToneChipViewHolder>() {

    private val toneChips = mutableListOf<ToneChipModel>()
    private var recyclerView: RecyclerView? = null
    private val scrollHelper = ChipScrollHelper()

    fun updateToneChips(newToneChips: List<ToneChipModel>) {
        toneChips.clear()
        toneChips.addAll(newToneChips)
        notifyDataSetChanged()
    }

    fun updateSelectedPosition(selectedPosition: Int) {
        Log.d("ToneChipAdapter", "updateSelectedPosition: $selectedPosition")
        
        toneChips.forEachIndexed { index, chip ->
            chip.isSelected = index == selectedPosition
        }
        notifyDataSetChanged()
        
        // Smoothly scroll to center the selected chip
        if (selectedPosition >= 0 && selectedPosition < toneChips.size) {
            scrollHelper.scrollToCenterPosition(recyclerView, selectedPosition, "ToneChipAdapter")
        }
    }
    
    /**
     * Set the RecyclerView reference for center scrolling
     */
    fun setRecyclerView(recyclerView: RecyclerView) {
        this.recyclerView = recyclerView
    }
    
    /**
     * Force center scroll for testing - always scrolls regardless of current position
     */
    fun forceCenterScroll(position: Int) {
        scrollHelper.forceCenterScroll(recyclerView, position, "ToneChipAdapter")
    }
    

    fun resetSelectedItems() {
        toneChips.forEachIndexed { index, chip ->
            chip.isSelected = false
        }
        notifyDataSetChanged()
    }

    fun getSelectedItem(): ToneChipModel? {
        toneChips.forEach { chip ->
            if(chip.isSelected) {
                return chip
            }
        }
        return null
    }

    fun updateChipsEnabled(enabled: Boolean) {
        toneChips.forEach { chip ->
            chip.isEnabled = enabled
        }
        notifyDataSetChanged()
    }
    
    fun getToneChipAtPosition(position: Int): ToneChipModel? {
        return if (position >= 0 && position < toneChips.size) {
            toneChips[position]
        } else {
            null
        }
    }

    /**
     * Get current tones list (copy to avoid external modification)
     */
    fun getCurrentTones(): List<ToneChipModel> {
        return toneChips.toList()
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ToneChipViewHolder {
        val binding = ItemToneChipBinding.inflate(
            LayoutInflater.from(parent.context), parent, false
        )
        
        binding.loadingDotsView.setDotColor(android.graphics.Color.WHITE)
        binding.loadingDotsView.setDotSize(9f)
        
        return ToneChipViewHolder(binding)
    }

    override fun onBindViewHolder(holder: ToneChipViewHolder, position: Int) {
        holder.bind(toneChips[position], position)
    }

    override fun getItemCount(): Int = toneChips.size

    inner class ToneChipViewHolder(
        private val binding: ItemToneChipBinding
    ) : RecyclerView.ViewHolder(binding.root) {

        fun bind(toneChip: ToneChipModel, position: Int) {
            binding.btnToneChip.text = toneChip.title
            binding.btnToneChip.isSelected = toneChip.isSelected
            
            val isLoading = loadingStateManager?.isToneLoading(position) == true
            val isGlobalLoading = loadingStateManager?.isAnyActionLoading() == true
            val shouldBeEnabled = toneChip.isEnabled && !isLoading && !isGlobalLoading
            binding.btnToneChip.isEnabled = shouldBeEnabled
            binding.btnToneChip.isClickable = shouldBeEnabled
            binding.btnToneChip.isFocusable = shouldBeEnabled

            if (isLoading) {
                binding.btnToneChip.post {
                    val buttonWidth = binding.btnToneChip.width
                    if (buttonWidth > 0) {
                        binding.loadingContainer.layoutParams = binding.loadingContainer.layoutParams.apply {
                            width = buttonWidth
                        }
                        binding.loadingContainer.requestLayout()
                    }
                }
                
                binding.loadingContainer.visibility = android.view.View.VISIBLE
                binding.loadingDotsView.visibility = android.view.View.VISIBLE
                binding.loadingDotsView.startAnimation()
            } else {
                binding.loadingContainer.visibility = android.view.View.GONE
                binding.loadingDotsView.visibility = android.view.View.GONE
                binding.loadingDotsView.stopAnimation()
            }
            
            binding.btnToneChip.setOnClickListener {
                if (!isLoading) {
                    onToneChipClick(toneChip, position)
                }
            }
        }
    }
}
