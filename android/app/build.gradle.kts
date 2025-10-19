import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("org.jetbrains.kotlin.plugin.compose")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.sona.dev"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    composeOptions {
        kotlinCompilerExtensionVersion = "2.2.0"
    }

    buildFeatures {
        compose = true
        viewBinding = true
        buildConfig = true
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "ai.hellosona.app.main"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
//        minSdk = flutter.minSdkVersion
//        targetSdk = flutter.targetSdkVersion
//        versionCode = flutter.versionCode
//        versionName = flutter.versionName
        minSdk = flutter.minSdkVersion
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    flavorDimensions += "environment"
    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationId = "ai.hellosona.app.main"
            resValue("string", "app_name", "Sona Dev")
            buildConfigField("String", "FLAVOR", "\"dev\"")
            // Flavor-specific icon resources
            resValue("mipmap", "ic_launcher", "@mipmap/ic_launcher_dev")
            resValue("mipmap", "ic_launcher_round", "@mipmap/ic_launcher_dev")
        }
        create("staging") {
            dimension = "environment"
            applicationId = "ai.hellosona.app.main" 
            resValue("string", "app_name", "Sona Staging")
            buildConfigField("String", "FLAVOR", "\"staging\"")
            // Flavor-specific icon resources
            resValue("mipmap", "ic_launcher", "@mipmap/ic_launcher_staging")
            resValue("mipmap", "ic_launcher_round", "@mipmap/ic_launcher_staging")
        }
        create("prod") {
            dimension = "environment"
            applicationId = "ai.hellosona.app.main"
            resValue("string", "app_name", "Sona")
            buildConfigField("String", "FLAVOR", "\"prod\"")
            // Flavor-specific icon resources
            resValue("mipmap", "ic_launcher", "@mipmap/ic_launcher_prod")
            resValue("mipmap", "ic_launcher_round", "@mipmap/ic_launcher_prod")
        }
    }


    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("release")
        }
        debug {
            // TODO: Add your own signing config for the debug build.
            // Signing with the debug keys for now, so `flutter run --debug` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    // Core Android dependencies
    implementation("androidx.core:core-ktx:1.16.0")
    implementation("androidx.lifecycle:lifecycle-runtime-ktx:2.9.2")
    implementation("androidx.activity:activity-ktx:1.10.1")
    implementation("androidx.core:core:1.16.0")
    
    // RecyclerView dependency
    implementation("androidx.recyclerview:recyclerview:1.3.2")
    
    // ConstraintLayout dependency
    implementation("androidx.constraintlayout:constraintlayout:2.1.4")
    
    // Compose dependencies  
    implementation(platform("androidx.compose:compose-bom:2025.07.00"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.ui:ui-graphics")
    implementation("androidx.compose.ui:ui-tooling-preview")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.runtime:runtime")
    implementation("androidx.activity:activity-compose:1.10.1")
    debugImplementation("androidx.compose.ui:ui-tooling")
    
    // Emoji2 library for full emoji picker
    implementation("androidx.emoji2:emoji2:1.4.0")
    implementation("androidx.emoji2:emoji2-views:1.4.0")
    
    // OkHttp for standalone API calls
    implementation("com.squareup.okhttp3:okhttp:4.12.0")
    
    // Encrypted SharedPreferences for secure token storage
    implementation("androidx.security:security-crypto:1.1.0-alpha06")

    // Gson for JSON parsing
    implementation("com.google.code.gson:gson:2.10.1")

    // Firebase BoM
    implementation(platform("com.google.firebase:firebase-bom:34.1.0"))
    // Google Sign-In 
    implementation("com.google.android.gms:play-services-auth:20.7.0")
    implementation("androidx.cardview:cardview:1.0.0")
}

flutter {
    source = "../.."
}
