# app_cardibascular

# 🫀 Sistema de Gestión Cardiovascular (CardioPulse)

Aplicación móvil desarrollada con Flutter y Dart, utilizando GetX para la gestión del estado y la organización de la lógica de la aplicación. Se conecta a la API de CardioPulse (FastAPI), que calcula el riesgo con un modelo de Machine Learning.

> **Aviso:** es una herramienta educativa y preventiva. No sustituye el diagnóstico de un cardiólogo.

## 📌 Descripción del proyecto

El fin de la aplicación es poder predecir y alertar al usuario si podrá desarrollar alguna enfermedad cardiovascular o si está entrando en un cuadro.

Qué hace la app:

- Inicio de sesión con **Google** (no hay contraseñas propias) y opción de **cambiar de cuenta** desde el menú lateral.
- **Perfil** que se pide una sola vez, al primer ingreso: nombre (obligatorio), fecha de nacimiento y sexo.
- **Chequeo** con 6 datos que escribe el usuario (dolor torácico, presión en reposo, colesterol, glucosa en ayunas, frecuencia cardíaca máxima y angina por ejercicio). La **edad** y el **sexo** se toman del perfil, así que ya no se piden. Cada dato va en su propia tarjeta con una descripción corta.
- **Resultado** con la probabilidad, la categoría de riesgo (bajo, moderado o elevado), los factores que más influyeron y consejos.
- **Historial** de chequeos y **gráficas** (último riesgo, evolución y distribución por categoría), cada una con un botón de información que explica cómo se calcula.
- **Reporte en PDF** con todos los chequeos registrados, desde la pantalla de gráficas.
- **Menú lateral** con el nombre, la edad, la fecha de nacimiento y el sexo del usuario.
- **Animación de carga (skeleton shimmer)** al cambiar de pantalla.
- Los datos de salud **no se guardan en el teléfono**: viven en el servidor y la app los pide a la API.

## 🚀 Tecnologías utilizadas

- **Flutter:** Framework para el desarrollo multiplataforma.
- **Dart:** Lenguaje de programación.
- **GetX:** Gestión de estado, dependencias y navegación.
- **Dio:** Cliente HTTP para hablar con la API.
- **Google Sign-In (v6):** Autenticación; la app envía el ID token de Google a la API.
- **flutter_dotenv:** Configuración (`API_BASE_URL`, `GOOGLE_SERVER_CLIENT_ID`).
- **google_fonts:** Tipografía Bricolage Grotesque (se descarga la primera vez que se usa).
- **pdf + printing:** Generación del reporte en PDF y menú para compartirlo o guardarlo.
- **CustomPaint:** Las gráficas (rueda y línea) están dibujadas a mano, sin paquetes de gráficas.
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
    │   │   ├── api_service.dart
    │   │   └── pdf_service.dart
    │   └── repositories/
    │       └── registro_repository.dart
    ├── application/
    │   ├── bindings/
    │   │   └── initial_binding.dart
    │   ├── controllers/
    │   │   ├── login_controller.dart
    │   │   ├── cargando_controller.dart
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
        ├── theme/
        │   └── app_theme.dart
        ├── login_page.dart
        ├── cargando_page.dart
        ├── perfil_page.dart
        ├── home.dart
        ├── evaluacion_page.dart
        ├── resultado_page.dart
        ├── graficas_page.dart
        └── widgets/
            ├── encabezado.dart
            ├── menu_usuario.dart
            ├── skeleton.dart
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

Si falta la tipografía, agrégala con `flutter pub add google_fonts`.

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

Ejecuta `uvicorn` siempre desde la carpeta `api/`; desde otra carpeta falla con `No module named 'app'` y no lee su `.env`.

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

> No ejecutes la app en el navegador: el inicio de sesión con Google está configurado para Android.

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

Este mensaje indica que Flutter eliminó los iconos no utilizados para reducir el tamaño de los recursos incluidos en la aplicación. Es una optimización normal y no representa un error.

**3. Advertencias de compatibilidad con Java 8**

Gradle mostró los siguientes mensajes:

```text
warning: [options] source value 8 is obsolete
warning: [options] target value 8 is obsolete
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
```

Esto indica que alguno de los módulos utilizados durante la compilación todavía configura Java 8 como versión de origen y destino. La compilación terminó correctamente, pero se recomienda revisar la configuración de Java y Gradle, además de comprobar la compatibilidad de los plugins de Android.

Para diagnosticar la configuración del entorno:

```bash
flutter doctor -v
```

Para revisar las versiones de Gradle y Java, consultar:

