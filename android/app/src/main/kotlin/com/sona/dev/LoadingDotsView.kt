package com.sona.dev

import android.animation.AnimatorSet
import android.animation.ObjectAnimator
import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.util.AttributeSet
import android.view.View
import android.view.animation.AccelerateDecelerateInterpolator
import kotlin.math.min

class LoadingDotsView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
    defStyleAttr: Int = 0
) : View(context, attrs, defStyleAttr) {

    private val paint = Paint().apply {
        isAntiAlias = true
        style = Paint.Style.FILL
    }

    private var dotColor: Int = Color.WHITE
    private var dotSize: Float = 9f
    private var dotSpacing: Float = 12f

    private var animationSet: AnimatorSet? = null
    private var dot1Scale: Float = 0.3f
    private var dot2Scale: Float = 0.3f
    private var dot3Scale: Float = 0.3f

    fun setDotColor(color: Int) {
        dotColor = color
        paint.color = color
        invalidate()
    }

    fun setDotSize(size: Float) {
        dotSize = size
        invalidate()
    }

    fun startAnimation() {
        stopAnimation()
        
        // Create a single animator set that matches Flutter's timing more closely
        val dot1Animator = ObjectAnimator.ofFloat(this, "dot1Scale", 0.3f, 1.0f).apply {
            duration = 900
            interpolator = AccelerateDecelerateInterpolator()
            repeatCount = ObjectAnimator.INFINITE
            repeatMode = ObjectAnimator.RESTART
        }

        val dot2Animator = ObjectAnimator.ofFloat(this, "dot2Scale", 0.3f, 1.0f).apply {
            duration = 900
            interpolator = AccelerateDecelerateInterpolator()
            repeatCount = ObjectAnimator.INFINITE
            repeatMode = ObjectAnimator.RESTART
            startDelay = 180 // 20% of 900ms to match Flutter's 0.2 interval
        }

        val dot3Animator = ObjectAnimator.ofFloat(this, "dot3Scale", 0.3f, 1.0f).apply {
            duration = 900
            interpolator = AccelerateDecelerateInterpolator()
            repeatCount = ObjectAnimator.INFINITE
            repeatMode = ObjectAnimator.RESTART
            startDelay = 360 // 40% of 900ms to match Flutter's 0.4 interval
        }

        animationSet = AnimatorSet().apply {
            playTogether(dot1Animator, dot2Animator, dot3Animator)
            start()
        }
    }

    fun stopAnimation() {
        animationSet?.cancel()
        animationSet = null
        dot1Scale = 0.3f
        dot2Scale = 0.3f
        dot3Scale = 0.3f
        invalidate()
    }

    fun setDot1Scale(scale: Float) {
        dot1Scale = scale
        invalidate()
    }

    fun setDot2Scale(scale: Float) {
        dot2Scale = scale
        invalidate()
    }

    fun setDot3Scale(scale: Float) {
        dot3Scale = scale
        invalidate()
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        
        val centerY = height / 2f
        val totalWidth = 2 * dotSpacing + 3 * dotSize
        val startX = (width - totalWidth) / 2f + dotSize / 2f

        // Draw first dot
        canvas.save()
        canvas.translate(startX, centerY)
        canvas.scale(dot1Scale, dot1Scale)
        canvas.drawCircle(0f, 0f, dotSize / 2f, paint)
        canvas.restore()

        // Draw second dot
        canvas.save()
        canvas.translate(startX + dotSize + dotSpacing, centerY)
        canvas.scale(dot2Scale, dot2Scale)
        canvas.drawCircle(0f, 0f, dotSize / 2f, paint)
        canvas.restore()

        // Draw third dot
        canvas.save()
        canvas.translate(startX + 2 * (dotSize + dotSpacing), centerY)
        canvas.scale(dot3Scale, dot3Scale)
        canvas.drawCircle(0f, 0f, dotSize / 2f, paint)
        canvas.restore()
    }

    override fun onDetachedFromWindow() {
        super.onDetachedFromWindow()
        stopAnimation()
    }
}
