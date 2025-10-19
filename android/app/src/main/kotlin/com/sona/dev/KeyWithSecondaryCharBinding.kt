package com.sona.dev

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.TextView

/**
 * View binding class for keyboard keys that display both primary and secondary characters.
 * This binding is used for keys like number keys that show both a number and a symbol,
 * or letter keys that might show accented variants as secondary characters.
 * 
 * The binding provides access to both the primary character TextView and the secondary
 * character TextView, allowing the keyboard to display and manage both character types
 * on a single key.
 */
class KeyWithSecondaryCharBinding private constructor(
    private val rootView: FrameLayout,
    /** TextView displaying the primary character of the key */
    val primaryChar: TextView,
    /** TextView displaying the secondary character of the key */
    val secondaryChar: TextView
) {
    /** Root FrameLayout container for the key */
    val root: FrameLayout = rootView

    companion object {
        /**
         * Inflates a new KeyWithSecondaryCharBinding from the layout XML.
         * 
         * @param inflater LayoutInflater instance for inflating views
         * @param parent Parent ViewGroup for the inflated view
         * @param attachToParent Whether to attach the inflated view to the parent
         * @return New KeyWithSecondaryCharBinding instance
         */
        fun inflate(
            inflater: LayoutInflater,
            parent: ViewGroup?,
            attachToParent: Boolean
        ): KeyWithSecondaryCharBinding {
            val root = inflater.inflate(R.layout.key_with_secondary_char, parent, attachToParent) as FrameLayout
            val primaryChar = root.findViewById<TextView>(R.id.primary_char)
            val secondaryChar = root.findViewById<TextView>(R.id.secondary_char)
            return KeyWithSecondaryCharBinding(root, primaryChar, secondaryChar)
        }

        /**
         * Binds an existing View to create a KeyWithSecondaryCharBinding.
         * 
         * @param root The root View to bind (must be a FrameLayout)
         * @return KeyWithSecondaryCharBinding instance for the provided view
         */
        fun bind(root: View): KeyWithSecondaryCharBinding {
            val frameLayout = root as FrameLayout
            val primaryChar = frameLayout.findViewById<TextView>(R.id.primary_char)
            val secondaryChar = frameLayout.findViewById<TextView>(R.id.secondary_char)
            return KeyWithSecondaryCharBinding(frameLayout, primaryChar, secondaryChar)
        }
    }
}