- `android/app/build.gradle` o `android/app/build.gradle.kts`.
- `android/gradle/wrapper/gradle-wrapper.properties`.

**Nota:** las advertencias identificadas no impidieron generar el APK Release.

## 🎨 Diseño

El estilo de la app sigue una imagen de referencia (una app de agenda con fondo carbón, acentos naranja y tonos crema). Todo está centralizado en `presentation/theme/app_theme.dart`.

| Color | Valor | Uso |
|---|---|---|
| Naranja | `#EE6B3C` | Botones, acentos, línea y anillo de las gráficas |
| Carbón | `#272723` | Fondo de las pantallas oscuras (inicio y gráficas) |
| Crema | `#E6E8CB` | Fondo de las pantallas claras (login, perfil, chequeo, resultado) |
| Crema claro | `#FBF9DC` | Tarjetas |
| Salvia | `#C8CBB0` | Paneles redondeados sobre fondo oscuro |
| Bajo / Moderado / Elevado | `#6E9B4B` / `#E8A93A` / `#D2452F` | Categorías de riesgo |

- **Tipografía:** Bricolage Grotesque, vía `google_fonts`. Es parecida a la de la referencia, no idéntica. Si no se puede descargar (por ejemplo, sin internet la primera vez), la app usa la fuente por defecto.
- **Pantallas oscuras:** inicio y gráficas, con un panel salvia de esquinas redondeadas.
- **Pantallas claras:** login, perfil, chequeo y resultado.
- Los colores de las gráficas, las tarjetas y el skeleton se adaptan al tema.

## 🧠 Explicación del código

### 1. Arquitectura en tres capas

```text
presentation  →  application  →  data  →  API (FastAPI)
 (pantallas)     (controladores)  (servicios + repositorio)
```

- **`presentation/`:** solo dibuja. Las pantallas leen el estado del controlador y llaman a sus métodos. No hablan con la API.
- **`application/`:** la lógica. Los controladores de GetX guardan el estado, validan datos y deciden a qué pantalla ir. También están las rutas y los bindings.
- **`data/`:** el acceso al exterior. `AuthService` maneja Google, `ApiService` hace las peticiones HTTP y `RegistroRepository` traduce cada acción a un endpoint.
- **`models/`:** clases que convierten el JSON de la API en objetos Dart.

### 2. GetX en el proyecto

- **Bindings (`initial_binding.dart`):** al arrancar registra los servicios que viven toda la sesión (`AuthService`, `ApiService`, `RegistroRepository`, `SesionController`). `HomeController` usa `lazyPut(fenix: true)`: se crea cuando se necesita y no llama a la API antes de iniciar sesión.
- **Rutas (`app_pages.dart`):** cada pantalla declara su controlador en un `binding`. Se crea al abrir la ruta y se elimina al salir. La pantalla de carga usa `Get.put` para que su controlador arranque aunque la página no lo use.
- **Estado reactivo:** las variables `.obs` avisan a la pantalla cuando cambian, y un `Obx` las vuelve a dibujar:

```dart
// En el controlador
final cargando = false.obs;

// En la pantalla: se redibuja solo cuando cambia 'cargando'
Obx(() => ElevatedButton(
  onPressed: controller.cargando.value ? null : controller.guardar,
  child: Text('Guardar y continuar'),
))
```

- **Navegación:** `Get.toNamed` abre una pantalla, `Get.offAllNamed` borra la pila y abre otra, y `Get.until` vuelve a una ruta anterior sin recargarla.

### 3. Recorrido de una sesión

1. **`LoginController.entrarConGoogle()`** abre el selector de cuentas con `AuthService.loginGoogle()`. Si sale bien, navega a `/cargando`.
2. **`CargandoController`** muestra un skeleton y decide:
   - Si la API no tiene perfil para esa cuenta, abre `/perfil`.
   - Si hay un error de red, vuelve al login.
   - Si hay perfil, carga el historial y abre `/home`.
3. **`PerfilController`** valida el formulario (nombre obligatorio, edad entre 18 y 100 años, sexo elegido), crea el perfil y vuelve a `/cargando`.
4. **`HomeController`** guarda el historial y lo muestra. El botón `+` abre el chequeo.
5. **`EvaluacionController`** valida los datos, arma el JSON y lo envía. Luego se abre `/resultado`.

### 4. Capa de datos

**`AuthService`:** inicia sesión con Google y entrega el `idToken`, que es lo que verifica la API. Necesita el `serverClientId` del cliente Web; sin él, el token llega vacío en Android.

