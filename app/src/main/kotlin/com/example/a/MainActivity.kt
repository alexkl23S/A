package com.example.a

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.LocalHapticFeedback
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.HapticFeedbackType
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            MaterialTheme {
                RedScreen()
            }
        }
    }
}

@Composable
fun RedScreen() {
    val haptic = LocalHapticFeedback.current
    Surface(
        modifier = Modifier
            .fillMaxSize()
            .clickable {
                haptic.performHapticFeedback(HapticFeedbackType.LongPress)
            },
        color = Color.Red,
    ) {
    }
}
