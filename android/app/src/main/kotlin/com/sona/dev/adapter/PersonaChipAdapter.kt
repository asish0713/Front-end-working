package com.sona.dev.adapter

import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.sona.dev.LoadingStateManager
import com.sona.dev.databinding.ItemPersonaChipBinding
import com.sona.dev.model.PersonaChipModel
import com.sona.dev.helper.ChipScrollHelper
import android.util.Log

class PersonaChipAdapter(
    private val onPersonaChipClick: (PersonaChipModel, Int) -> Unit,
    private val loadingStateManager: LoadingStateManager? = null
) : RecyclerView.Adapter<PersonaChipAdapter.PersonaChipViewHolder>() {

    private val personaChips = mutableListOf<PersonaChipModel>()
    private var recyclerView: RecyclerView? = null
    private val scrollHelper = ChipScrollHelper()

    fun updatePersonaChips(newPersonaChips: List<PersonaChipModel>) {
        personaChips.clear()
        personaChips.addAll(newPersonaChips)
        notifyDataSetChanged()
    }

    fun updateSelectedPosition(selectedPosition: Int) {
        Log.d("PersonaChipAdapter", "updateSelectedPosition: $selectedPosition")
        
        personaChips.forEachIndexed { index, chip ->
            chip.isSelected = index == selectedPosition
        }
        notifyDataSetChanged()
        
        // Smoothly scroll to center the selected chip
        if (selectedPosition >= 0 && selectedPosition < personaChips.size) {
            scrollHelper.scrollToCenterPosition(recyclerView, selectedPosition, "PersonaChipAdapter")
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
        scrollHelper.forceCenterScroll(recyclerView, position, "PersonaChipAdapter")
    }
    

    fun resetSelectedItems() {
        personaChips.forEachIndexed { index, chip ->
            chip.isSelected = false
        }
        notifyDataSetChanged()
    }

    fun getSelectedItem(): PersonaChipModel? {
        personaChips.forEach { persona ->
            if(persona.isSelected) {
                return persona
            }
        }
        return null
    }

    fun updateChipsEnabled(enabled: Boolean) {
        personaChips.forEach { chip ->
            chip.isEnabled = enabled
        }
        notifyDataSetChanged()
    }
    
    fun getPersonaChipAtPosition(position: Int): PersonaChipModel? {
        return if (position >= 0 && position < personaChips.size) {
            personaChips[position]
        } else {
            null
        }
    }

    /**
     * Get current personas list (copy to avoid external modification)
     */
    fun getCurrentPersonas(): List<PersonaChipModel> {
        return personaChips.toList()
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): PersonaChipViewHolder {
        val binding = ItemPersonaChipBinding.inflate(
            LayoutInflater.from(parent.context), parent, false
        )
        
        binding.loadingDotsView.setDotColor(android.graphics.Color.WHITE)
        binding.loadingDotsView.setDotSize(9f)
        
        return PersonaChipViewHolder(binding)
    }

    override fun onBindViewHolder(holder: PersonaChipViewHolder, position: Int) {
        holder.bind(personaChips[position], position)
    }

    override fun getItemCount(): Int = personaChips.size

    inner class PersonaChipViewHolder(
        private val binding: ItemPersonaChipBinding
    ) : RecyclerView.ViewHolder(binding.root) {

        fun bind(personaChip: PersonaChipModel, position: Int) {
            binding.btnPersonaChip.text = personaChip.title
            binding.btnPersonaChip.isSelected = personaChip.isSelected
            
            val isLoading = loadingStateManager?.isPersonaLoading(position) == true
            
            val isGlobalLoading = loadingStateManager?.isAnyActionLoading() == true
            val shouldBeEnabled = personaChip.isEnabled && !isLoading && !isGlobalLoading
            binding.btnPersonaChip.isEnabled = shouldBeEnabled
            if (isLoading) {
                binding.btnPersonaChip.post {
                    val buttonWidth = binding.btnPersonaChip.width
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
            
            binding.btnPersonaChip.setOnClickListener {
                if (!isLoading) {
                    onPersonaChipClick(personaChip, position)
                }
            }
        }
    }
}
