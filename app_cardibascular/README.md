# app_cardibascular

# 🫀 Sistema de Gestión Cardiovascular (CardioPulse)

Aplicación móvil desarrollada con Flutter y Dart, utilizando GetX para la gestión del estado y la organización de la lógica de la aplicación. Se conecta a la API de CardioPulse (FastAPI), que calcula el riesgo con un modelo de Machine Learning.

> **Aviso:** es una herramienta educativa y preventiva. No sustituye el diagnóstico de un cardiólogo.

## 📌 Descripción del proyecto

El fin de la aplicación es poder predecir y alertar al usuario si podrá desarrollar alguna enfermedad cardiovascular o si está entrando en un cuadro.

Qué hace la app:

- Inicio de sesión con **Google** (no hay contraseñas propias).
- Creación de un **perfil** (alias, fecha de nacimiento y sexo).
- **Chequeo** con 8 variables: edad, sexo, tipo de dolor torácico, presión en reposo, colesterol, glucosa en ayunas, frecuencia cardíaca máxima y angina por ejercicio.
- **Resultado** con la probabilidad, la categoría de riesgo (bajo, moderado o elevado), los factores que más influyeron y consejos.
- **Historial** de chequeos y **gráficas** (último riesgo, evolución y distribución por categoría).
- Los datos de salud **no se guardan en el teléfono**: viven en el servidor y la app los pide a la API.

## 🚀 Tecnologías utilizadas

- **Flutter:** Framework para el desarrollo multiplataforma.
- **Dart:** Lenguaje de programación.
- **GetX:** Gestión de estado, dependencias y navegación.
- **Dio:** Cliente HTTP para hablar con la API.
- **Google Sign-In (v6):** Autenticación; la app envía el ID token de Google a la API.
- **flutter_dotenv:** Configuración (`API_BASE_URL`, `GOOGLE_SERVER_CLIENT_ID`).
- **Git / GitHub:** Control de versiones y alojamiento del repositorio.

Backend (carpeta `api/`): FastAPI, SQLAlchemy, Alembic, PostgreSQL (Neon), modelo Random Forest (scikit-learn) con SHAP. Gemini es opcional para los consejos.

## 📂 Estructura del proyecto

```bash
app_cardibascular/
├── .env                      # configuración local (NO se sube a git)
├── .env.example              # plantilla del .env
├── pubspec.yaml
└── lib/
    ├── main.dart
    ├── models/
    │   └── registro_model.dart
    ├── data/
    │   ├── services/
    │   │   ├── auth_service.dart
    │   │   └── api_service.dart
    │   └── repositories/
    │       └── registro_repository.dart
    ├── application/
    │   ├── bindings/
    │   │   └── initial_binding.dart
    │   ├── controllers/
    │   │   ├── login_controller.dart
    │   │   ├── sesion_controller.dart
    │   │   ├── perfil_controller.dart
    │   │   ├── home_controller.dart
    │   │   ├── evaluacion_controller.dart
    │   │   ├── resultado_controller.dart
    │   │   └── graficas_controller.dart
    │   └── routes/
    │       ├── app_routes.dart
    │       └── app_pages.dart
    └── presentation/
        ├── login_page.dart
        ├── perfil_page.dart
        ├── home.dart
        ├── evaluacion_page.dart
        ├── resultado_page.dart
        ├── graficas_page.dart
        └── widgets/
            ├── grafica_rueda.dart
            ├── grafica_lineal.dart
            ├── tarjeta_dato.dart
            └── chip_categoria.dart
```

## ⚙️ Requisitos previos

Antes de ejecutar el proyecto, debes tener instalado:

- Flutter SDK.
- Dart SDK (incluido con Flutter).
- Android Studio o Visual Studio Code.
- Git.
- Python 3.12 para la API (carpeta `api/`).
- Una base PostgreSQL (Neon) y un proyecto en Google Cloud (ver "Configuración").

## 📥 Instalación

