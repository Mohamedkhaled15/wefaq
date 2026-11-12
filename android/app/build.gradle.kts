import java.util.Properties
plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")

}

android {
    namespace = "com.elfnon.wesallApp"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.elfnon.wesallApp"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
    }

    // Load keystore properties
    val keystoreProperties = Properties().apply {
        val keyFile = File(rootDir, "key.properties")
        if (keyFile.exists()) {
            load(keyFile.inputStream())
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = (keystoreProperties["keyAlias"] as? String) ?: ""
            keyPassword = (keystoreProperties["keyPassword"] as? String) ?: ""
            val storeFilePath = (keystoreProperties["storeFile"] as? String)
            storeFile = if (storeFilePath != null) file(storeFilePath) else null
            storePassword = (keystoreProperties["storePassword"] as? String) ?: ""
        }
    }

    buildTypes {
        release {
            val releaseSigningConfig = signingConfigs.getByName("release")
            if (releaseSigningConfig.storeFile?.exists() == true) {
                signingConfig = releaseSigningConfig
            } else {
                // Only surface this when a release build is actually requested.
                if (gradle.startParameter.taskNames.any { it.contains("release", ignoreCase = true) }) {
                    logger.warn("Release signing configuration or keystore file not found. Falling back to debug signing configuration.")
                }
                signingConfig = signingConfigs.getByName("debug")
            }
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

flutter {
    source = "../.."
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {


    // Updated Firebase dependencies
    implementation(platform("com.google.firebase:firebase-bom:33.5.1"))
    implementation("androidx.multidex:multidex:2.0.1")
    
    // Updated Google Play services auth
    implementation("com.google.android.gms:play-services-auth:20.7.0")
    
    // Enable core library desugaring
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    // AndroidX Core
    implementation("androidx.core:core-ktx:1.12.0")
}
