plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.medtracker.medication_tracker"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.medtracker.medication_tracker"
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        multiDexEnabled = true
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // The open-source project ships with a debug-signed release build.
            // Replace this with your own keystore before publishing.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}

// Flutter 3.50 includes dev-only plugins in the shared Android registrant.
// The release APK must keep every production plugin while dropping the
// integration_test plugin, which is not available on the release classpath.
// Filtering only that one entry prevents a splash-only startup caused by a
// missing GeneratedPluginRegistrant.
tasks.matching { it.name == "compileReleaseJavaWithJavac" }.configureEach {
    doFirst {
        val registrant = file(
            "src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java",
        )
        check(registrant.isFile) {
            "GeneratedPluginRegistrant.java is missing; run flutter pub get before building release."
        }
        val original = registrant.readText()
        val filtered = original.replace(
            Regex(
                """\s*try \{\s*flutterEngine\.getPlugins\(\)\.add\(new dev\.flutter\.plugins\.integration_test\.IntegrationTestPlugin\(\)\);\s*\} catch \(Exception e\) \{\s*Log\.e\(TAG, "Error registering plugin integration_test, dev\.flutter\.plugins\.integration_test\.IntegrationTestPlugin", e\);\s*\}""",
                RegexOption.DOT_MATCHES_ALL,
            ),
            "",
        )
        check(filtered.contains("SharedPreferencesPlugin")) {
            "Release plugin registrant is incomplete; refusing to build a broken APK."
        }
        check(!filtered.contains("IntegrationTestPlugin")) {
            "integration_test must not be registered in a release build."
        }
        registrant.writeText(filtered)
    }
}
