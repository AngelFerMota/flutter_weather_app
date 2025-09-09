# Weather App - Flutter

Una aplicación meteorológica profesional desarrollada con Flutter y arquitectura limpia.

## Características

- **Geolocalización** - Detecta tu ubicación automáticamente
- **Multi-idioma** - Español e Inglés con cambio dinámico
- **Temas** - Claro, oscuro y automático según sistema
- **Auto-actualización** - Datos actualizados cada 10 minutos
- **Responsive** - Se adapta a cualquier dispositivo
- **Accesible** - Diseño inclusivo para todos

## Instalación

1. **Clona el repositorio:**

   ```bash
   git clone https://github.com/tu-usuario/flutter_weather_app.git
   cd flutter_weather_app
   ```

2. **Instala dependencias:**

   ```bash
   flutter pub get
   ```

3. **Configura tu API Key:**

   ```bash
   copy .env.example .env
   ```

   Edita `.env` y agrega tu clave de OpenWeatherMap:

   ```
   OPENWEATHER_API_KEY=tu_api_key_aqui
   ```

4. **Genera el código:**

   ```bash
   flutter packages pub run build_runner build
   ```

5. **Ejecuta la app:**

   ```bash
   flutter run -d chrome
   ```

## API Key Gratuita

1. Regístrate en [OpenWeatherMap](https://openweathermap.org/api)
2. Ve a "API Keys" en tu cuenta
3. Copia tu clave y pégala en el archivo `.env`

El plan gratuito incluye 1,000 llamadas por día.

## Arquitectura

```
lib/
├── core/               # Utilidades compartidas
├── features/           # Módulos por característica
│   └── weather/        # Módulo meteorológico
│       ├── data/       # APIs y modelos
│       ├── domain/     # Lógica de negocio
│       ├── application/# Estado y providers
│       └── presentation/# UI y widgets
```

## Tecnologías

- **Flutter 3.35+** - Framework UI multiplataforma
- **Riverpod** - Gestión de estado reactiva
- **Dio** - Cliente HTTP con interceptors
- **Freezed** - Modelos inmutables y serialización
- **Geolocator** - Servicios de ubicación
- **Material Design 3** - Sistema de diseño moderno

## Plataformas Soportadas

- Web (Chrome, Edge, Firefox)
- Windows (Aplicación nativa)
- Android (con Android Studio)
- iOS (con Xcode en macOS)

## Comandos Útiles

```bash
# Ver dispositivos disponibles
flutter devices

# Ejecutar en Chrome
flutter run -d chrome

# Ejecutar en Edge
flutter run -d edge

# Construcción para producción
flutter build web

# Generar código automático
flutter packages pub run build_runner build
```

## Funcionalidades

La aplicación incluye:

- Panel principal con clima actual
- Pronóstico extendido de 5 días
- Búsqueda de ciudades con autocompletado
- Panel de configuración con ajustes
- Indicadores de carga y manejo de errores
