allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

allprojects {
    repositories {
        google()
        maven {
            url = uri("https://phonepe.mycloudrepo.io/public/repositories/phonepe-intentsdk-android")
        }
    }
}
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

// Some Flutter plugins in the pub cache still pin an old compileSdk while their
// own AAR dependencies require a newer one. Two known offenders:
//  * keyboard_height_plugin 0.1.5 -> compileSdk 31 (androidx needs 34+)
//  * super_keyboard 0.4.0 -> compileSdk 34, but it depends on
//    flutter_plugin_android_lifecycle 2.0.35 which requires consumers to compile
//    against 36+. That fails `:super_keyboard:checkDebugAarMetadata`.
// Rather than editing the pub cache, align every Android module with the app's
// compileSdk (36). compileSdk only exposes newer APIs at compile time, so this
// is safe for the app and all plugins.
subprojects {
    val raiseCompileSdk: () -> Unit = {
        extensions.findByName("android")?.withGroovyBuilder {
            setProperty("compileSdk", 36)
        }
    }
    // :app is already evaluated by the evaluationDependsOn block above, so
    // afterEvaluate must only be registered for projects still in configuration.
    if (state.executed) raiseCompileSdk() else afterEvaluate { raiseCompileSdk() }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
