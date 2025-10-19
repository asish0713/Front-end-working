package com.sona.dev

import android.app.Activity
import android.os.Bundle
import android.widget.Button
import android.widget.TextView

class ComposeTestActivity : Activity() {
    private var counter = 0
    private lateinit var counterTextView: TextView
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        val title = intent.getStringExtra("title") ?: "Native Android UI"
        val message = intent.getStringExtra("message") ?: ""
        
        // Create a simple layout programmatically
        val layout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
            setPadding(32, 32, 32, 32)
            gravity = android.view.Gravity.CENTER
        }
        
        // Header
        val headerText = TextView(this).apply {
            text = "🤖 Android Native UI"
            textSize = 24f
            setTextColor(android.graphics.Color.parseColor("#2196F3"))
            gravity = android.view.Gravity.CENTER
            setPadding(0, 0, 0, 16)
        }
        layout.addView(headerText)
        
        // Title
        val titleText = TextView(this).apply {
            text = title
            textSize = 18f
            setTextColor(android.graphics.Color.BLACK)
            gravity = android.view.Gravity.CENTER
            setPadding(0, 0, 0, 8)
        }
        layout.addView(titleText)
        
        // Message
        if (message.isNotEmpty()) {
            val messageText = TextView(this).apply {
                text = message
                textSize = 14f
                setTextColor(android.graphics.Color.GRAY)
                gravity = android.view.Gravity.CENTER
                setPadding(0, 0, 0, 24)
            }
            layout.addView(messageText)
        }
        
        // Counter section
        val counterLayout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
            gravity = android.view.Gravity.CENTER
            setPadding(0, 16, 0, 16)
            setBackgroundColor(android.graphics.Color.parseColor("#F5F5F5"))
        }
        
        counterTextView = TextView(this).apply {
            text = "Counter: $counter"
            textSize = 20f
            setTextColor(android.graphics.Color.BLACK)
            gravity = android.view.Gravity.CENTER
            setPadding(0, 0, 0, 16)
        }
        counterLayout.addView(counterTextView)
        
        val buttonLayout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.HORIZONTAL
            gravity = android.view.Gravity.CENTER
        }
        
        val decreaseButton = Button(this).apply {
            text = "Decrease"
            setBackgroundColor(android.graphics.Color.parseColor("#F44336"))
            setTextColor(android.graphics.Color.WHITE)
            setOnClickListener {
                counter--
                counterTextView.text = "Counter: $counter"
            }
        }
        buttonLayout.addView(decreaseButton)
        
        val increaseButton = Button(this).apply {
            text = "Increase"
            setBackgroundColor(android.graphics.Color.parseColor("#4CAF50"))
            setTextColor(android.graphics.Color.WHITE)
            setOnClickListener {
                counter++
                counterTextView.text = "Counter: $counter"
            }
        }
        buttonLayout.addView(increaseButton)
        
        counterLayout.addView(buttonLayout)
        layout.addView(counterLayout)
        
        // Info section
        val infoLayout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
            setPadding(16, 16, 16, 16)
            setBackgroundColor(android.graphics.Color.parseColor("#E3F2FD"))
        }
        
        val infoTitle = TextView(this).apply {
            text = "Native Android Features:"
            textSize = 16f
            setTextColor(android.graphics.Color.BLACK)
            setTypeface(null, android.graphics.Typeface.BOLD)
            setPadding(0, 0, 0, 8)
        }
        infoLayout.addView(infoTitle)
        
        val features = listOf(
            "• Traditional Android Views",
            "• Native Android Components",
            "• Direct Platform Integration",
            "• Custom Animations",
            "• Platform-Specific APIs",
            "• Native Input Handling"
        )
        
        features.forEach { feature ->
            val featureText = TextView(this).apply {
                text = feature
                textSize = 12f
                setTextColor(android.graphics.Color.BLACK)
                setPadding(0, 2, 0, 2)
            }
            infoLayout.addView(featureText)
        }
        
        layout.addView(infoLayout)
        
        // Close button
        val closeButton = Button(this).apply {
            text = "Close Native UI"
            setBackgroundColor(android.graphics.Color.parseColor("#FF9800"))
            setTextColor(android.graphics.Color.WHITE)
            setOnClickListener {
                finish()
            }
        }
        layout.addView(closeButton)
        
        setContentView(layout)
    }
}
