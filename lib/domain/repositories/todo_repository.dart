// lib/domain/repositories/todo_repository.dart

import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../entities/todo.dart';

/// Contrat définissant les actions possibles sur les Todo.
/// La couche Domain se moque de savoir si on utilise Isar, Hive ou une API.
abstract class TodoRepository {
  // READ : Récupérer toutes les tâches
  Future<Either<Failure, List<Todo>>> getTodos();

  // CREATE : Ajouter une nouvelle tâche
  Future<Either<Failure, void>> addTodo(Todo todo);

  // UPDATE : Mettre à jour une tâche existante (ex: la cocher)
  Future<Either<Failure, void>> updateTodo(Todo todo);

  // DELETE : Supprimer une tâche via son identifiant unique
  Future<Either<Failure, void>> deleteTodo(String id);
}
