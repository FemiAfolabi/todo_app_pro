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

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
subprojects {
    pluginManager.withPlugin("com.android.library") {
        try {
            val androidExt = extensions.getByName("android")
            val currentNamespace = androidExt.javaClass.getMethod("getNamespace").invoke(androidExt)
            if (currentNamespace == null) {
                // Si la bibliothèque n'a pas de nom de domaine (group), on crée un nom par défaut sécurisé
                val safeNamespace = if (group.toString().isNotEmpty()) group.toString() else "com.plugin.${name}"
                androidExt.javaClass.getMethod("setNamespace", String::class.java).invoke(androidExt, safeNamespace)
            }
        } catch (e: Exception) {
            // Si une bibliothèque ne supporte pas cette action, on l'ignore silencieusement
        }
    }
}
