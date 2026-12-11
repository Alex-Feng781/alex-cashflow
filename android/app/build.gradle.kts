import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// 发布签名。key.properties 与 .jks 都在 .gitignore 里，不进版本库。
// 文件不存在时（别人 clone 下来首次构建）自动回落到 debug 签名，保证还能跑。
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
}

android {
    namespace = "cn.alex.cashflow.alex_cashflow"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "cn.alex.cashflow.alex_cashflow"
        // 2026-11-09 真机实测（HUAWEI Pura 70 Ultra / HarmonyOS 4.2.0 / AOSP 兼容层）：
        //   ro.build.version.sdk = 31 (Android 12)，ro.product.cpu.abi = arm64-v8a。
        // 因此维持 Flutter 官方默认值，不做改动：
        //   minSdk     = 24 -> 24 <= 31，可安装；不要抬到 31（无收益，只会缩小适用范围）。
        //   targetSdk  = 36 -> 表示按最新稳定 API 设计，系统会在 API 31 设备上自动兼容；
        //                     不要降到 31（会启用旧行为，且升级时还得改回来）。
        //   compileSdk = 36 -> 本机已装 platforms;android-36，构建已验证通过。
        // 若将来有插件要求更高的 minSdk，再按插件要求上调即可。
        // 复验命令：powershell -ExecutionPolicy Bypass -File tool/check_device.ps1
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            // 有 key.properties 就用自建 release 密钥（对外分发包），否则退回 debug。
            // debug 签名每台机器各不相同：换成另一台机器构建后，老用户无法覆盖升级，
            // 只能卸载重装 —— 那会把本地账本一起丢掉。所以对外的包必须用固定密钥。
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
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
