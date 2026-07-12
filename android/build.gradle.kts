allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

// isar_flutter_libs 3.1.0+1 predates AGP's mandatory `namespace` requirement
// (introduced in AGP 8), so it fails to configure under the AGP version this
// Flutter SDK ships with. Backfill it from the plugin's own AndroidManifest
// package attribute rather than pinning an older AGP for the whole project.
//
// NOTE: this module also hardcodes `compileSdkVersion 30`, which is too old
// to resolve `android:attr/lStar` (added in API 31) pulled in transitively by
// newer androidx/material versions — this still breaks `assembleRelease`.
// AGP reads/locks compileSdk synchronously at the end of the module's own
// `android {}` block, before any subprojects-level afterEvaluate hook can
// run, so it cannot be overridden the same way namespace is below. See the
// final report for options (Isar major-version upgrade vs. pinning an older
// AGP project-wide).
subprojects {
    if (project.name == "isar_flutter_libs") {
        plugins.withId("com.android.library") {
            extensions.configure<com.android.build.gradle.LibraryExtension> {
                namespace = "dev.isar.isar_flutter_libs"
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
