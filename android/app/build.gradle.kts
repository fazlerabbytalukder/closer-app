import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}

android {
    namespace = "com.duosy.app"
    // flutter_local_notifications 23 / androidx.core 1.19 require compiling against API 37.
    compileSdk = maxOf(flutter.compileSdkVersion, 37)
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.duosy.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // Release builds are for phones only: x86_64 is for Intel emulators
        // and Chromebooks and would add ~60 MB of native code (Agora) to
        // every APK. Debug builds keep it, so x86_64 emulators still work.
        // (Set here: Flutter sets this list too, and one on the build type
        // would only add to it.)
        // (--split-per-abi builds one APK per CPU type already and refuses
        // this list.)
        val releaseBuild = gradle.startParameter.taskNames.any { it.contains("Release", ignoreCase = true) }
        if (releaseBuild && !project.hasProperty("split-per-abi")) {
            ndk {
                abiFilters.clear()
                abiFilters += listOf("arm64-v8a", "armeabi-v7a")
            }
        }
    }

    // Debug and release are both signed with the shared team keystore from
    // android/key.properties, so every build has the SHA-1 registered in
    // Firebase and Google sign-in works on any machine and device.
    // The keystore file itself is never committed (CI has none): without it
    // the build falls back to the local debug key instead of failing.
    val teamStore = keystoreProperties.getProperty("storeFile")?.let { file(it) }
    val teamSigning = if (teamStore == null || !teamStore.exists()) null else signingConfigs.create("team") {
        keyAlias = keystoreProperties.getProperty("keyAlias")
        keyPassword = keystoreProperties.getProperty("keyPassword")
        storeFile = teamStore
        storePassword = keystoreProperties.getProperty("storePassword")
    }
    if (teamSigning == null) {
        logger.warn("Team keystore not found (android/key.properties or its .jks): signing with the local debug key, Google sign-in may fail.")
    }

    buildTypes {
        debug {
            signingConfig = teamSigning ?: signingConfigs.getByName("debug")
        }
        release {
            signingConfig = teamSigning ?: signingConfigs.getByName("debug")
        }
    }

    // Lint's release check crashes while analysing the firebase_core plugin
    // (a bug in lint itself), which fails `flutter build apk --release`.
    lint {
        checkReleaseBuilds = false
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

// Audio calls use Agora's core and its noise / echo suppression only. The
// plugin pulls in Agora's "full-sdk", which also brings video, face,
// lip-sync, screen-sharing and effect modules: ~30 MB per CPU type that
// Duosy never loads. If a new call feature needs one, remove it from here.
configurations.all {
    listOf(
        "audio-beauty",
        "clear-vision",
        "full-content-inspect",
        "full-face-capture",
        "full-face-detect",
        "full-screen-sharing",
        "full-video-av1-codec-enc",
        "full-video-codec-enc",
        "full-virtual-background",
        "full-voice-drive",
        "full-vqa",
        "screen-capture",
        "spatial-audio",
    ).forEach { exclude(group = "io.agora.rtc", module = it) }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    implementation("androidx.work:work-runtime-ktx:2.11.2")
    implementation("androidx.glance:glance-appwidget:1.2.0")
}