**`ApiService`:** un único cliente Dio. Un interceptor agrega el token a cada petición. Si la API responde 401 (el token dura cerca de una hora), pide uno nuevo y reintenta una sola vez:

```dart
onRequest: (o, h) async {
  final t = await _auth.idToken();
  if (t != null) o.headers['Authorization'] = 'Bearer $t';
  h.next(o);
},
onError: (e, h) async {
  if (e.response?.statusCode == 401 && e.requestOptions.extra['retry'] != true) {
    final t = await _auth.idToken(forzar: true);
    // ...reintenta la petición una vez con el token nuevo
  }
  h.next(e);
},
```

**`RegistroRepository`:** una función por endpoint de la API.

| Acción | Endpoint |
|---|---|
| Buscar el perfil de la cuenta | `GET /v1/sync/pull` |
| Crear el perfil | `POST /v1/perfiles` |
| Aceptar el consentimiento | `POST /v1/consentimientos` |
| Calcular y guardar un chequeo | `POST /v1/evaluaciones` |
| Historial | `GET /v1/historial` |
| Serie para la gráfica de evolución | `GET /v1/graficas/riesgo` |
| Chequeos por categoría | `GET /v1/graficas/distribucion` |
| Consejos | `POST /v1/advice` |

### 5. Perfil, edad y consentimiento (`SesionController`)

Guarda en memoria el id del perfil, el nombre, la fecha de nacimiento y el sexo. La edad no se almacena: se calcula cada vez a partir de la fecha de nacimiento.

```dart
int? get edad {
  final n = nacimiento.value;
  if (n == null) return null;
  final h = DateTime.now();
  var e = h.year - n.year;
  if (h.month < n.month || (h.month == n.month && h.day < n.day)) e--;
  return e;
}
```

`conConsentimiento` envuelve cualquier llamada a la API. Si responde 403 (falta aceptar el consentimiento de sincronización), muestra un diálogo, registra la aceptación y repite la llamada una vez. Así no hay que repetir ese manejo en cada controlador.

### 6. Chequeo (`EvaluacionController`)

Toma la edad y el sexo del perfil y valida los otros datos con los mismos rangos que la API (presión 80–250, colesterol 100–600, frecuencia 60–220). Luego envía el JSON:

```dart
{
  'age': edad,            // del perfil
  'sex': sexo,            // del perfil
  'cp': cp.value,         // 0 a 3
  'trestbps': trestbps,
  'chol': chol,
  'fbs': glucosaAlta.value ? 1 : 0,
  'thalach': thalach,
  'exang': anginaEjercicio.value ? 1 : 0,
}
```

La pantalla muestra cada dato en una tarjeta con ícono, título y una descripción corta.

### 7. Modelos (`registro_model.dart`)

- **`RegistroModel`:** una evaluación (fecha, probabilidad, categoría, factores y, si el historial los trae, los valores del chequeo).
- **`FactorModel`:** una variable que influyó en el resultado y si aumenta o disminuye el riesgo.
- **`ConsejoModel`:** un consejo (área y texto).

Los `fromJson` aceptan varios nombres de clave (por ejemplo `probabilidad` o `probability`), porque el contrato de la API no fija todos los campos de las respuestas.

### 8. Gráficas

`GraficasController` convierte la pestaña elegida (semana, mes o año) en una fecha `desde` de 7, 30 o 365 días. Con ella pide a la API la serie de riesgo y la distribución. La serie se limita a los últimos 8 chequeos.

Las gráficas se dibujan con `CustomPaint`:

- **`grafica_rueda.dart`:** un anillo naranja con el porcentaje sobre un fondo salvia.
- **`grafica_lineal.dart`:** una línea con puntos y las etiquetas C1, C2… (un punto por chequeo, del más antiguo al más reciente).

Cada tarjeta tiene un ícono "i" que abre una hoja inferior (`Get.bottomSheet`) explicando cómo se calcula: el modelo y sus 8 datos, qué representa cada punto y los umbrales de las categorías (bajo menos de 20 %, moderado de 20 % a 49 %, elevado 50 % o más; provisionales hasta que los valide un profesional de la salud).

### 9. Reporte en PDF

`PdfService.generar` arma el documento con el paquete `pdf` (tabla con fecha, riesgo, categoría y los valores de cada chequeo, más los factores del último). `GraficasController.descargarPdf` lo abre con `Printing.sharePdf`, que muestra el menú del teléfono para guardarlo o compartirlo:

```dart
final bytes = await PdfService.generar(
  alias: _sesion.alias.value,
  edad: _sesion.edad,
  sexo: _sesion.sexoTexto,
  registros: registros,
);
await Printing.sharePdf(bytes: bytes, filename: 'cardiopulse_registros.pdf');
```

