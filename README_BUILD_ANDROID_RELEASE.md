# 📦 Build Flutter Android App with Keystore (Windows & macOS)

This guide shows how to **build a release-signed Android APK or App Bundle** from your Flutter project, using a **keystore** for signing.

---

## 🧩 Prerequisites

Before starting, make sure you have:
- ✅ Flutter SDK installed (`flutter doctor`)
- ✅ Android Studio or Android SDK tools installed
- ✅ A valid **keystore** (`.jks` file)
  (either existing or newly generated)

---

## 🔑 1. Generate a Keystore

### 🪟 On **Windows**
Open **Command Prompt** and run:

```bash
keytool -genkey -v -keystore $env:USERPROFILE\my-release-key.jks -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias
```

### 🍎 On **macOS / Linux**
Open **Terminal** and run:

```bash
keytool -genkey -v -keystore ~/my-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias
```

This command stores the upload-keystore.jks file in your home directory. If you want to store it elsewhere, change the argument you pass to the -keystore parameter. However, keep the keystore file private; don't check it into public source control!

> Replace `$env:USERPROFILE\my-release-key.jks` and `my-key-alias` with your own values.

You’ll be asked for passwords and organization info.  
This creates your `my-release-key.jks` file.

---

## 📁 2. Place the Keystore File

Move the generated file to your Flutter project:

```
<your_project>/android/app/my-release-key.jks
```

> 💡 Optional but safer: store it outside the repo (e.g. in your home folder) and just reference its path in `key.properties`.

---

## ⚙️ 3. Create `key.properties`

Create a new file in your project:

```
android/key.properties
```

Then add:

```properties
storePassword=your-store-password
keyPassword=your-key-password
keyAlias=my-key-alias
storeFile=../app/my-release-key.jks
```

> ⚠️ **DO NOT commit this file or your keystore.**  
> Add these lines to `/android/.gitignore`:
> ```
> /android/key.properties
> **/*.keystore
> **/*.jks
> ```

---

## 🧱 4. Configure Gradle Signing

Open `android/app/build.gradle.kts`, and check that you have this near the top:

```gradle
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}
```

Then inside `android { ... }`, make sure this exists:

```gradle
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
        signingConfig = signingConfigs.getByName("release")
    }
}
```

---

## ☁️ 5. Upload to Google Play

Upload `app-release.aab` (App Bundle) to **Google Play Console**  
→ Production / Internal testing → Create Release → Upload.

---

## 🧠 Tips

- 💾 **Backup** your keystore safely! You cannot update your app on Play Store without it.
- 🧟‍♂️ Each app should have its own keystore.
- 🔒 Never commit `.jks` or passwords to source control.


