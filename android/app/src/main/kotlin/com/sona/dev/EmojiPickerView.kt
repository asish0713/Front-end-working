package com.sona.dev

import android.content.Context
import android.util.AttributeSet
import android.view.LayoutInflater
import android.view.View
import android.widget.Button
import android.widget.LinearLayout
import android.util.Log

class EmojiPickerView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
    defStyleAttr: Int = 0
) : LinearLayout(context, attrs, defStyleAttr) {

    interface OnEmojiSelectedListener {
        fun onEmojiSelected(emoji: String)
    }

    private var onEmojiSelectedListener: OnEmojiSelectedListener? = null
    private val emojiButtons = mutableListOf<Button>()

    init {
        orientation = VERTICAL
        setBackgroundColor(androidx.core.content.ContextCompat.getColor(context, android.R.color.transparent))
    }

    fun setOnEmojiSelectedListener(listener: OnEmojiSelectedListener) {
        this.onEmojiSelectedListener = listener
    }

    fun show() {
        visibility = View.VISIBLE
        Log.d("EmojiPickerView", "Emoji picker shown")
    }

    fun hide() {
        visibility = View.GONE
        Log.d("EmojiPickerView", "Emoji picker hidden")
    }

    fun isVisible(): Boolean {
        return visibility == View.VISIBLE
    }

    fun setupEmojiButtons() {
        // Inflate the emoji picker layout
        val inflater = LayoutInflater.from(context)
        val emojiLayout = inflater.inflate(R.layout.emoji_picker, this, true) as LinearLayout
        
        // Find all emoji buttons
        findEmojiButtonsInView(emojiLayout)
        
        // Set up click listeners for each emoji button
        emojiButtons.forEach { button ->
            setupEmojiButton(button)
        }
        
        Log.d("EmojiPickerView", "Found ${emojiButtons.size} emoji buttons")
    }

    private fun findEmojiButtonsInView(view: View) {
        if (view is Button) {
            if (view.tag?.toString()?.startsWith("emoji_") == true) {
                Log.d("EmojiPickerView", "Found emoji button: ${view.text} with tag: ${view.tag}")
                emojiButtons.add(view)
            }
        } else if (view is LinearLayout) {
            for (i in 0 until view.childCount) {
                findEmojiButtonsInView(view.getChildAt(i))
            }
        }
    }

    private fun setupEmojiButton(button: Button) {
        button.isClickable = true
        button.isFocusable = true
        
        button.setOnClickListener {
            val emoji = button.text.toString()
            Log.d("EmojiPickerView", "Emoji selected: $emoji")
            onEmojiSelectedListener?.onEmojiSelected(emoji)
        }
    }
}
