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
    
    // Force all plugins (like razorpay_flutter) to use modern Build Tools
    if (project.state.executed) {
        val androidExtension = extensions.findByName("android") as? com.android.build.gradle.BaseExtension
        if (androidExtension != null) {
            androidExtension.buildToolsVersion("34.0.0")
            androidExtension.ndkVersion = "27.0.12077973"
        }
    } else {
        afterEvaluate {
            val androidExtension = extensions.findByName("android") as? com.android.build.gradle.BaseExtension
            if (androidExtension != null) {
                androidExtension.buildToolsVersion("34.0.0")
                androidExtension.ndkVersion = "27.0.12077973"
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
