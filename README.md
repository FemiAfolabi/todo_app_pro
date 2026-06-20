# Todo App Pro 

Une application de gestion de tâches robuste, conçue avec les standards de l'industrie pour démontrer l'utilisation d'une architecture moderne sur Flutter.

## Stack Technique
* **Gestion d'état :** Riverpod (`flutter_riverpod`, `riverpod_annotation`)
* **Base de données locale :** Isar (NoSQL ultra-rapide)
* **Navigation :** GoRouter (Routage déclaratif et Deep Linking)
* **Modélisation :** Freezed (Classes immuables et Pattern Matching)
* **Internationalisation :** `intl` & `flutter_localizations` (Support FR/EN)

## Architecture (Clean Architecture)
Le projet est strictement divisé en couches indépendantes pour garantir la maintenabilité :
1. **Domain :** Le cœur du métier (`entities`, `repositories` abstraits). Ne dépend d'aucun outil externe (ni Flutter, ni Isar).
2. **Data :** L'infrastructure. Gère la communication avec la base de données Isar et implémente les contrats définis par le Domain.
3. **Presentation :** L'interface utilisateur. Contient les écrans (UI), le routeur et les Notifiers (Riverpod) qui font le pont entre les données et l'affichage.

## Commandes Utiles

**Générer les fichiers vitaux (Riverpod, Freezed, Isar) :**
\`\`\`bash
dart run build_runner build -d
\`\`\`

**Générer les dictionnaires de traduction (i18n) :**
\`\`\`bash
flutter gen-l10n
\`\`\`