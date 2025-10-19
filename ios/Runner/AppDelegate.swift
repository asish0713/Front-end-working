import Flutter
import UIKit
import SwiftUI

// Keyboard Constants - Mirror of Flutter KeyboardConstants
struct KeyboardConstants {
    // Method Channel Configuration
    static let methodChannelName = "com.sona.keyboard"
    
    // Method Names
    static let getKeyboardSettings = "getKeyboardSettings"
    static let saveKeyboardSettings = "saveKeyboardSettings"
    static let requestKeyboardPermission = "requestKeyboardPermission"
    static let isKeyboardEnabled = "isKeyboardEnabled"
    static let isKeyboardDefault = "isKeyboardDefault"
    static let openSystemSettings = "openSystemSettings"
    static let getAuthToken = "getAuthToken"
    static let isTokenValid = "isTokenValid"
    static let getApiConfig = "getApiConfig"
    static let isFlutterAppActive = "isFlutterAppActive"
    static let syncTokens = "syncTokens"
    static let checkKeyboardAccessStatus = "checkKeyboardAccessStatus"
    
    // Native UI Method Names (added to existing keyboard channel)
    static let openNativeSwiftUI = "openNativeSwiftUI"
    static let getNativeData = "getNativeData"
    
    // Layout Types
    static let layoutQwerty = "qwerty"
    static let layoutSona = "sona"
    
    // Theme Types
    static let themeLight = "light"
    static let themeDark = "dark"
    static let themeAuto = "auto"
    
    // Default Configuration
    static let defaultSettings: [String: Any] = [
        "isEnabled": false,
        "currentLayout": layoutQwerty,
        "showSwitchButton": true,
        "enableHapticFeedback": true,
        "enableSoundFeedback": false,
        "theme": themeAuto,
        "layoutConfigs": [:],
        "enableApiFeatures": false,
        "apiEndpoint": "",
        "enableAutoComplete": false,
        "enableTranslation": false,
        "enableSpellCheck": false,
        "showEmoji": true,
        "doubleTapPeriod": true,
        "autoCapitalization": true,
    ]
    
    // Error Codes
    static let errorUnsupportedMethod = "UNSUPPORTED_METHOD"
    static let errorGetSettings = "GET_SETTINGS_ERROR"
    static let errorSaveSettings = "SAVE_SETTINGS_ERROR"
    static let errorPermission = "PERMISSION_ERROR"
    static let errorCheckStatus = "CHECK_STATUS_ERROR"
    static let errorOpenSettings = "OPEN_SETTINGS_ERROR"
    static let errorGetToken = "GET_TOKEN_ERROR"
    static let errorCheckToken = "CHECK_TOKEN_ERROR"
    static let errorGetApiConfig = "GET_API_CONFIG_ERROR"
    static let errorCheckAppState = "CHECK_APP_STATE_ERROR"
    static let errorOpenUI = "OPEN_UI_ERROR"
    static let errorCheckKeyboardAccessStatus = "CHECK_KEYBOARD_ACCESS_STATUS_ERROR"
    
    //App Group Identifier
    static let appGroupIdentifier = "group.hellosonakeyboard.share"
    static let appGroupTokenKey = "sonakeyboard_tokens"
    static let appGroupRefreshTokenKey = "sonakeyboard_refresh_tokens"
    static let appGroupFullAccessKeyboardKey = "sonakeyboard_full_access_keyboard"
    static let appGroupKeyboardSettings = "sonakeyboard_keyboard_settings"
}

struct KeyboardAccessStatusService {
    
    static func saveKeyboardAccessStatus(_ isEnabled: Bool) {
        UserDefaultUtil.saveValueToAppGroup(isEnabled, forKey: KeyboardConstants.appGroupFullAccessKeyboardKey, groupIdentifier: KeyboardConstants.appGroupIdentifier)
    }
    
    static func isFullAccessKeyboardEnabled() -> Bool {
        return UserDefaultUtil.getValueFromAppGroup(Bool.self, forKey: KeyboardConstants.appGroupFullAccessKeyboardKey, groupIdentifier: KeyboardConstants.appGroupIdentifier, defaultValue: false) ?? false
    }

