// lib/data/repositories/isar_todo_repository.dart

import 'package:fpdart/fpdart.dart';
import 'package:isar/isar.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../models/todo_model.dart';

/// Implémentation concrète du contrat TodoRepository avec la base de données Isar.
class IsarTodoRepository implements TodoRepository {
  final Isar _isar;

  // L'instance Isar est injectée ici pour respecter les standards de testabilité
  IsarTodoRepository(this._isar);

  @override
  Future<Either<Failure, List<Todo>>> getTodos() async {
    try {
      // 1. Récupération de tous les modèles stockés dans Isar
      final models = await _isar.todoModels.where().findAll();

      // 2. Conversion des modèles Isar en Entités du Domaine grâce au Mapper
      final todos = models.map((model) => model.toDomain()).toList();

      return Right(todos);
    } catch (e) {
      return Left(Failure('Impossible de charger les tâches : $e'));
    }
  }

  @override
  Future<Either<Failure, void>> addTodo(Todo todo) async {
    try {
      // Les écritures dans Isar doivent obligatoirement se faire dans une transaction (Txn)
      await _isar.writeTxn(() async {
        await _isar.todoModels.put(todo.toModel());
      });
      return const Right(null);
    } catch (e) {
      return Left(Failure('Échec de l\'ajout de la tâche : $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updateTodo(Todo todo) async {
    try {
      await _isar.writeTxn(() async {
        // Isar utilise la méthode 'put' aussi bien pour l'ajout que pour la mise à jour.
        // Grâce à notre Index unique sur 'domainId', Isar sait s'il doit écraser l'ancien.
        await _isar.todoModels.put(todo.toModel());
      });
      return const Right(null);
    } catch (e) {
      return Left(Failure('Échec de la mise à jour de la tâche : $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTodo(String id) async {
    try {
      await _isar.writeTxn(() async {
        // On cherche d'abord le modèle qui possède notre identifiant du domaine
        final model = await _isar.todoModels
            .filter()
            .domainIdEqualTo(id)
            .findFirst();
        if (model != null) {
          // Si on le trouve, on le supprime via son identifiant numérique Isar
          await _isar.todoModels.delete(model.id);
        }
      });
      return const Right(null);
    } catch (e) {
      return Left(Failure('Échec de la suppression de la tâche : $e'));
    }
  }
}
