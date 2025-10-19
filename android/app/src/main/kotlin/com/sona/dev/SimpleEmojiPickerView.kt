package com.sona.dev

import android.content.Context
import android.util.AttributeSet
import android.view.LayoutInflater
import android.view.View
import android.widget.*
import android.util.Log
import androidx.core.content.ContextCompat.getColor

class SimpleEmojiPickerView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
    defStyleAttr: Int = 0
) : LinearLayout(context, attrs, defStyleAttr) {

    interface OnEmojiSelectedListener {
        fun onEmojiSelected(emoji: String)
        fun onAbcButtonClicked()
        fun onBackButtonClicked()
    }

    private var onEmojiSelectedListener: OnEmojiSelectedListener? = null
    private val recentEmojis = mutableListOf<String>()
    private val allEmojis = mutableMapOf<String, List<String>>()
    
    // UI Components
    private lateinit var emojiGrid: GridLayout
    private lateinit var btnAbc: Button
    private lateinit var btnBack: Button
    
    // Category buttons
    private lateinit var categoryRecents: Button
    private lateinit var categorySmileys: Button
    private lateinit var categoryPeople: Button
    private lateinit var categoryNature: Button
    private lateinit var categoryFood: Button
    private lateinit var categorySymbols: Button

    init {
        orientation = VERTICAL
        setBackgroundColor(getColor(context, android.R.color.transparent))
        initializeEmojis()
    }

    fun setOnEmojiSelectedListener(listener: OnEmojiSelectedListener) {
        this.onEmojiSelectedListener = listener
    }

    fun show() {
        visibility = View.VISIBLE
        Log.d("SimpleEmojiPickerView", "Simple emoji picker shown")
    }

    fun hide() {
        visibility = View.GONE
        Log.d("SimpleEmojiPickerView", "Simple emoji picker hidden")
    }

    fun isVisible(): Boolean {
        return visibility == View.VISIBLE
    }

    fun setupSimpleEmojiPicker() {
        try {
            // Inflate the simple emoji picker layout
            val inflater = LayoutInflater.from(context)
            val emojiLayout = inflater.inflate(R.layout.simple_emoji_picker, this, true) as LinearLayout
            
            // Initialize UI components
            initializeUIComponents(emojiLayout)
            
            // Set up event listeners
            setupEventListeners()
            
            // Load recent emojis
            loadRecentEmojis()
            
            // Show recents by default
            showRecents()
            
            Log.d("SimpleEmojiPickerView", "Simple emoji picker setup complete")
        } catch (e: Exception) {
            Log.e("SimpleEmojiPickerView", "Error setting up emoji picker", e)
        }
    }

    private fun initializeUIComponents(layout: LinearLayout) {
        emojiGrid = layout.findViewById(R.id.emoji_grid)
        btnAbc = layout.findViewById(R.id.btn_abc)
        btnBack = layout.findViewById(R.id.btn_back)
        
        // Category buttons
        categoryRecents = layout.findViewById(R.id.category_recents)
        categorySmileys = layout.findViewById(R.id.category_smileys)
        categoryPeople = layout.findViewById(R.id.category_people)
        categoryNature = layout.findViewById(R.id.category_nature)
        categoryFood = layout.findViewById(R.id.category_food)
        categorySymbols = layout.findViewById(R.id.category_symbols)
    }

    private fun setupEventListeners() {
        // ABC button
        btnAbc.setOnClickListener {
            Log.d("SimpleEmojiPickerView", "ABC button clicked")
            onEmojiSelectedListener?.onAbcButtonClicked()
        }
        
        // Back button
        btnBack.setOnClickListener {
            Log.d("SimpleEmojiPickerView", "Back button clicked")
            onEmojiSelectedListener?.onBackButtonClicked()
        }
        
        // Category buttons
        categoryRecents.setOnClickListener { showRecents() }
        categorySmileys.setOnClickListener { showCategory("smileys") }
        categoryPeople.setOnClickListener { showCategory("people") }
        categoryNature.setOnClickListener { showCategory("nature") }
        categoryFood.setOnClickListener { showCategory("food") }
        categorySymbols.setOnClickListener { showCategory("symbols") }
    }

    private fun initializeEmojis() {
        // Initialize emoji categories
        allEmojis["smileys"] = listOf(
            "😀", "😃", "😄", "😁", "😆", "😅", "😂", "🤣", "😊", "😇", "🙂", "🙃", "😉", "😌", "😍", "🥰",
            "😘", "😗", "😙", "😚", "😋", "😛", "😝", "😜"
        )
        
        allEmojis["people"] = listOf(
            "👋", "🤚", "🖐️", "✋", "🖖", "👌", "🤌", "🤏", "✌️", "🤞", "🤟", "🤘", "🤙", "👈", "👉", "👆",
            "🖕", "👇", "☝️", "👍", "👎", "✊", "👊", "🤛"
        )
        
        allEmojis["nature"] = listOf(
            "🌸", "💮", "🏵️", "🌹", "🥀", "🌺", "🌻", "🌼", "🌷", "🌱", "🪴", "🌲", "🌳", "🌴", "🌵", "🌾",
            "🌿", "☘️", "🍀", "🍁", "🍂", "🍃", "🍄", "🌰"
        )
        
        allEmojis["food"] = listOf(
            "🍕", "🍔", "🍟", "🌭", "🍿", "🧂", "🥨", "🥯", "🥖", "🧀", "🥚", "🍳", "🧈", "🥞", "🧇", "🥓",
            "🥩", "🍗", "🍖", "🦴", "🌭", "🍔", "🍟", "🍕"
        )
        
        allEmojis["symbols"] = listOf(
            "💕", "💞", "💓", "💗", "💖", "💘", "💝", "💟", "❤️", "🧡", "💛", "💚", "💙", "💜", "🖤", "🤍",
            "🤎", "💔", "❣️", "💕", "💞", "💓", "💗", "💖"
        )
    }

    private fun loadRecentEmojis() {
        // Load recent emojis from SharedPreferences
        val prefs = context.getSharedPreferences("emoji_prefs", Context.MODE_PRIVATE)
        val recentEmojisString = prefs.getString("recent_emojis", "")
        recentEmojis.clear()
        if (recentEmojisString?.isNotEmpty() == true) {
            recentEmojis.addAll(recentEmojisString.split(","))
        }
        
        // Add some default emojis if no recent ones
        if (recentEmojis.isEmpty()) {
            recentEmojis.addAll(listOf("😊", "😂", "❤️", "👍", "🎉", "🔥", "✨", "🚀"))
        }
    }

    private fun saveRecentEmoji(emoji: String) {
        if (!recentEmojis.contains(emoji)) {
            recentEmojis.add(0, emoji)
            if (recentEmojis.size > 24) {
                recentEmojis.removeAt(recentEmojis.size - 1)
            }
            
            // Save to SharedPreferences
            val prefs = context.getSharedPreferences("emoji_prefs", Context.MODE_PRIVATE)
            prefs.edit().putString("recent_emojis", recentEmojis.joinToString(",")).apply()
        }
    }

    private fun showRecents() {
        // Clear and populate recent emojis grid
        emojiGrid.removeAllViews()
        recentEmojis.take(24).forEach { emoji ->
            val button = createEmojiButton(emoji)
            emojiGrid.addView(button)
        }
        
        updateCategorySelection("recents")
    }

    private fun showCategory(category: String) {
        val emojis = allEmojis[category] ?: return
        
        // Clear and populate category emojis grid
        emojiGrid.removeAllViews()
        emojis.take(24).forEach { emoji ->
            val button = createEmojiButton(emoji)
            emojiGrid.addView(button)
        }
        
        updateCategorySelection(category)
    }

    private fun createEmojiButton(emoji: String): Button {
        return Button(context).apply {
            layoutParams = GridLayout.LayoutParams().apply {
                width = 0
                height = 44.dpToPx()
                columnSpec = GridLayout.spec(GridLayout.UNDEFINED, 1f)
            }
            text = emoji
            textSize = 20f
            background = androidx.core.content.ContextCompat.getDrawable(context, R.drawable.emoji_button_transparent_background)
            setTextColor(getColor(context, android.R.color.white))
            gravity = android.view.Gravity.CENTER
            setPadding(0, 0, 0, 0)
            isClickable = true
            isFocusable = true
            stateListAnimator = null
            
            setOnClickListener {
                onEmojiSelected(emoji)
            }
        }
    }

    private fun onEmojiSelected(emoji: String) {
        Log.d("SimpleEmojiPickerView", "Emoji selected: $emoji")
        saveRecentEmoji(emoji)
        onEmojiSelectedListener?.onEmojiSelected(emoji)
    }

    private fun updateCategorySelection(selectedCategory: String) {
        // Reset all category colors
        val categories = listOf(
            categoryRecents, categorySmileys, categoryPeople, categoryNature, categoryFood, categorySymbols
        )
        
        categories.forEach { category ->
            category.setBackgroundColor(getColor(context, android.R.color.transparent))
        }
        
        // Highlight selected category
        when (selectedCategory) {
            "recents" -> categoryRecents.setBackgroundColor(getColor(context, android.R.color.holo_blue_light))
            "smileys" -> categorySmileys.setBackgroundColor(getColor(context, android.R.color.holo_blue_light))
            "people" -> categoryPeople.setBackgroundColor(getColor(context, android.R.color.holo_blue_light))
            "nature" -> categoryNature.setBackgroundColor(getColor(context, android.R.color.holo_blue_light))
            "food" -> categoryFood.setBackgroundColor(getColor(context, android.R.color.holo_blue_light))
            "symbols" -> categorySymbols.setBackgroundColor(getColor(context, android.R.color.holo_blue_light))
        }
    }

    private fun Int.dpToPx(): Int {
        return (this * context.resources.displayMetrics.density).toInt()
    }
}