    //MAKR: - Check keyboard access status on launch
   static func checkKeyboardAccessStatusOnLaunch() -> Bool {
        let vc = UIInputViewController()
        let status = vc.hasFullAccess
        let prevStatus = KeyboardAccessStatusService.isFullAccessKeyboardEnabled()
        if status != prevStatus {
            KeyboardAccessStatusService.saveKeyboardAccessStatus(status)
        }
        return status
   }
   
   static func isKeyboardExtensionEnabled() -> Bool {
    guard let bundleIdentifier = Bundle.main.bundleIdentifier else {
        return false
    }
    
    let keyboardBundleIdentifier = "\(bundleIdentifier).SonaKeyboard"
    
    // Check if keyboard extension is in the list of enabled keyboards
    if let keyboards = UserDefaults.standard.object(forKey: "AppleKeyboards") as? [String] {
        return keyboards.contains(keyboardBundleIdentifier)
    }
    return false
    }
}

// Keyboard Method Channel Handler
class KeyboardMethodChannel: NSObject, FlutterPlugin {
    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: KeyboardConstants.methodChannelName, binaryMessenger: registrar.messenger())
        let instance = KeyboardMethodChannel()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
            // Settings Management
        case KeyboardConstants.getKeyboardSettings:
            handleGetKeyboardSettings(result: result)
        case KeyboardConstants.saveKeyboardSettings:
            handleSaveKeyboardSettings(call: call, result: result)
            // System Operations
        case KeyboardConstants.requestKeyboardPermission:
            handleRequestKeyboardPermission(result: result)
        case KeyboardConstants.isKeyboardEnabled:
            handleIsKeyboardEnabled(result: result)
        case KeyboardConstants.isKeyboardDefault:
            // This method is not implemented on iOS as keyboards cannot be set as default programmatically
            result(false)
        case KeyboardConstants.openSystemSettings:
            handleOpenSystemSettings(result: result)
            
            // Token Management
        case KeyboardConstants.getAuthToken:
            handleGetAuthToken(result: result)
        case KeyboardConstants.isTokenValid:
            handleIsTokenValid(result: result)
            
            // API Configuration
        case KeyboardConstants.getApiConfig:
            handleGetApiConfig(result: result)
            
            // Keyboard State
        case KeyboardConstants.isFlutterAppActive:
            handleIsFlutterAppActive(result: result)
            
            // Native UI Methods (added to existing keyboard channel)
        case KeyboardConstants.openNativeSwiftUI:
            handleOpenNativeSwiftUI(call: call, result: result)
        case KeyboardConstants.getNativeData:
            result("Data from native iOS")
        case KeyboardConstants.syncTokens:
            handleSyncTokens(call: call, result: result)
        case KeyboardConstants.checkKeyboardAccessStatus:
            handleCheckKeyboardAccessStatus(result: result)
        default:
            result(FlutterError(code: KeyboardConstants.errorUnsupportedMethod,
                                message: "Method \(call.method) is not supported",
                                details: nil))
        }
    }
    
    // Settings Management Handlers
    private func handleGetKeyboardSettings(result: @escaping FlutterResult) {
        do {
            let settings = getCurrentKeyboardSettings()
            
            var defaultSettings = KeyboardConstants.defaultSettings
            defaultSettings["showEmoji"] = settings.isEmojiEnabled
            defaultSettings["doubleTapPeriod"] = settings.isDoubleTapSpaceEnabled
            defaultSettings["autoCapitalization"] = settings.isAutoCapitalizationEnabled
    
            result(defaultSettings)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorGetSettings,
                                message: "Failed to get keyboard settings: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    private func handleSaveKeyboardSettings(call: FlutterMethodCall, result: @escaping FlutterResult) {
        do {
            guard let settings = call.arguments as? [String: Any] else {
                result(FlutterError(code: KeyboardConstants.errorSaveSettings,
                                    message: "Invalid settings data",
                                    details: nil))
                return
            }
            // TODO: Implement saving keyboard settings to UserDefaults
            saveKeyboardSetting(settings)
            result(true)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorSaveSettings,
                                message: "Failed to save keyboard settings: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    // System Operations Handlers
    private func handleRequestKeyboardPermission(result: @escaping FlutterResult) {
        do {
            let isOpened = try openAppSettings()
            //print("handleRequestKeyboardPermission isOpened: \(isOpened)")
            result(isOpened)
        } catch {
            //print("Error opening app settings: \(error)")
            result(FlutterError(code: KeyboardConstants.errorPermission,
                                message: "Failed to request keyboard permission: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    private func handleIsKeyboardEnabled(result: @escaping FlutterResult) {
        do {
            // TODO: Implement checking if keyboard is enabled in system settings
            let isEnabled = KeyboardAccessStatusService.isKeyboardExtensionEnabled()
            print("isFullAccessKeyboardEnabled: \(isEnabled)")
            result(isEnabled)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorCheckStatus,
                                message: "Failed to check keyboard status: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    private func handleOpenSystemSettings(result: @escaping FlutterResult) {
        do {
            // TODO: Implement opening system keyboard settings
            result(nil)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorOpenSettings,
                                message: "Failed to open system settings: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    // Token Management Handlers
    private func handleGetAuthToken(result: @escaping FlutterResult) {
        do {
            // TODO: Implement getting auth token from Keychain
            result(nil)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorGetToken,
                                message: "Failed to get auth token: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    private func handleIsTokenValid(result: @escaping FlutterResult) {
        do {
            // TODO: Implement checking token validity
            result(false)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorCheckToken,
                                message: "Failed to check token validity: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    // API Configuration Handlers
    private func handleGetApiConfig(result: @escaping FlutterResult) {
        do {
            // TODO: Implement getting API configuration
            let config: [String: Any] = [
                "baseUrl": "",
                "headers": [:],
                "timeout": 30000,
                "contentType": "application/json; charset=utf-8"
            ]
            result(config)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorGetApiConfig,
                                message: "Failed to get API config: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    // Keyboard State Handlers
    private func handleIsFlutterAppActive(result: @escaping FlutterResult) {
        do {
            // TODO: Implement checking if Flutter app is active
            result(true)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorCheckAppState,
                                message: "Failed to check app state: \(error.localizedDescription)",
                                details: nil))
        }
    }
    
    // Native UI Handlers (added to existing keyboard channel)
    private func handleOpenNativeSwiftUI(call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard let args = call.arguments as? [String: Any],
              let title = args["title"] as? String,
              let message = args["message"] as? String else {
            result(FlutterError(code: KeyboardConstants.errorOpenUI,
                                message: "Invalid arguments",
                                details: nil))
            return
        }
        
        DispatchQueue.main.async {
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                let swiftUIView = NativeSwiftUIView(title: title, message: message)
                let hostingController = UIHostingController(rootView: swiftUIView)
                window.rootViewController?.present(hostingController, animated: true) {
                    result("Native SwiftUI opened")
                }
            } else {
                result(FlutterError(code: KeyboardConstants.errorOpenUI,
                                    message: "Could not present SwiftUI view",
                                    details: nil))
            }
        }
    }
    
    private func saveDataAppGroup(key: String, value: String){
        let groupId = KeyboardConstants.appGroupIdentifier
        UserDefaultUtil.saveValueToAppGroup(value, forKey: key, groupIdentifier: groupId)
    }
    
    private func clearDataAppGroup(key: String){
        let groupId = KeyboardConstants.appGroupIdentifier
        UserDefaultUtil.removeDataFromAppGroup(forKey: key, groupIdentifier: groupId)
    }
    
    private func getDataAppGroup(key: String) -> String? {
        return UserDefaultUtil.getValueFromAppGroup(String.self, forKey: key, groupIdentifier: KeyboardConstants.appGroupIdentifier)
    }
    
    private func openAppSettings() throws -> Bool {
        do {
            guard let  url = URL(string: UIApplication.openSettingsURLString) else {
                throw URLError(.badURL)
            }
            
            guard UIApplication.shared.canOpenURL(url) else {
                throw NSError(domain: "AppSettings", code: 1, userInfo: [NSLocalizedDescriptionKey: "Cannot open settings URL"])
            }
            var isSuccess = true
            UIApplication.shared.open(url, options: [:]) { success in
                if success {
                    KeyboardAccessStatusService.saveKeyboardAccessStatus(true)
                }else{
                    isSuccess = false
                }
            }
            return isSuccess
        } catch {
            throw error
        }
    }
    
    private func handleSyncTokens(call: FlutterMethodCall, result: @escaping FlutterResult) {
        //        print("handleSyncTokens :: Sync tokens called on iOS")
        if let params = call.arguments as? [String: Any],
           let accessToken = params["accessToken"] as? String,
           let refreshToken = params["refreshToken"] as? String {
            //            print("handleSyncTokens :: Access Token: \(accessToken)")
            //            print("handleSyncTokens :: Refresh Token: \(refreshToken)")
            
            let groupId = KeyboardConstants.appGroupIdentifier
            let accessTokenKey = KeyboardConstants.appGroupTokenKey
            let refreshTokenKey = KeyboardConstants.appGroupRefreshTokenKey
            let savedAccessToken = getDataAppGroup(key: accessTokenKey)
            let savedRefreshToken = getDataAppGroup(key: refreshTokenKey)
            
            //            print("handleSyncTokens :: Saved Access Token: \(savedAccessToken ?? "nil")")
            //            print("handleSyncTokens :: Saved Refresh Token: \(savedRefreshToken ?? "nil")")
            
            if savedAccessToken == nil {
                saveDataAppGroup(key: accessTokenKey, value: accessToken)
            }else{
                //                print("handleSyncTokens :: Access token already exists in App Group, not overwriting.")
                if savedAccessToken != accessToken {
                    clearDataAppGroup(key: accessTokenKey)
                    saveDataAppGroup(key: accessTokenKey, value: accessToken)
                }
            }
            
            if savedRefreshToken == nil {
                saveDataAppGroup(key: refreshTokenKey, value: refreshToken)
            }else {
                //                print("handleSyncTokens :: Refresh token already exists in App Group, not overwriting.")
                if savedRefreshToken != refreshToken {
                    clearDataAppGroup(key: refreshTokenKey)
                    saveDataAppGroup(key: refreshTokenKey, value: refreshToken)
                }
            }
            result(true)
        }
    }
    
    //MARK: - Emoji Handling
    private func getCodableData<T:Codable>(_ type: T.Type,forKey key: String) -> T? {
        return UserDefaultUtil.getCodableFromAppGroup(T.self, forKey:key, groupIdentifier: KeyboardConstants.appGroupIdentifier)
    }
    
    private func saveCodableData<T:Codable>(_ data: T, forKey key: String) {
        UserDefaultUtil.saveCodableToAppGroup(data, forKey: key, groupIdentifier: KeyboardConstants.appGroupIdentifier)
    }
    
    private func getCurrentKeyboardSettings() -> KeyboardSettingsModel {
        if let settings = getCodableData(KeyboardSettingsModel.self, forKey: KeyboardConstants.appGroupKeyboardSettings ){
            return settings
        }
        return KeyboardSettingsModel() //Default settings
    }
    
    private func saveKeyboardSetting(_ keyboardSettings: [String:Any]){
        var settings = getCurrentKeyboardSettings()
        if let isEmojiEnabled = keyboardSettings["showEmoji"] as? Bool {
            settings.isEmojiEnabled = isEmojiEnabled
        }
        if let isDoubleTapSpaceEnabled = keyboardSettings["doubleTapPeriod"] as? Bool {
            settings.isDoubleTapSpaceEnabled = isDoubleTapSpaceEnabled
        }
        if let isAutoCapitalizationEnabled = keyboardSettings["autoCapitalization"] as? Bool {
            settings.isAutoCapitalizationEnabled = isAutoCapitalizationEnabled
        }
        saveCodableData(settings, forKey: KeyboardConstants.appGroupKeyboardSettings)
    }
    
    private func handleCheckKeyboardAccessStatus(result: @escaping FlutterResult) {
        do {
            let status =  KeyboardAccessStatusService.checkKeyboardAccessStatusOnLaunch()
            print("Keyboard status: \(status)")
            result(status)
        } catch {
            result(FlutterError(code: KeyboardConstants.errorCheckKeyboardAccessStatus,
                                message: "Failed to check keyboard access status: \(error.localizedDescription)",
                                details: nil))
        }
    }
        
}

@main
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)
        
        // Register custom keyboard method channel (now includes native UI functionality)
        if let registrar = self.registrar(forPlugin: "KeyboardMethodChannel") {
            KeyboardMethodChannel.register(with: registrar)
        }
        
        _ = KeyboardAccessStatusService.checkKeyboardAccessStatusOnLaunch()
        
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
