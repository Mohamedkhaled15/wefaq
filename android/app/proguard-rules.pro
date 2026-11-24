# ---------------------------------------------------------------------------
# R8 / ProGuard rules for the release build.
#
# `isMinifyEnabled = true` in android/app/build.gradle.kts enables R8 for the
# release variant. The Flutter Gradle plugin does not ship keep rules for the
# app module, so every class that the engine, the plugins or the Firebase SDKs
# reach by name (reflection/JNI/manifest metadata) has to be kept here.
# ---------------------------------------------------------------------------

# --------------------------------- Flutter ---------------------------------
# The embedding is driven from native code and looks several classes up by
# name, so neither the class names nor their members may be removed.
-keep class io.flutter.app.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.FlutterInjector { *; }
-keep class io.flutter.Log { *; }
-keep class io.flutter.Build { *; }

# Loaded reflectively by the engine to register the plugins of this app.
-keep class io.flutter.plugins.GeneratedPluginRegistrant { *; }

# Native method names are resolved through JNI and must stay intact.
-keepclasseswithmembernames,includedescriptorclasses class * {
    native <methods>;
}

-dontwarn io.flutter.**

# ------------------------------ AndroidX @Keep -----------------------------
# android.support.annotation.Keep is handled by the default AGP file, but the
# AndroidX variant is not, and several plugins rely on it.
-keep @androidx.annotation.Keep class * { *; }
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <methods>;
}
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <fields>;
}
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <init>(...);
}

# -------------------------------- Firebase ---------------------------------
# Components are discovered from manifest metadata and instantiated by name.
-keep class * implements com.google.firebase.components.ComponentRegistrar { *; }
-keep class com.google.firebase.components.** { *; }

# Firebase Auth / Cloud Messaging rely on reflection for provider handling and
# for serializing the payloads they hand to Dart.
-keep class com.google.firebase.auth.** { *; }
-keep class com.google.firebase.messaging.** { *; }

# Google Sign-In (play-services-auth).
-keep class com.google.android.gms.auth.** { *; }
-keep class com.google.android.gms.common.api.** { *; }

-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**
-dontwarn com.google.android.play.core.**

# ----------------------- flutter_local_notifications -----------------------
# Scheduled notifications are persisted as Gson JSON. The model classes are
# annotated with @Keep, and the generic type tokens need their signature
# attribute, which is why both are kept explicitly as well.
-keep class com.dexterous.flutterlocalnotifications.** { *; }
-keep class com.google.gson.** { *; }
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken

-keepattributes Signature
-keepattributes *Annotation*

# --------------------------------- WebView ---------------------------------
-keep class io.flutter.plugins.webviewflutter.** { *; }

# ----------------------------------- JNI -----------------------------------
# `package:jni` loads these classes from native code.
-keep class com.github.dart_lang.jni.** { *; }

# ------------------- Optional annotation dependencies ----------------------
# Guava / Firebase reference these at compile time only; R8 can safely ignore
# them when running in full mode.
-dontwarn javax.annotation.**
-dontwarn org.checkerframework.**
-dontwarn com.google.errorprone.annotations.**
-dontwarn com.google.j2objc.annotations.**
-dontwarn org.codehaus.mojo.**
