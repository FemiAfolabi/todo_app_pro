# Architecture du projet Todo App Pro

Ce projet utilise la Clean Architecture pour séparer les responsabilités, faciliter les tests et rendre le code indépendant des interfaces utilisateur et des bases de données.

## Structure des dossiers (lib/)

- **domain/** : Contient la logique métier pure (Entités, Use Cases, contrats des Repositories). Indépendant de tout framework.
- **data/** : Gère l'accès aux données (Isar, API). Implémente les contrats du domain.
- **presentation/** : Interface utilisateur (UI Flutter) et gestion d'état (Riverpod).