1. Clonar el repositorio:

```bash
git clone https://github.com/Twokarma/Dsipos_moviles_cardio_vascular.git
```

2. Ingresar al directorio de la aplicación:

```bash
cd Dsipos_moviles_cardio_vascular/app_cardibascular
```

3. Instalar las dependencias:

```bash
flutter pub get
```

## 🔧 Configuración

### 1. Archivo `.env` de la app

Crea `app_cardibascular/.env` (está en `.gitignore`) y registra el archivo como asset en `pubspec.yaml` (`assets: - .env`):

```dotenv
API_BASE_URL=http://IP_DE_TU_PC:8000
GOOGLE_SERVER_CLIENT_ID=TU_CLIENT_ID_WEB.apps.googleusercontent.com
```

El `.env` viaja dentro del APK: **no pongas aquí claves de base de datos ni de Gemini**. Si lo cambias, vuelve a compilar.

| Dónde corre la app | Valor de `API_BASE_URL` |
|---|---|
| Emulador Android | `http://10.0.2.2:8000` |
| Celular por WiFi | `http://IP_DE_TU_PC:8000` (con `ipconfig`, la IPv4 del Wi-Fi) |
| Celular por USB | `http://127.0.0.1:8000` y ejecutar `adb reverse tcp:8000 tcp:8000` |

### 2. Google Cloud (inicio de sesión)

En el proyecto de Google Cloud, en Google Auth Platform:

1. **Público:** tipo Externo, en pruebas, con tu Gmail como usuario de prueba.
2. **Cliente OAuth tipo Web:** su ID va en `GOOGLE_SERVER_CLIENT_ID` (app) y en `GOOGLE_CLIENT_ID` (`api/.env`). Debe ser el mismo.
3. **Cliente OAuth tipo Android:** nombre del paquete `com.example.app_cardibascular` y el SHA-1 de la clave de firma (`gradlew signingReport` desde `android/`). Este ID no se copia a ningún archivo.

Si al iniciar sesión aparece `ApiException: 10`, el paquete o el SHA-1 del cliente Android no coinciden con los de la app.

### 3. Android

En `android/app/src/main/AndroidManifest.xml`: permiso `INTERNET` y, solo en desarrollo (HTTP), `android:usesCleartextTraffic="true"` en `<application>`. Quítalo cuando la API use HTTPS.

### 4. API (desde la carpeta `api/`)

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
alembic upgrade head
python -m uvicorn app.main:app --host 0.0.0.0 --reload
```

`api/.env` lleva `DATABASE_URL` (Neon, con prefijo `postgresql+psycopg://`), `GOOGLE_CLIENT_ID`, `GEMINI_API_KEY` (opcional) y `AUTO_CREATE_TABLES=false`. Para que el celular alcance la API por WiFi, abre el puerto 8000 en el firewall de Windows (PowerShell como administrador):

```powershell
New-NetFirewallRule -DisplayName "CardioPulse API" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow
```

## ▶️ Ejecución

Ejecutar la aplicación en un dispositivo conectado:

```bash
flutter devices
flutter run -d ID_DEL_DISPOSITIVO
```

Para generar un APK de producción (Release):

```bash
flutter build apk --release
```

El APK generado se encuentra en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### 📦 Estado de compilación Android

Se realizó una compilación de prueba utilizando Flutter y Gradle.

**Resultado: compilación exitosa.**

| Característica | Resultado |
|---|---|
| Comando | `flutter build apk --release` |
| Estado | Correcto |
| Tamaño del APK | 52.7 MB |
| Tiempo de compilación | 337 segundos (5 min 37 s) |
| Formato | APK |
| Ubicación | `build/app/outputs/flutter-apk/app-release.apk` |

### 🔍 Advertencias identificadas durante la compilación

Durante la instalación de dependencias y la generación del APK se identificaron algunos avisos que no impidieron completar la compilación.

**1. Dependencias con versiones más recientes**

