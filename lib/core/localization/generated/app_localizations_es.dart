// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'App del Clima';

  @override
  String get searchCity => 'Buscar ciudad...';

  @override
  String get currentLocation => 'Ubicación Actual';

  @override
  String get temperature => 'Temperatura';

  @override
  String get feelsLike => 'Sensación térmica';

  @override
  String get humidity => 'Humedad';

  @override
  String get wind => 'Viento';

  @override
  String get pressure => 'Presión';

  @override
  String get visibility => 'Visibilidad';

  @override
  String get uvIndex => 'Índice UV';

  @override
  String get forecast => 'Pronóstico 5 Días';

  @override
  String get today => 'Hoy';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get retry => 'Reintentar';

  @override
  String get refresh => 'Actualizar';

  @override
  String get settings => 'Configuración';

  @override
  String get theme => 'Tema';

  @override
  String get language => 'Idioma';

  @override
  String get lightTheme => 'Claro';

  @override
  String get darkTheme => 'Oscuro';

  @override
  String get systemTheme => 'Sistema';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Español';

  @override
  String get noInternetConnection => 'Sin conexión a internet';

  @override
  String get noInternetConnectionDescription =>
      'Por favor verifica tu conexión a internet e inténtalo de nuevo.';

  @override
  String get cityNotFound => 'Ciudad no encontrada';

  @override
  String get cityNotFoundDescription =>
      'Por favor verifica el nombre de la ciudad e inténtalo de nuevo.';

  @override
  String get locationPermissionDenied => 'Permiso de ubicación denegado';

  @override
  String get locationPermissionDeniedDescription =>
      'Por favor habilita el permiso de ubicación en configuración para usar esta función.';

  @override
  String get genericError => 'Algo salió mal';

  @override
  String get genericErrorDescription =>
      'Ocurrió un error inesperado. Por favor inténtalo de nuevo.';

  @override
  String lastUpdated(String time) {
    return 'Última actualización: $time';
  }

  @override
  String get pullToRefresh => 'Desliza para actualizar';
}