Si el historial no trae algún valor, la tabla muestra un guion en esa celda.

### 10. Animación skeleton

`widgets/skeleton.dart` tiene tres piezas:

- **`Shimmer`:** un brillo que recorre cajas grises. Se adapta al tema oscuro o claro.
- **`ConSkeleton`:** envuelve una pantalla. Al abrirla muestra un esqueleto con la forma de esa pantalla durante unos 450 ms y luego lo desvanece. La pantalla real se construye debajo desde el primer instante, así sus datos empiezan a cargar sin esperar.
- **`CargandoPage`:** una pantalla completa de skeleton que se usa tras el login y tras guardar el perfil.

En `app_pages.dart` se aplica así:

```dart
GetPage(
  name: Routes.graficas,
  page: () => const ConSkeleton(tipo: SkeletonTipo.graficas, child: GraficasPage()),
  binding: BindingsBuilder(() => Get.lazyPut(() => GraficasController())),
),
```

Además, las listas y tarjetas muestran su propio skeleton mientras los datos llegan de la API.

### 11. Menú lateral y cambio de cuenta

`widgets/menu_usuario.dart` es un `endDrawer` que se abre con el ícono de menú del inicio. Muestra la foto y el correo de Google, el nombre, la edad, la fecha de nacimiento y el sexo.

"Cambiar cuenta de Google" llama a `HomeController.cambiarCuenta()`: cierra la sesión, limpia los datos en memoria y vuelve a abrir el selector de cuentas de Google. Si se elige una cuenta, pasa por `/cargando`, que busca el perfil de esa cuenta o pide crearlo.

### 12. Tema (`app_theme.dart`)

Define la paleta (`AppColors`), el formato de fechas en español (`Fmt`) y los temas claro y oscuro (`AppTheme`). También ofrece `AppTheme.campo(...)`, una decoración común para los campos de texto. Las pantallas oscuras (inicio y gráficas) se envuelven en `Theme(data: AppTheme.oscuro())`.

## 🔄 Resumen de cambios

La app nació como un esqueleto de "Registros" (gastos con sincronización a Google Drive y gráficas de cumplimiento). Se convirtió en el cliente de la API de CardioPulse y después se rediseñó.

### ➕ Añadido

**Conexión con la API**

- `data/services/api_service.dart`: cliente HTTP con Dio; agrega `Authorization: Bearer <idToken>`, renueva el token y reintenta una vez si la API responde 401, y traduce los errores de FastAPI a mensajes legibles.
- `application/controllers/sesion_controller.dart`: guarda el perfil activo (solo en memoria), calcula la edad y, ante un 403, muestra el diálogo de consentimiento, lo registra y repite la petición.
- `perfil_controller.dart` y `perfil_page.dart`: creación del perfil al primer ingreso.
- `evaluacion_controller.dart` y `evaluacion_page.dart`: formulario del chequeo.
- `resultado_controller.dart` y `resultado_page.dart`: probabilidad, categoría, factores y consejos.
- Rutas `/perfil`, `/evaluacion`, `/resultado` y `/cargando`.
- Configuración: `.env` y `.env.example`.
- Dependencias: `dio`, `flutter_dotenv`, `google_sign_in ^6.3.0`, y el `.env` como asset.

**Últimos cambios**

- `application/controllers/cargando_controller.dart` y `presentation/cargando_page.dart`: pantalla de transición con skeleton tras el login y tras guardar el perfil.
- `presentation/widgets/skeleton.dart`: `Shimmer`, `ConSkeleton` y los esqueletos de cada pantalla.
- `data/services/pdf_service.dart`: reporte en PDF con los registros, y el botón "Descargar PDF" en la pantalla de gráficas.
- `presentation/widgets/menu_usuario.dart`: menú lateral con la información del usuario y el cambio de cuenta de Google.
- `HomeController.cambiarCuenta()`.
- Ícono "i" en cada gráfica, con la explicación de cómo se calcula, y leyenda bajo la línea de evolución.
- `presentation/theme/app_theme.dart`: paleta, tipografía, temas claro y oscuro, y formato de fechas.
- `presentation/widgets/encabezado.dart`: cabecera con flecha, título y subtítulo.
- `presentation/widgets/chip_categoria.dart`: etiqueta de la categoría de riesgo.
- Dependencias: `google_fonts` (y `pdf` y `printing` para el reporte).

### ✏️ Modificado