Al ejecutar `flutter pub get` se obtuvo:

```text
Got dependencies!
17 packages have newer versions incompatible with dependency constraints.
```

Esto indica que existen versiones más recientes de 17 paquetes, pero las restricciones actuales de `pubspec.yaml` no permiten actualizarlos directamente.

Para consultar las versiones disponibles:

```bash
flutter pub outdated
```

No es necesario actualizar todas las dependencias inmediatamente. Se recomienda revisar la compatibilidad antes de modificar las versiones.

**2. Optimización de iconos (Tree-shaking)**

Durante la compilación apareció:

```text
Font asset "MaterialIcons-Regular.otf" was tree-shaken,
reducing it from 1645184 to 5316 bytes (99.7% reduction).
```

Este mensaje indica que Flutter eliminó los iconos no utilizados para reducir el tamaño de los recursos incluidos en la aplicación.

Es una optimización normal y no representa un error.

**3. Advertencias de compatibilidad con Java 8**

Gradle mostró los siguientes mensajes:

```text
warning: [options] source value 8 is obsolete
warning: [options] target value 8 is obsolete
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
```

Esto indica que alguno de los módulos utilizados durante la compilación todavía configura Java 8 como versión de origen y destino.

La compilación terminó correctamente, pero se recomienda revisar la configuración de Java y Gradle, además de comprobar la compatibilidad de los plugins de Android.

Para diagnosticar la configuración del entorno:

```bash
flutter doctor -v
```

Para revisar las versiones de Gradle y Java, consultar:

- `android/app/build.gradle` o `android/app/build.gradle.kts`.
- `android/gradle/wrapper/gradle-wrapper.properties`.

**Nota:** las advertencias identificadas no impidieron generar el APK Release.

> No ejecutes la app en el navegador: el inicio de sesión con Google está configurado para Android.

## 🔄 Resumen de cambios

La app nació como un esqueleto de "Registros" (gastos con sincronización a Google Drive y gráficas de cumplimiento). Se convirtió en el cliente de la API de CardioPulse.

### ➕ Añadido

- `data/services/api_service.dart`: cliente HTTP con Dio; agrega `Authorization: Bearer <idToken>`, renueva el token y reintenta una vez si la API responde 401, y traduce los errores de FastAPI a mensajes legibles.
- `application/controllers/sesion_controller.dart`: guarda el id del perfil activo (solo en memoria) y, ante un 403, muestra el diálogo de consentimiento, lo registra y repite la petición.
- `application/controllers/perfil_controller.dart` y `presentation/perfil_page.dart`: creación del perfil.
- `application/controllers/evaluacion_controller.dart` y `presentation/evaluacion_page.dart`: formulario de las 8 variables, validado con los rangos de la API.
- `application/controllers/resultado_controller.dart` y `presentation/resultado_page.dart`: probabilidad, categoría, factores y consejos.
- `presentation/widgets/chip_categoria.dart`: color y etiqueta de la categoría de riesgo.
- Rutas `/perfil`, `/evaluacion` y `/resultado` en `app_routes.dart` y `app_pages.dart`.
- Configuración: `.env` y `.env.example` (`API_BASE_URL`, `GOOGLE_SERVER_CLIENT_ID`).
- Dependencias: `dio`, `flutter_dotenv`, `google_sign_in ^6.3.0`, y el `.env` como asset.

### ✏️ Modificado

