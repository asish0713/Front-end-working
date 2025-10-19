package com.sona.dev

import android.content.Context
import android.text.Editable
import android.text.TextWatcher
import android.util.AttributeSet
import android.view.LayoutInflater
import android.view.View
import android.widget.*
import android.util.Log
import java.util.*

class AdvancedEmojiPickerView @JvmOverloads constructor(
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
    private lateinit var searchEditText: EditText
    private lateinit var recentEmojisContainer: LinearLayout
    private lateinit var recentEmojisGrid: GridLayout
    private lateinit var categoryEmojisContainer: LinearLayout
    private lateinit var categoryEmojisGrid: GridLayout
    private lateinit var btnAbc: Button
    private lateinit var btnBack: Button
    
    // Category buttons
    private lateinit var categoryRecents: LinearLayout
    private lateinit var categorySmileys: LinearLayout
    private lateinit var categoryPeople: LinearLayout
    private lateinit var categoryNature: LinearLayout
    private lateinit var categoryFood: LinearLayout
    private lateinit var categoryActivities: LinearLayout
    private lateinit var categoryObjects: LinearLayout
    private lateinit var categorySymbols: LinearLayout

    init {
        orientation = VERTICAL
        setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.transparent))
        initializeEmojis()
    }

    fun setOnEmojiSelectedListener(listener: OnEmojiSelectedListener) {
        this.onEmojiSelectedListener = listener
    }

    fun show() {
        visibility = View.VISIBLE
        Log.d("AdvancedEmojiPickerView", "Advanced emoji picker shown")
    }

    fun hide() {
        visibility = View.GONE
        Log.d("AdvancedEmojiPickerView", "Advanced emoji picker hidden")
    }

    fun isVisible(): Boolean {
        return visibility == View.VISIBLE
    }

    fun setupAdvancedEmojiPicker() {
        // Inflate the advanced emoji picker layout
        val inflater = LayoutInflater.from(context)
                    val emojiLayout = inflater.inflate(R.layout.fixed_advanced_emoji_picker, this, true) as LinearLayout
        
        // Initialize UI components
        initializeUIComponents(emojiLayout)
        
        // Set up event listeners
        setupEventListeners()
        
        // Load recent emojis
        loadRecentEmojis()
        
        // Show recents by default
        showRecents()
        
        Log.d("AdvancedEmojiPickerView", "Advanced emoji picker setup complete")
    }

    private fun initializeUIComponents(layout: LinearLayout) {
        try {
            searchEditText = layout.findViewById(R.id.search_emoji)
            recentEmojisContainer = layout.findViewById(R.id.recent_emojis_container)
            recentEmojisGrid = layout.findViewById(R.id.recent_emojis_grid)
            categoryEmojisContainer = layout.findViewById(R.id.category_emojis_container)
            categoryEmojisGrid = layout.findViewById(R.id.category_emojis_grid)
            btnAbc = layout.findViewById(R.id.btn_abc)
            btnBack = layout.findViewById(R.id.btn_back)
            
            // Category buttons
            categoryRecents = layout.findViewById(R.id.category_recents)
            categorySmileys = layout.findViewById(R.id.category_smileys)
            categoryPeople = layout.findViewById(R.id.category_people)
            categoryNature = layout.findViewById(R.id.category_nature)
            categoryFood = layout.findViewById(R.id.category_food)
            categoryActivities = layout.findViewById(R.id.category_activities)
            categoryObjects = layout.findViewById(R.id.category_objects)
            categorySymbols = layout.findViewById(R.id.category_symbols)
        } catch (e: Exception) {
            Log.e("AdvancedEmojiPickerView", "Error initializing UI components", e)
        }
    }

    private fun setupEventListeners() {
        // ABC button
        btnAbc.setOnClickListener {
            Log.d("AdvancedEmojiPickerView", "ABC button clicked")
            onEmojiSelectedListener?.onAbcButtonClicked()
        }
        
        // Back button
        btnBack.setOnClickListener {
            Log.d("AdvancedEmojiPickerView", "Back button clicked")
            onEmojiSelectedListener?.onBackButtonClicked()
        }
        
        // Search functionality
        searchEditText.addTextChangedListener(object : TextWatcher {
            override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) {}
            override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) {}
            override fun afterTextChanged(s: Editable?) {
                val query = s?.toString() ?: ""
                if (query.isNotEmpty()) {
                    searchEmojis(query)
                } else {
                    showRecents()
                }
            }
        })
        
        // Category buttons
        categoryRecents.setOnClickListener { showRecents() }
        categorySmileys.setOnClickListener { showCategory("smileys") }
        categoryPeople.setOnClickListener { showCategory("people") }
        categoryNature.setOnClickListener { showCategory("nature") }
        categoryFood.setOnClickListener { showCategory("food") }
        categoryActivities.setOnClickListener { showCategory("activities") }
        categoryObjects.setOnClickListener { showCategory("objects") }
        categorySymbols.setOnClickListener { showCategory("symbols") }
    }

    private fun initializeEmojis() {
        // Initialize emoji categories
        allEmojis["smileys"] = listOf(
            "😀", "😃", "😄", "😁", "😆", "😅", "😂", "🤣", "😊", "😇", "🙂", "🙃", "😉", "😌", "😍", "🥰",
            "😘", "😗", "😙", "😚", "😋", "😛", "😝", "😜", "🤪", "🤨", "🧐", "🤓", "😎", "🤩", "🥳", "😏",
            "😒", "😞", "😔", "😟", "😕", "🙁", "☹️", "😣", "😖", "😫", "😩", "🥺", "😢", "😭", "😤", "😠",
            "😡", "🤬", "🤯", "😳", "🥵", "🥶", "😱", "😨", "😰", "😥", "😓", "🤗", "🤔", "🤭", "🤫", "🤥"
        )
        
        allEmojis["people"] = listOf(
            "👋", "🤚", "🖐️", "✋", "🖖", "👌", "🤌", "🤏", "✌️", "🤞", "🤟", "🤘", "🤙", "👈", "👉", "👆",
            "🖕", "👇", "☝️", "👍", "👎", "✊", "👊", "🤛", "🤜", "👏", "🙌", "👐", "🤲", "🤝", "🙏", "✍️",
            "💪", "🦾", "🦿", "🦵", "🦶", "👂", "🦻", "👃", "🧠", "🫀", "🫁", "🦷", "🦴", "👀", "👁️", "👅",
            "👄", "💋", "🩸", "🫦", "🦿", "🦵", "🦶", "👂", "🦻", "👃", "🧠", "🫀", "🫁", "🦷", "🦴"
        )
        
        allEmojis["nature"] = listOf(
            "🌸", "💮", "🏵️", "🌹", "🥀", "🌺", "🌻", "🌼", "🌷", "🌱", "🪴", "🌲", "🌳", "🌴", "🌵", "🌾",
            "🌿", "☘️", "🍀", "🍁", "🍂", "🍃", "🍄", "🌰", "🦠", "🦴", "🦷", "🦻", "👂", "👃", "🧠", "🫀",
            "🫁", "🫂", "🫃", "🫄", "🫅", "🫖", "🫗", "🫘", "🫙", "🫚", "🫛", "🫜", "🫝", "🫞", "🫟", "🫠",
            "🫡", "🫢", "🫣", "🫤", "🫥", "🫦", "🫧", "🫨", "🫩", "🫪", "🫫", "🫬", "🫭", "🫮", "🫯", "🫰"
        )
        
        allEmojis["food"] = listOf(
            "🍕", "🍔", "🍟", "🌭", "🍿", "🧂", "🥨", "🥯", "🥖", "🧀", "🥚", "🍳", "🧈", "🥞", "🧇", "🥓",
            "🥩", "🍗", "🍖", "🦴", "🌭", "🍔", "🍟", "🍕", "🥪", "🥙", "🧆", "🌮", "🌯", "🫔", "🥗", "🥘",
            "🫕", "🥫", "🍝", "🍜", "🍲", "🍛", "🍣", "🍱", "🥟", "🦪", "🍤", "🍙", "🍚", "🍘", "🍥", "🥠",
            "🥮", "🍢", "🍡", "🍧", "🍨", "🍦", "🥧", "🧁", "🍰", "🎂", "🍮", "🍭", "🍬", "🍫", "🍿", "🍪"
        )
        
        allEmojis["activities"] = listOf(
            "⚽", "🏀", "🏈", "⚾", "🥎", "🎾", "🏐", "🏉", "🥏", "🎱", "🪀", "🏓", "🏸", "🏒", "🏑", "🥍",
            "🏏", "🥅", "⛳", "🪁", "🏹", "🎣", "🤿", "🥊", "🥋", "🎽", "🛹", "🛷", "⛸️", "🥌", "🎿", "⛷️",
            "🏂", "🪂", "🏋️‍♀️", "🏋️", "🏋️‍♂️", "🤼‍♀️", "🤼", "🤼‍♂️", "🤸‍♀️", "🤸", "🤸‍♂️", "⛹️‍♀️", "⛹️", "⛹️‍♂️", "🤺", "🤾‍♀️",
            "🤾", "🤾‍♂️", "🏊‍♀️", "🏊", "🏊‍♂️", "🚣‍♀️", "🚣", "🚣‍♂️", "🧗‍♀️", "🧗", "🧗‍♂️", "🚵‍♀️", "🚵", "🚵‍♂️", "🚴‍♀️", "🚴"
        )
        
        allEmojis["objects"] = listOf(
            "💡", "🔦", "🕯️", "🪔", "🧯", "🛢️", "💸", "💵", "💴", "💶", "💷", "🪙", "💰", "💳", "💎", "⚖️",
            "🪜", "🧰", "🪛", "🔧", "🔨", "⚒️", "🛠️", "⛏️", "🪚", "🔩", "⚙️", "🪤", "🧲", "⛓️", "🪝", "🧱",
            "🪞", "🪟", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑",
            "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑", "🪑"
        )
        
        allEmojis["symbols"] = listOf(
            "💕", "💞", "💓", "💗", "💖", "💘", "💝", "💟", "❤️", "🧡", "💛", "💚", "💙", "💜", "🖤", "🤍",
            "🤎", "💔", "❣️", "💕", "💞", "💓", "💗", "💖", "💘", "💝", "💟", "❤️", "🧡", "💛", "💚", "💙",
            "💜", "🖤", "🤍", "🤎", "💔", "❣️", "💕", "💞", "💓", "💗", "💖", "💘", "💝", "💟", "❤️", "🧡",
            "💛", "💚", "💙", "💜", "🖤", "🤍", "🤎", "💔", "❣️", "💕", "💞", "💓", "💗", "💖", "💘", "💝"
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
            if (recentEmojis.size > 8) {
                recentEmojis.removeAt(recentEmojis.size - 1)
            }
            
            // Save to SharedPreferences
            val prefs = context.getSharedPreferences("emoji_prefs", Context.MODE_PRIVATE)
            prefs.edit().putString("recent_emojis", recentEmojis.joinToString(",")).apply()
        }
    }

    private fun showRecents() {
        recentEmojisContainer.visibility = View.VISIBLE
        categoryEmojisContainer.visibility = View.GONE
        
        // Clear and populate recent emojis grid
        recentEmojisGrid.removeAllViews()
        recentEmojis.take(80).forEach { emoji -> // Show more emojis for scrolling test
            val button = createEmojiButton(emoji)
            recentEmojisGrid.addView(button)
        }
        
        updateCategorySelection("recents")
    }

    private fun showCategory(category: String) {
        recentEmojisContainer.visibility = View.GONE
        categoryEmojisContainer.visibility = View.VISIBLE
        
        val emojis = allEmojis[category] ?: return
        
        // Clear and populate category emojis grid
        categoryEmojisGrid.removeAllViews()
        emojis.take(160).forEach { emoji -> // Show more emojis for scrolling test
            val button = createEmojiButton(emoji)
            categoryEmojisGrid.addView(button)
        }
        
        updateCategorySelection(category)
    }

    private fun searchEmojis(query: String) {
        recentEmojisContainer.visibility = View.GONE
        categoryEmojisContainer.visibility = View.VISIBLE
        
        val searchResults = mutableListOf<String>()
        allEmojis.values.flatten().forEach { emoji ->
            // Simple search - you can enhance this with emoji names/descriptions
            if (emoji.contains(query, ignoreCase = true)) {
                searchResults.add(emoji)
            }
        }
        
        // Clear and populate search results grid
        categoryEmojisGrid.removeAllViews()
        searchResults.forEach { emoji ->
            val button = createEmojiButton(emoji)
            categoryEmojisGrid.addView(button)
        }
    }

    private fun createEmojiButton(emoji: String): Button {
        // Check if we're in landscape mode
        val isLandscape = context.resources.configuration.orientation == android.content.res.Configuration.ORIENTATION_LANDSCAPE
        val buttonHeight = if (isLandscape) 32.dpToPx() else 44.dpToPx()
        val textSize = if (isLandscape) 16f else 20f
        
        return Button(context).apply {
            layoutParams = GridLayout.LayoutParams().apply {
                width = 0
                height = buttonHeight
                columnSpec = GridLayout.spec(GridLayout.UNDEFINED, 1f)
            }
            text = emoji
            setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, textSize)
            background = androidx.core.content.ContextCompat.getDrawable(context, R.drawable.emoji_button_transparent_background)
            setTextColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.white))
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
        Log.d("AdvancedEmojiPickerView", "Emoji selected: $emoji")
        saveRecentEmoji(emoji)
        onEmojiSelectedListener?.onEmojiSelected(emoji)
    }

    private fun updateCategorySelection(selectedCategory: String) {
        // Reset all category colors
        val categories = listOf(
            categoryRecents, categorySmileys, categoryPeople, categoryNature,
            categoryFood, categoryActivities, categoryObjects, categorySymbols
        )
        
        categories.forEach { category ->
            category.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.transparent))
        }
        
        // Highlight selected category
        when (selectedCategory) {
            "recents" -> categoryRecents.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "smileys" -> categorySmileys.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "people" -> categoryPeople.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "nature" -> categoryNature.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "food" -> categoryFood.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "activities" -> categoryActivities.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "objects" -> categoryObjects.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
            "symbols" -> categorySymbols.setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.holo_blue_light))
        }
    }

    private fun Int.dpToPx(): Int {
        return (this * context.resources.displayMetrics.density).toInt()
    }
}
