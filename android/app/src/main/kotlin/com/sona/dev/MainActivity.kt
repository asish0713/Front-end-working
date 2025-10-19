package com.sona.dev

import android.content.Context
import android.content.Intent
import android.os.Build
import android.provider.Settings
import android.util.Log
import android.view.inputmethod.InputMethodManager
import com.sona.dev.viewmodel.KeyboardViewModel
import com.sona.dev.data.ToneAndPersonaSyncService
import com.sona.dev.helper.DeviceHelper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.sona.keyboard"
    
    companion object {
        private var keyboardViewModel: KeyboardViewModel? = null
        
        fun getKeyboardViewModel(): KeyboardViewModel? = keyboardViewModel
        
        fun setKeyboardViewModel(viewModel: KeyboardViewModel) {
            keyboardViewModel = viewModel
        }
    }


    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        // Create method channel once
        val methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        
        // Initialize keyboard ViewModel with standalone API service
        val apiService = StandaloneKeyboardApiService(this)
        val viewModel = KeyboardViewModel(apiService, this)
        setKeyboardViewModel(viewModel)
        
        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                // Keyboard Methods
                KeyboardConstants.GET_KEYBOARD_SETTINGS -> {
                    val settings = getKeyboardSettings()
                    result.success(settings)
                }
                KeyboardConstants.SAVE_KEYBOARD_SETTINGS -> {
                    val settings = call.arguments as? Map<*, *>
                    if (settings != null) {
                        // Save settings to SharedPreferences
                        val prefs = context.getSharedPreferences("keyboard_settings", Context.MODE_PRIVATE)
                        val editor = prefs.edit()
                        settings.forEach { (key, value) ->
                            when (value) {
                                is String -> editor.putString(key.toString(), value)
                                is Boolean -> editor.putBoolean(key.toString(), value)
                                is Int -> editor.putInt(key.toString(), value)
                                is Long -> editor.putLong(key.toString(), value)
                                is Float -> editor.putFloat(key.toString(), value)
                            }
                        }
                        editor.apply()
                        
                        // Notify keyboard service to refresh settings immediately
                        notifyKeyboardServiceSettingsChanged()
                        
                        result.success(true)
                    } else {
                        result.success(false)
                    }
                }
                KeyboardConstants.REQUEST_KEYBOARD_PERMISSION -> {
                    val isEnabled = isKeyboardEnabled()
                    if (isEnabled) {
                        val isDefault = isKeyboardDefault()
                        if (isDefault) {
                            result.success(true)
                        } else {
                            // Enabled but not default - open settings to set as default
                            openInputMethodSettings()
                            result.success(false)
                        }
                    } else {
                        // Not enabled - open settings to enable
                        openInputMethodSettings()
                        result.success(false)
                    }
                }
                KeyboardConstants.IS_KEYBOARD_ENABLED -> {
                    result.success(isKeyboardEnabled())
                }
                KeyboardConstants.IS_KEYBOARD_DEFAULT -> {
                    result.success(isKeyboardDefault())
                }
                KeyboardConstants.OPEN_SYSTEM_SETTINGS -> {
                    openInputMethodSettings()
                    result.success(null)
                }
                KeyboardConstants.OPEN_INPUT_METHOD_PICKER -> {
                    openInputMethodPicker()
                    result.success(null)
                }
                KeyboardConstants.GET_AUTH_TOKEN -> {
                    // This method is called by the keyboard extension to get tokens
                    // We need to get tokens from Flutter's secure storage
                    // For now, return null as the keyboard extension should use its own storage
                    result.success(null)
                }
                KeyboardConstants.IS_TOKEN_VALID -> {
                    result.success(false)
                }
                KeyboardConstants.GET_API_CONFIG -> {
                    result.success(mapOf(
                        "endpoint" to "",
                        "apiKey" to "",
                        "enabled" to false
                    ))
                }
                KeyboardConstants.IS_FLUTTER_APP_ACTIVE -> {
                    result.success(true)
                }
                
                // Configuration Sync Method
                KeyboardConstants.SYNC_CONFIG -> {
                    val config = call.arguments as? Map<String, Any>
                    if (config != null) {
                        KeyboardConfig.syncConfigFromFlutter(this, config)
                        result.success(true)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Config is required", null)
                    }
                }
                // Token Sync Method
                KeyboardConstants.SYNC_TOKENS -> {
                    val arguments = call.arguments as? Map<String, Any>
                    val accessToken = arguments?.get("accessToken") as? String
                    val refreshToken = arguments?.get("refreshToken") as? String
                    
                    if (accessToken != null && refreshToken != null) {
                        if (accessToken.isEmpty() && refreshToken.isEmpty()) {
                            // Clear tokens
                            val success = TokenSyncService.clearTokens(this)
                            result.success(success)
                        } else {
                            // Store tokens
                            val success = TokenSyncService.syncTokens(this, accessToken, refreshToken)
                            result.success(success)
                        }
                    } else {
                        result.error("INVALID_ARGUMENTS", "Access token and refresh token are required", null)
                    }
                }
                
                // Tone and Persona Sync Methods
                KeyboardConstants.SYNC_TONES -> {
                    val tonesJson = call.arguments as? String
                    if (tonesJson != null) {
                        val success = ToneAndPersonaSyncService.syncTones(this, tonesJson)
                        result.success(success)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Tones JSON is required", null)
                    }
                }
                
                KeyboardConstants.SYNC_PERSONAS -> {
                    val personasJson = call.arguments as? String
                    if (personasJson != null) {
                        val success = ToneAndPersonaSyncService.syncPersonas(this, personasJson)
                        result.success(success)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Personas JSON is required", null)
                    }
                }
                
                KeyboardConstants.SYNC_TONE_AND_PERSONA -> {
                    val arguments = call.arguments as? Map<String, Any>
                    val tonesJson = arguments?.get("tones") as? String
                    val personasJson = arguments?.get("personas") as? String
                    
                    if (tonesJson != null && personasJson != null) {
                        val success = ToneAndPersonaSyncService.syncToneAndPersona(this, tonesJson, personasJson)
                        result.success(success)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Both tones and personas JSON are required", null)
                    }
                }
                
                // Native UI Methods
                KeyboardConstants.OPEN_NATIVE_SWIFTUI -> {
                    result.success("SwiftUI not available on Android")
                }
                KeyboardConstants.OPEN_NATIVE_COMPOSE_UI -> {
                    result.success("Compose UI opened")
                }
                KeyboardConstants.GET_NATIVE_DATA -> {
                    result.success(mapOf(
                        "platform" to "Android",
                        "version" to Build.VERSION.SDK_INT.toString()
                    ))
                }
                KeyboardConstants.GET_DEVICE_INFO -> {
                    val deviceInfo = DeviceHelper.getDetailedFoldStateInfo(this)
                    val deviceName = DeviceHelper.getSamsungDeviceName()
                    result.success(mapOf(
                        "deviceName" to deviceName,
                        "manufacturer" to Build.MANUFACTURER,
                        "model" to Build.MODEL,
                        "deviceType" to if (DeviceHelper.shouldUseFoldLayout()) KeyboardConstants.DEVICE_TYPE_FOLD else KeyboardConstants.DEVICE_TYPE_STANDARD,
                        "supportsFoldLayouts" to DeviceHelper.shouldUseFoldLayout(),
                        "foldStateInfo" to deviceInfo
                    ))
                }
                KeyboardConstants.GET_RECOMMENDED_LAYOUT -> {
                    val recommendedLayout = DeviceHelper.getDefaultLayoutForDevice(this)
                    result.success(recommendedLayout)
                }
                KeyboardConstants.GET_LAYOUT_RECOMMENDATION_INFO -> {
                    val deviceInfo = DeviceHelper.getDetailedFoldStateInfo(this)
                    val supportsFoldLayouts = DeviceHelper.shouldUseFoldLayout()
                    val shouldUseFoldLayout = DeviceHelper.shouldUseFoldLayout()
                    val isUnfolded = DeviceHelper.isDeviceUnfolded(this)
                    val currentFoldState = DeviceHelper.getCurrentFoldState(this)
                    
                    result.success(mapOf(
                        "deviceType" to if (shouldUseFoldLayout) KeyboardConstants.DEVICE_TYPE_FOLD else KeyboardConstants.DEVICE_TYPE_STANDARD,
                        "supportsFoldLayouts" to supportsFoldLayouts,
                        "shouldUseFoldLayout" to shouldUseFoldLayout,
                        "isUnfolded" to isUnfolded,
                        "currentFoldState" to currentFoldState,
                        "recommendedLayout" to DeviceHelper.getDefaultLayoutForDevice(this),
                        "availableLayouts" to if (shouldUseFoldLayout) {
                            listOf(
                                KeyboardConstants.LAYOUT_FOLD7_UNFOLD_QWERTY,
                                KeyboardConstants.LAYOUT_FOLD7_FOLD_QWERTY,
                                KeyboardConstants.LAYOUT_QWERTY,
                                KeyboardConstants.LAYOUT_SONA
                            )
                        } else {
                            listOf(
                                KeyboardConstants.LAYOUT_QWERTY,
                                KeyboardConstants.LAYOUT_SONA
                            )
                        },
                        "deviceInfo" to deviceInfo
                    ))
                }
                "checkKeyboardEnabled" -> {
                    result.success(isKeyboardEnabled())
                }
                
                else -> {
                    result.error(KeyboardConstants.ERROR_UNSUPPORTED_METHOD, "Method not implemented", null)
                }
            }
        }
    }

    private fun isKeyboardEnabled(): Boolean {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        val enabledInputMethods = imm.enabledInputMethodList
        val packageName = packageName
        
        return enabledInputMethods.any { 
            it.id.contains("ModernSonaKeyboardService") || 
            it.id.contains("$packageName.ModernSonaKeyboardService")
        }
    }

    private fun isKeyboardDefault(): Boolean {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        val currentInputMethod = Settings.Secure.getString(contentResolver, Settings.Secure.DEFAULT_INPUT_METHOD)
        val packageName = packageName
        
        return currentInputMethod?.contains("ModernSonaKeyboardService") == true ||
               currentInputMethod?.contains("$packageName.ModernSonaKeyboardService") == true
    }

    private fun openInputMethodSettings() {
        val intent = Intent(Settings.ACTION_INPUT_METHOD_SETTINGS)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        startActivity(intent)
    }

    private fun openInputMethodPicker() {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        imm.showInputMethodPicker()
    }

    private fun getKeyboardSettings(): Map<String, Any> {
        val prefs = getSharedPreferences("keyboard_settings", Context.MODE_PRIVATE)
        
        return mapOf(
            "isEnabled" to prefs.getBoolean("isEnabled", false),
            "currentLayout" to (prefs.getString("currentLayout", KeyboardConstants.LAYOUT_QWERTY) ?: KeyboardConstants.LAYOUT_QWERTY),
            "showSwitchButton" to prefs.getBoolean("showSwitchButton", KeyboardConstants.DEFAULT_SHOW_SWITCH_BUTTON),
            "enableHapticFeedback" to prefs.getBoolean("enableHapticFeedback", KeyboardConstants.DEFAULT_ENABLE_HAPTIC_FEEDBACK),
            "enableSoundFeedback" to prefs.getBoolean("enableSoundFeedback", KeyboardConstants.DEFAULT_ENABLE_SOUND_FEEDBACK),
            "theme" to (prefs.getString("theme", KeyboardConstants.DEFAULT_THEME) ?: KeyboardConstants.DEFAULT_THEME),
            "layoutConfigs" to emptyMap<String, Any>(),
            "enableApiFeatures" to prefs.getBoolean("enableApiFeatures", false),
            "apiEndpoint" to (prefs.getString("apiEndpoint", "") ?: ""),
            "enableAutoComplete" to prefs.getBoolean("enableAutoComplete", false),
            "enableTranslation" to prefs.getBoolean("enableTranslation", false),
            "enableSpellCheck" to prefs.getBoolean("enableSpellCheck", false),
            "showEmoji" to prefs.getBoolean("showEmoji", KeyboardConstants.DEFAULT_SHOW_EMOJI),
            "doubleTapPeriod" to prefs.getBoolean("doubleTapPeriod", KeyboardConstants.DEFAULT_DOUBLE_TAP_PERIOD),
            "autoCapitalization" to prefs.getBoolean("autoCapitalization", KeyboardConstants.DEFAULT_AUTO_CAPITALIZATION)
        )
    }
    
    private fun notifyKeyboardServiceSettingsChanged() {
        // Send broadcast to notify keyboard service that settings have changed
        val intent = Intent("com.sona.keyboard.SETTINGS_CHANGED")
        intent.setPackage(packageName)
        sendBroadcast(intent)
    }
}