- `main.dart`: carga el `.env` al arrancar (ya no inicializa GetStorage).
- `models/registro_model.dart`: ahora representa una evaluación (`RegistroModel`: fecha, probabilidad, categoría, factores) y añade `FactorModel` y `ConsejoModel`. Antes guardaba nombre, monto y fecha de un gasto.
- `data/services/auth_service.dart`: Google Sign-In con `serverClientId`, entrega el `idToken` y guarda el último error para mostrarlo en pantalla. Ya no usa el scope de Drive.
- `data/repositories/registro_repository.dart`: ahora llama a la API (`/v1/sync/pull`, `/v1/perfiles`, `/v1/consentimientos`, `/v1/evaluaciones`, `/v1/historial`, `/v1/graficas/riesgo`, `/v1/graficas/distribucion`, `/v1/advice`) en lugar de leer y escribir local y en Drive.
- `application/bindings/initial_binding.dart`: registra `AuthService`, `ApiService`, `RegistroRepository` y `SesionController` como permanentes; `HomeController` con `lazyPut(fenix: true)`.
- `login_controller.dart`: tras entrar con Google busca el perfil y navega a inicio o a crear perfil. El botón "Entrar" con correo muestra un aviso, porque la cuenta se maneja solo con Google.
- `home_controller.dart`: carga el historial desde la API y envía los chequeos nuevos.
- `graficas_controller.dart` y `graficas_page.dart`: muestran el último riesgo, la evolución y la distribución por categoría, filtrados por semana, mes o año.
- `home.dart`: lista de chequeos con la categoría y el color de riesgo, botón de cerrar sesión y botón `+` para el chequeo.
- `AndroidManifest.xml`: permiso `INTERNET` y `usesCleartextTraffic` (solo desarrollo).
- `login_page.dart`, `grafica_rueda.dart`, `grafica_lineal.dart` y `tarjeta_dato.dart`: se reutilizan con ajustes mínimos.

### ➖ Eliminado

- `data/services/drive_service.dart` y la sincronización con Google Drive.
- El guardado local de datos con `get_storage`: la fuente única de datos es la API (ADR 0004). El paquete puede quitarse del `pubspec.yaml`.
- El modelo de gastos (nombre, monto, "cumplido") y las gráficas de cumplimiento.
- El inicio de sesión con correo y contraseña propios.

### 🛠️ Infraestructura configurada (fuera del código de la app)

- Proyecto de Google Cloud con pantalla de consentimiento y los clientes OAuth Web y Android.
- Base de datos en Neon, con las migraciones de Alembic aplicadas.
- Entorno virtual de Python 3.12 para la API.
- Regla de firewall para el puerto 8000 (o `adb reverse` por USB).
- El código de la API no se modificó.

## 🧭 Flujo de la app

1. Iniciar sesión con Google.
2. Si no hay perfil, crearlo. La API puede pedir aceptar el consentimiento de sincronización; la app lo muestra y reintenta.
3. Pantalla de inicio con el historial. El botón `+` abre el chequeo.
4. Calcular el riesgo: `POST /v1/evaluaciones` guarda el chequeo y devuelve el resultado.
5. Resultado con factores y consejos (`POST /v1/advice`).
6. Gráficas desde la barra inferior.

## 📋 Pendiente

- Quitar el snackbar de depuración (las líneas con `dotenv`) de `login_controller.dart`.
- Reportes para el médico (`/v1/reportes`) con PDF y compartir (los paquetes `pdf`, `printing` y `share_plus` ya están en el `pubspec`).
- Guía de preguntas para la consulta (`/v1/perfiles/{id}/guia`).
- Análisis de archivos PDF: subir un informe de prueba, extraer las variables con IA y mostrarlas para confirmar antes de calcular.
- Consejos personalizados con Gemini (`/v1/perfiles/{id}/recomendaciones`).
- Inicio de sesión automático al abrir la app.
- Igualar la versión de scikit-learn de la API con la del entrenamiento (1.8.0) para quitar los avisos al arrancar.
- Revisar las dependencias disponibles mediante `flutter pub outdated` y actualizar únicamente las versiones compatibles.
- Revisar la configuración de Java y Gradle para resolver las advertencias relacionadas con Java 8.
- Usar HTTPS y quitar `usesCleartextTraffic` en producción.

---

**Última actualización:** diciembre de 2026.

**Estado actual:** aplicación Flutter compilada correctamente en modo Release y APK generado para Android.