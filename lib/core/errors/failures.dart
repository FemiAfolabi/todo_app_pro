// lib/core/errors/failures.dart

/// Classe de base pour gérer les erreurs proprement sans faire crasher l'application.
class Failure {
  final String message;

  Failure([this.message = 'Une erreur inattendue est survenue']);
}
