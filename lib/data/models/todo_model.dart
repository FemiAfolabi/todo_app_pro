// lib/data/models/todo_model.dart

import 'package:isar/isar.dart';
import '../../domain/entities/todo.dart';

// Le lien vers le futur fichier généré par Isar
part 'todo_model.g.dart';

@collection
class TodoModel {
  // L'identifiant interne exigé par Isar (un chiffre auto-incrémenté)
  Id id = Isar.autoIncrement;

  // L'identifiant de notre couche domaine.
  // L'index permet des recherches instantanées et évite les doublons.
  @Index(unique: true, replace: true)
  late String domainId;

  late String title;
  late String description;
  late bool isCompleted;
}

/// MAPPER 1 : Du modèle Isar vers l'Entité pure (Base de données -> UI)
extension TodoModelMapper on TodoModel {
  Todo toDomain() {
    return Todo(
      id: domainId, // On redonne à l'UI son identifiant texte
      title: title,
      description: description,
      isCompleted: isCompleted,
    );
  }
}

/// MAPPER 2 : De l'Entité pure vers le modèle Isar (UI -> Base de données)
extension TodoMapper on Todo {
  TodoModel toModel() {
    return TodoModel()
      // L'opérateur ".." (cascade) permet de modifier les propriétés
      // juste après la création de l'objet, de manière concise.
      ..domainId = id
      ..title = title
      ..description = description
      ..isCompleted = isCompleted;
  }
}
