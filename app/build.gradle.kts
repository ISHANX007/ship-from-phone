plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

// Values come from GitHub Actions. Local builds fall back to 1 / "0.0.1".
val ciVersionCode = System.getenv("VERSION_CODE")?.toIntOrNull() ?: 1
val ciVersionName = (System.getenv("VERSION_NAME") ?: "0.0.1").removePrefix("v")
val signingFile = System.getenv("SIGNING_STORE_FILE")

android {
    namespace = "dev.ishanx.shipfromphone"
    compileSdk = 35

    defaultConfig {
        applicationId = "dev.ishanx.shipfromphone"
        minSdk = 24
        targetSdk = 35
        versionCode = ciVersionCode
        versionName = ciVersionName
    }

    signingConfigs {
        if (signingFile != null) {
            create("release") {
                storeFile = file(signingFile)
                storePassword = System.getenv("SIGNING_STORE_PASSWORD")
                keyAlias = System.getenv("SIGNING_KEY_ALIAS")
                keyPassword = System.getenv("SIGNING_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            if (signingFile != null) signingConfig = signingConfigs.getByName("release")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
}
