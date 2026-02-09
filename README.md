📋 Instrucciones para crear el archivo:
Ve a la carpeta de tu proyecto.

Crea un archivo nuevo y llámalo README.md.

Copia todo el código de abajo y pégalo ahí.

Guarda los cambios.

¡Y listo! Ya tendrás tu documentación profesional para Git.

Markdown

# 🛡️ Sistema GPS Guardias (App Móvil)

Aplicación móvil desarrollada en **Flutter** para el control y seguimiento de guardias de seguridad. Permite el inicio de sesión seguro, registro de inicio de jornada con geolocalización en tiempo real y visualización de rutas mediante integración con Google Maps.

> **Estado del Proyecto:** 🚧 En Desarrollo (Fase 1 Completada: Login + Inicio de Turno + GPS)

---

## 🚀 Características Implementadas

### 1. Autenticación y Seguridad

- **Login Seguro:** Conexión vía API REST (`/auth/login`) con manejo de errores (Credenciales inválidas, Sin conexión).
- **Token JWT:** Recepción y manejo de sesión (en memoria durante la ejecución).
- **Diseño Moderno:** Interfaz minimalista con animaciones de entrada (`animate_do`) y validaciones de formulario.

### 2. Panel de Control (Dashboard)

- **Perfil de Usuario:** Visualización dinámica del Nombre, Email y Rol del guardia.
- **Feedback Visual:** Indicadores de carga (`CircularProgressIndicator`) para mejorar la experiencia de usuario.

### 3. Geolocalización y Operaciones

- **Iniciar Turno:**
  - Captura de coordenadas GPS de alta precisión usando el hardware del dispositivo.
  - Validación de permisos de ubicación en Android (Fine & Coarse).
  - Envío de datos al servidor (`/jornadas/iniciar`).
- **Integración con Mapas:**
  - Apertura automática de **Google Maps** (`url_launcher`) con la ubicación exacta al confirmar el inicio de turno.

---

## 🛠️ Requisitos Previos

Para ejecutar este proyecto necesitas:

- **Flutter SDK:** Versión 3.x o superior.
- **Dart SDK:** Incluido en Flutter.
- **Android Studio:** Para compilación y gestión de emuladores.
- **Dispositivo Físico (Recomendado):** Para probar el GPS y la apertura de Mapas real.

---

## ⚙️ Instalación y Configuración

### 1. Clonar el Repositorio

```bash
git clone <url-de-tu-repositorio>
cd app_gps_guardias
2. Instalar Dependencias
Descarga las librerías necesarias (dio, geolocator, url_launcher, flutter_dotenv, etc.):

Bash
flutter pub get
3. Configurar Variables de Entorno
El proyecto utiliza flutter_dotenv para seguridad. Crea una carpeta llamada assets en la raíz y dentro un archivo .env:

Archivo: assets/.env

Ini, TOML
# URL de la API (Backend NestJS)
API_BASE_URL=[http://xxxxxx/api/v1/gps](http://xxxxx/api/v1/gps)

# Key de Seguridad para comunicación App-Server
API_KEY=K0rd35D13L4r4v31P455w0rdd3L4AplAqulv4E57035eGuR0
📱 Configuración Crítica de Android
Este proyecto requiere permisos específicos configurados en android/app/src/main/AndroidManifest.xml para funcionar en Android 11+.

Permisos Requeridos
XML
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
Configuraciones Especiales
Tráfico HTTP (Cleartext): Habilitado para conectar a la API sin SSL (IP directa). android:usesCleartextTraffic="true"

Queries (Visibilidad de Apps): Necesario para abrir Google Maps desde la app.

XML
<queries>
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="geo" />
    </intent>
    </queries>
▶️ Ejecución y Despliegue
Modo Desarrollo (Debug)
Para ver logs y errores en consola:

Bash
flutter run
Generar APK (Producción)
Para generar el archivo instalable (.apk) optimizado para Android (ARM/x64):

Bash
flutter build apk --release
📍 El archivo se generará en: build/app/outputs/flutter-apk/app-release.apk

📂 Estructura del Proyecto
La arquitectura sigue el patrón de separación de responsabilidades (Clean Architecture simplificada):

lib/
├── main.dart                 # Punto de entrada, Configuración y Tema Global
├── services/                 # Capa de Datos (Conexión con API)
│   ├── auth_service.dart     # Login y manejo de Tokens
│   └── jornadas_service.dart # Operaciones de turno (GPS)
├── screens/                  # Capa de Presentación (Pantallas)
│   ├── login_screen.dart     # Contenedor principal del Login
│   └── dashboard_screen.dart # Panel principal (Bienvenida y Acciones)
└── widgets/                  # Componentes Reutilizables
    ├── login_header.dart     # UI del Logo y Títulos
    └── login_form.dart       # Inputs y Lógica de validación
📅 Próximos Pasos (Roadmap)
[ ] Persistencia de Sesión: Implementar SharedPreferences o FlutterSecureStorage para mantener la sesión activa al cerrar la app.

[ ] Módulo de Rondas: Crear pantalla con mapa integrado (Google Maps SDK) para ver puntos de control.

[ ] Historial: Visualización de jornadas pasadas.

[ ] Notificaciones: Alertas Push para recordatorios de turno.

Desarrollado por: Antonio Cesar Barrios (ACBL Developer)
```
