import 'package:freezed_annotation/freezed_annotation.dart';

// 1. Le lien vers le futur fichier généré
part 'todo.freezed.dart';

// 2. L'annotation pour déclencher la génération
@freezed
abstract class Todo with _$Todo {
  // 3. Le constructeur factory contenant nos propriétés
  const factory Todo({
    required String id,
    required String title,
    required String description,
    @Default(false) bool isCompleted,
  }) = _Todo;
}
