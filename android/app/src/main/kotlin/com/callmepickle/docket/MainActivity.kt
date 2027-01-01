package com.callmepickle.docket

import android.annotation.TargetApi
import android.os.Build
import android.os.Bundle
import android.window.SplashScreenView
import io.flutter.embedding.android.FlutterActivity
import java.time.Duration
import java.time.Instant

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            splashScreen.setOnExitAnimationListener(::leaveSplash)
        }
        super.onCreate(savedInstanceState)
    }

    // Flutter is often ready before the mark has finished drawing, so the splash
    // stays until it has, then fades into the app.
    @TargetApi(Build.VERSION_CODES.S)
    private fun leaveSplash(splash: SplashScreenView) {
        val start = splash.iconAnimationStart
        val length = splash.iconAnimationDuration
        val left = if (start == null || length == null) {
            0L
        } else {
            (length - Duration.between(start, Instant.now())).toMillis().coerceAtLeast(0L)
        }
        splash.animate()
            .alpha(0f)
            .setStartDelay(left)
            .setDuration(SPLASH_FADE_MS)
            .withEndAction(splash::remove)
    }

    private companion object {
        const val SPLASH_FADE_MS = 250L
    }
}
