# Keyboard Settings System

## Overview

This document describes the keyboard settings system that allows Flutter to save and retrieve keyboard configuration settings, which are then applied to the native Android keyboard service (`ModernSonaKeyboardService`).

## Architecture

```
Flutter App
    ↓ (Method Channel)
KeyboardRepository → PlatformDataSource → MainActivity.kt
    ↓ (SharedPreferences + Broadcast)
ModernSonaKeyboardService.kt
    ↓ (Applied Settings)
Keyboard UI & Behavior
```

## Supported Settings

### 1. Show/Hide Emoji Button (`showEmoji`)
- **Type**: `boolean`
- **Default**: `true`
- **Description**: Controls whether emoji buttons are visible on the keyboard
- **Behavior**: 
  - **Top emoji icon** (`btnSmile`): Only shows for QWERTY layouts on Fold 7 devices when `true`
  - **Bottom emoji key** (`btnEmoji`): Only shows for standard QWERTY layout when `true`
  - When `false`: Both emoji buttons are hidden regardless of layout

### 2. Double-Tap Period (`doubleTapPeriod`)
- **Type**: `boolean`
- **Default**: `true`
- **Description**: Enables double-tap space bar to insert period and space
- **Behavior**: 
  - When `true`: Double-tapping space within 500ms inserts ". " (period + space)
  - When `false`: Always inserts just " " (space)

## Implementation Details

### Flutter Side

#### Constants (`lib/core/constants/keyboard_constants.dart`)
```dart
static const Map<String, dynamic> defaultSettings = {
  // ... existing settings
  'showEmoji': true,
  'doubleTapPeriod': true,
};
```

#### Usage Example
```dart
// Save settings
await keyboardRepository.saveKeyboardSettings({
  'showEmoji': false,        // Hide emoji button
  'doubleTapPeriod': true,   // Enable double-tap period
  // ... other settings
});

// Get current settings
final settings = await keyboardRepository.getKeyboardSettings();
print('Show emoji: ${settings['showEmoji']}');
print('Double tap period: ${settings['doubleTapPeriod']}');
```

### Android Side

#### Constants (`android/app/src/main/kotlin/com/sona/dev/constants/KeyboardConstants.kt`)
```kotlin
// Preference Keys
const val PREF_KEY_SHOW_EMOJI = "showEmoji"
const val PREF_KEY_DOUBLE_TAP_PERIOD = "doubleTapPeriod"

// Default Values
const val DEFAULT_SHOW_EMOJI = true
const val DEFAULT_DOUBLE_TAP_PERIOD = true
```

#### MainActivity.kt
- **`SAVE_KEYBOARD_SETTINGS`**: Saves settings to SharedPreferences with key "keyboard_settings"
- **`GET_KEYBOARD_SETTINGS`**: Retrieves actual saved settings from SharedPreferences (not hardcoded defaults)

#### ModernSonaKeyboardService.kt
- **`loadKeyboardSettings()`**: Loads settings from SharedPreferences on service creation
- **`refreshKeyboardSettings()`**: Reloads settings when keyboard becomes active or when broadcast received
- **`updateEmojiButtonState()`**: Controls emoji button visibility based on `showEmoji` setting and device type
- **`handleSpaceKeyPress()`**: Implements double-tap period functionality
- **`settingsChangeReceiver`**: Broadcast receiver for immediate settings synchronization

## Method Channel Methods

### `saveKeyboardSettings`
- **Purpose**: Save keyboard settings from Flutter to native
- **Parameters**: `Map<String, dynamic>` containing settings
- **Returns**: `boolean` indicating success
- **Storage**: SharedPreferences with key "keyboard_settings"

### `getKeyboardSettings`
- **Purpose**: Retrieve current keyboard settings from native
- **Parameters**: None
- **Returns**: `Map<String, dynamic>` containing all settings
- **Source**: SharedPreferences (actual saved values, not defaults)

## Settings Flow

### 1. Saving Settings
```
Flutter → KeyboardRepository → PlatformDataSource → MainActivity.kt → SharedPreferences → Broadcast
```

### 2. Loading Settings
```
ModernSonaKeyboardService.onCreate() → loadKeyboardSettings() → SharedPreferences → Internal Variables
```

### 3. Applying Settings
```
onStartInputView() → refreshKeyboardSettings() → updateEmojiButtonState() → UI Update
Broadcast Received → refreshKeyboardSettings() → updateEmojiButtonState() → UI Update
handleSpaceKeyPress() → doubleTapPeriod check → Space Key Behavior
```

### 4. Retrieving Settings
```
Flutter → getKeyboardSettings() → MainActivity.kt → SharedPreferences → Flutter
```

## Key Features

### ✅ **Real-time Settings Application**
- Settings are loaded when keyboard service starts
- Settings are refreshed when keyboard becomes active
- **Immediate synchronization**: Settings changes are broadcast to keyboard service instantly
- Changes take effect immediately without restart

### ✅ **Persistent Storage**
- Settings stored in SharedPreferences
- Survives app restarts and device reboots
- Consistent across Flutter and native sides

### ✅ **Default Values**
- Sensible defaults for all settings
- Graceful fallback if settings are missing
- No breaking changes for existing users

### ✅ **Type Safety**
- Strongly typed constants across platforms
- Compile-time checking prevents errors
- Consistent naming conventions

## Testing

