allprojects {
    repositories {
        google()
        mavenCentral()
    }

    // maplibre_android 0.3.6 requests 13.5.+. Pin both its own compile
    // classpath and the app runtime classpath without modifying the pub cache.
    configurations.configureEach {
        resolutionStrategy.force("org.maplibre.gl:android-sdk-opengl:13.5.3")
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

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
