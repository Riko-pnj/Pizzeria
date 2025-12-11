plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Importation explicite de JavaVersion pour éviter l'erreur "Unresolved reference"
import org.gradle.api.JavaVersion

        android {
            namespace = "com.example.pizzeria"
            compileSdk = flutter.compileSdkVersion
            ndkVersion = flutter.ndkVersion

            // --- SECTION CORRIGÉE : Utilisation de la syntaxe Kotlin (affectation avec =) ---
            compileOptions {
                // C'est ici que nous définissons la compatibilité Java 8
                sourceCompatibility = JavaVersion.VERSION_1_8
                targetCompatibility = JavaVersion.VERSION_1_8
            }

            // Le bloc kotlinOptions est laissé ici, la ligne jvmTarget = "1.8" est la solution la plus courante
            // pour corriger l'erreur même si elle génère un avertissement de dépréciation.
            kotlinOptions {
                // Corrige l'erreur Gradle en s'assurant que le jvmTarget est à 1.8
                jvmTarget = "1.8"
            }

            defaultConfig {
                // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
                applicationId = "com.example.pizzeria"
                // You can update the following values to match your application needs.
                // For more information, see: https://flutter.dev/to/review-gradle-config.
                minSdk = flutter.minSdkVersion
                targetSdk = 34
                versionCode = flutter.versionCode
                versionName = flutter.versionName
            }

            buildTypes {
                release {
                    // TODO: Add your own signing config for the release build.
                    // Signing with the debug keys for now, so `flutter run --release` works.
                    signingConfig = signingConfigs.getByName("debug")
                }
            }

            // NOTE IMPORTANTE : L'ancienne section "compileOptions" mal formée qui était à la fin
            // a été supprimée pour éviter la duplication et les erreurs de syntaxe.
        }

flutter {
    source = "../.."
}