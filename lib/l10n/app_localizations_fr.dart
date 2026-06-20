// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Mes Tâches Pro';

  @override
  String get noTasksMessage => 'Aucune tâche pour le moment. Détends-toi !';

  @override
  String get anErrorOccurred => 'Une erreur est survenue :';
}