### Manual Testing
1. **Save settings from Flutter**:
   ```dart
   await keyboardRepository.saveKeyboardSettings({
     'showEmoji': false,
     'doubleTapPeriod': true,
   });
   ```

2. **Verify emoji button is hidden**:
   - Open keyboard in any app
   - Emoji button should not be visible

3. **Test double-tap period**:
   - Tap space bar twice quickly
   - Should insert ". " (period + space)
   - Single tap should insert just " "

4. **Verify settings retrieval**:
   ```dart
   final settings = await keyboardRepository.getKeyboardSettings();
   assert(settings['showEmoji'] == false);
   assert(settings['doubleTapPeriod'] == true);
   ```

### Automated Testing
Use the existing keyboard method channel test (`lib/features/keyboard/test_keyboard_communication.dart`) to verify:
- Settings can be saved successfully
- Settings can be retrieved correctly
- Method channel communication works properly

## Troubleshooting

### Settings Not Applied
1. **Check SharedPreferences**: Verify settings are saved with correct key "keyboard_settings"
2. **Check Service Lifecycle**: Ensure `refreshKeyboardSettings()` is called in `onStartInputView()`
3. **Check Logs**: Look for "Loaded keyboard settings" log messages

### Emoji Button Still Visible
1. **Verify setting value**: Check that `showEmoji` is actually `false` in SharedPreferences
2. **Check device type and layout**: 
   - **Top emoji icon**: Only shows for QWERTY layouts on Fold 7 devices when `showEmoji` is true
   - **Bottom emoji key**: Only shows for standard QWERTY layout when `showEmoji` is true
3. **Check logs**: Look for "UPDATING EMOJI BUTTON STATE" logs to see the logic evaluation
4. **Force refresh**: Call `refreshKeyboardSettings()` manually

### Double-Tap Period Not Working
1. **Check timing**: Double-tap must be within 500ms (`DOUBLE_TAP_THRESHOLD`)
2. **Verify setting**: Ensure `doubleTapPeriod` is `true` in SharedPreferences
3. **Check logs**: Look for "Double tap space" or "Single tap space" log messages

## Recent Improvements (2024)

### ✅ **Fixed Settings Synchronization Issue**
- **Problem**: Flutter settings changes were not being applied to native keyboard service
- **Root Cause**: Repository was only saving to local storage, not calling native platform
- **Solution**: Updated `KeyboardRepositoryImpl.saveKeyboardSettings()` to sync with both local storage and native platform
- **Result**: Settings now take effect immediately without requiring keyboard restart

### ✅ **Fixed Emoji Button Logic**
- **Problem**: Emoji buttons had incorrect visibility logic for different device types and layouts
- **Root Cause**: Logic was checking for standard QWERTY layout only, not Fold 7 QWERTY layouts
- **Solution**: Updated `updateEmojiButtonState()` to properly handle all QWERTY layout variants
- **Result**: 
  - Top emoji icon shows correctly for Fold 7 QWERTY layouts
  - Bottom emoji key shows correctly for standard QWERTY layout
  - Both buttons respect the `showEmoji` setting

### ✅ **Added Comprehensive Debug Logging**
- **Flutter Side**: Logs toggle changes and settings being sent
- **MainActivity**: Logs received settings and SharedPreferences operations
- **Keyboard Service**: Logs settings loading, broadcast reception, and emoji button state updates
- **Result**: Easy troubleshooting and verification of settings flow

### ✅ **Added Immediate Settings Broadcast**
- **Problem**: Settings only refreshed when keyboard became active
- **Solution**: Added broadcast receiver in keyboard service to receive immediate settings changes
- **Implementation**: `com.sona.keyboard.SETTINGS_CHANGED` broadcast with `RECEIVER_NOT_EXPORTED` for Android 12+
- **Result**: Settings changes are applied instantly

## Future Enhancements

### Potential New Settings
- **Haptic Feedback Intensity**: Control vibration strength
- **Key Sound Volume**: Adjust keyboard sound levels
- **Auto-Capitalization**: Control automatic capitalization
- **Gesture Typing**: Enable/disable swipe typing
- **Theme Customization**: More granular theme controls

### Implementation Pattern
When adding new settings:
1. Add constants to `KeyboardConstants.kt` and `keyboard_constants.dart`
2. Add to `DEFAULT_SETTINGS` in both files
3. Add loading logic in `loadKeyboardSettings()`
4. Add application logic in appropriate keyboard methods
5. Update this documentation

## Related Files

### Flutter
- `lib/core/constants/keyboard_constants.dart` - Constants and defaults
- `lib/features/keyboard/data/datasources/keyboard_platform_data_source.dart` - Method channel implementation
- `lib/features/keyboard/presentation/bloc/keyboard_settings_bloc.dart` - Settings management

### Android
- `android/app/src/main/kotlin/com/sona/dev/constants/KeyboardConstants.kt` - Constants
- `android/app/src/main/kotlin/com/sona/dev/MainActivity.kt` - Method channel handler
- `android/app/src/main/kotlin/com/sona/dev/ModernSonaKeyboardService.kt` - Settings application

### Documentation
- `README_METHOD_CHANNEL_CONSISTENCY.md` - Method channel constants
- `lib/features/keyboard/README_TEST.md` - Testing guide

---

**🎯 This system provides a robust, type-safe way to manage keyboard settings across Flutter and native platforms!**
