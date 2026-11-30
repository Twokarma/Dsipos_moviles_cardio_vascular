# CardioPulse

Estimación educativa del riesgo cardiovascular a partir de un chequeo rutinario. Permite llevar historial, ver gráficas, usar la misma cuenta desde varios dispositivos, compartir un reporte con el médico y generar una guía de preguntas para la consulta.

> **Aviso:** es una herramienta educativa y preventiva. No sustituye el diagnóstico de un cardiólogo.

## Partes del repositorio

| Carpeta | Qué es | Dónde leer |
|---|---|---|
| `ml/` | Análisis de datos, comparación de modelos y entrenamiento del modelo | [`ml/README.md`](ml/README.md) |
| `api/` | Backend FastAPI: predicción, historial, sincronización, reportes y consejos | [`api/README.md`](api/README.md) |
| `app_cardibascular/` | Aplicación Flutter (frontend) | [`app_cardibascular/README.md`](app_cardibascular/README.md) |
| `docs/` | Decisiones de arquitectura (ADR) | [`docs/adr/`](docs/adr/) |
| `contracts/` | Contrato OpenAPI de la API (`openapi.json`) | Se genera con `api/scripts/exportar_openapi.py` |

## Cómo se conectan

```
ml/  ──entrena──▶  api/artifacts/  ──carga──▶  api/ (FastAPI)  ◀──HTTP──  app_cardibascular/ (Flutter)
                                                   │
                                                   ▼
                                         PostgreSQL (Neon) / SQLite en desarrollo
```

- El modelo se entrena una vez en `ml/` y la API lo carga al arrancar.
- La app habla con la API por HTTP. Las rutas privadas usan el token de Google.
- Los datos de salud viven solo en la base del servidor, filtrados por cuenta. La app los pide a la API cada vez que los necesita.

## Orden para ejecutar todo (primera vez)

1. **Modelo.** Si no existe `api/artifacts/random_forest-v1.joblib`, entrénalo: ver [`ml/README.md`](ml/README.md).
2. **Backend.** Instala dependencias, configura `api/.env` y aplica migraciones: ver [`api/README.md`](api/README.md), sección *Instalación paso a paso*.
3. **Servidor.** Desde `api/`: `python -m uvicorn app.main:app --reload`. Documentación en `http://127.0.0.1:8000/docs`.
4. **Pruebas.** Desde `api/`: `python -m pytest -v`.
5. **Flujo completo.** Sigue la sección *Flujo de prueba paso a paso* del README de `api/`.
6. **Frontend.** Ver [`app_cardibascular/README.md`](app_cardibascular/README.md).

## Tecnologías

- **Modelo:** scikit-learn (Random Forest calibrado), SHAP para la explicación, pandas.
- **Backend:** FastAPI, SQLAlchemy, Alembic, PostgreSQL (Neon), verificación de tokens de Google.
- **Frontend:** Flutter y Dart, GetX, Google Sign-In, fl_chart. No guarda datos de salud en el teléfono (ver ADR 0004).
- **Consejos:** Gemini (opcional, solo con consentimiento y clave), con reglas locales de respaldo.

## Documentación de decisiones

- [ADR 0002](docs/adr/0002-modelo-8-variables.md): modelo con 8 variables de chequeo rutinario y Random Forest.
- [ADR 0003](docs/adr/0003-etiqueta-invertida.md): la etiqueta del CSV está invertida; el modelo usa `enfermedad = 1 - target`.
- [ADR 0004](docs/adr/0004-sincronizacion-y-cuentas.md): sincronización, cuentas con Google, reportes para el médico y hosting.