- `main.dart`: carga el `.env`, aplica el tema nuevo y una transición de desvanecimiento entre pantallas.
- `models/registro_model.dart`: ahora representa una evaluación (`RegistroModel`: fecha, probabilidad, categoría, factores y valores del chequeo) y añade `FactorModel` y `ConsejoModel`. Antes guardaba nombre, monto y fecha de un gasto.
- `data/services/auth_service.dart`: Google Sign-In con `serverClientId`, entrega el `idToken` y guarda el último error para mostrarlo en pantalla. Ya no usa el scope de Drive.
- `data/repositories/registro_repository.dart`: ahora llama a la API en lugar de leer y escribir local y en Drive.
- `initial_binding.dart`: registra los servicios y el `SesionController` como permanentes; `HomeController` con `lazyPut(fenix: true)`.
- `login_controller.dart`: tras entrar con Google navega a la pantalla de carga, que decide entre crear el perfil o ir al inicio.
- `home_controller.dart`: carga el historial desde la API, envía los chequeos nuevos y cambia de cuenta.
- `evaluacion_controller.dart` y `evaluacion_page.dart`: ya no piden edad ni sexo (salen del perfil); cada dato va en una tarjeta con una descripción.
- `perfil_page.dart`: formulario centrado con nombre obligatorio, fecha de nacimiento y sexo, con validaciones.
- `graficas_controller.dart` y `graficas_page.dart`: último riesgo, evolución y distribución por semana, mes o año; información de cada gráfica y descarga del PDF.
- `home.dart`: saludo con el nombre, resumen, historial en tarjetas con el porcentaje y la fecha, y menú lateral.
- `login_page.dart`: portada nueva con un solo botón de Google (se quitaron los campos de correo y contraseña, que no funcionaban).
- `grafica_rueda.dart`, `grafica_lineal.dart` y `tarjeta_dato.dart`: rediseñados con la paleta nueva.
- `AndroidManifest.xml`: permiso `INTERNET` y `usesCleartextTraffic` (solo desarrollo).

### ➖ Eliminado

- `data/services/drive_service.dart` y la sincronización con Google Drive.
- El guardado local de datos con `get_storage`: la fuente única de datos es la API (ADR 0004). El paquete puede quitarse del `pubspec.yaml`.
- El modelo de gastos (nombre, monto, "cumplido") y las gráficas de cumplimiento.
- El inicio de sesión con correo y contraseña propios (campos y botón "Entrar").
- La edad y el sexo como campos del chequeo (ahora salen del perfil).

### 🛠️ Infraestructura configurada (fuera del código de la app)

- Proyecto de Google Cloud con pantalla de consentimiento y los clientes OAuth Web y Android.
- Base de datos en Neon, con las migraciones de Alembic aplicadas.
- Entorno virtual de Python 3.12 para la API.
- Regla de firewall para el puerto 8000 (o `adb reverse` por USB).
- El código de la API no se modificó.

## 🧭 Flujo de la app

1. Iniciar sesión con Google.
2. Pantalla de carga (skeleton). Si no hay perfil, se pide crearlo: nombre, fecha de nacimiento y sexo. La API puede pedir aceptar el consentimiento de sincronización; la app lo muestra y reintenta.
3. Pantalla de inicio con el historial. El menú lateral muestra los datos del usuario y permite cambiar de cuenta. El botón `+` abre el chequeo.
4. Chequeo: se completan los 6 datos y se calcula el riesgo (`POST /v1/evaluaciones`).
5. Resultado con factores y consejos (`POST /v1/advice`).
6. Gráficas desde la barra inferior, con la información de cada una y la descarga del PDF.

## 📋 Pendiente

- Reportes para el médico con enlace compartible (`/v1/reportes`).
- Guía de preguntas para la consulta (`/v1/perfiles/{id}/guia`).
- Análisis de archivos PDF: subir un informe de prueba, extraer las variables con IA y mostrarlas para confirmar antes de calcular.
- Consejos personalizados con Gemini (`/v1/perfiles/{id}/recomendaciones`).
- Inicio de sesión automático al abrir la app.
- Empaquetar la tipografía dentro de la app para que no dependa de internet la primera vez.
- Igualar la versión de scikit-learn de la API con la del entrenamiento (1.8.0) para quitar los avisos al arrancar.
- Revisar las dependencias disponibles mediante `flutter pub outdated` y actualizar únicamente las versiones compatibles.
- Revisar la configuración de Java y Gradle para resolver las advertencias relacionadas con Java 8.
- Usar HTTPS y quitar `usesCleartextTraffic` en producción.

---

**Última actualización:** diciembre de 2026.

**Estado actual:** aplicación Flutter compilada correctamente en modo Release y APK generado para Android.