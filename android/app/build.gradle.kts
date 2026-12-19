// The production key reaches the build through the environment, set only by
// the release workflow (ADR-028). Without it the build is a development build:
// debug key, another application id, so it installs next to the published app.
val releaseKeystore: String? = System.getenv("TUNESHELL_KEYSTORE_FILE")?.takeIf { it.isNotBlank() }

fun requiredEnv(name: String): String =
    System.getenv(name)?.takeIf { it.isNotEmpty() }
        ?: throw GradleException("$name is required when TUNESHELL_KEYSTORE_FILE is set")

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "net.trtl3.tuneshell"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Same id as publishedPackageName in lib/domain/settings/app_info.dart.
        applicationId = "net.trtl3.tuneshell"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // ADR-005: MediaStore RELATIVE_PATH (API 29) and StorageVolumeCallback
        // (API 30, MPL-035).
        minSdk = 30
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["appLabel"] = if (releaseKeystore != null) "TuneShell" else "TuneShell dev"
        if (releaseKeystore == null) {
            // Same suffix as developmentPackageName in app_info.dart.
            applicationIdSuffix = ".dev"
        }
    }

    signingConfigs {
        if (releaseKeystore != null) {
            create("production") {
                storeFile = file(releaseKeystore)
                storePassword = requiredEnv("TUNESHELL_KEYSTORE_PASSWORD")
                keyAlias = requiredEnv("TUNESHELL_KEY_ALIAS")
                keyPassword = requiredEnv("TUNESHELL_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(if (releaseKeystore != null) "production" else "debug")
        }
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
