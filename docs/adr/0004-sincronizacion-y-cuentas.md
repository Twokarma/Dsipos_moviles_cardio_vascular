# ADR 0004 · Sincronización entre dispositivos, cuentas con Google y compartir con el médico

**Estado:** aceptada el 2026-11-29
**Fecha:** 2026-11-29
**Reemplaza parcialmente:** la decisión de "sin cuentas y datos solo en el teléfono" del MVP local (ver ADR 0002 y 0003).

## Contexto

El proyecto quiere cuatro capacidades que el MVP local no cubre:

1. Sincronizar el historial entre dispositivos del mismo usuario.
2. Hacer respaldo de los datos médicos más recientes y del historial.
3. Permitir que un médico revise a sus pacientes.
4. Servir como guía de preguntas para la consulta médica.

La app es educativa y no depende del país. Aun así, guardar datos de salud en un servidor exige cifrado, control de acceso, consentimiento y borrado, independientemente de la normativa local. Las tiendas de aplicaciones también exigen política de privacidad y borrado de cuenta desde la app.

## Decisión propuesta

### 1. Identidad: Google Sign-In

- La app obtiene un ID token de Google.
- El backend verifica la firma y el emisor del token con la librería oficial de Google.
- El identificador del usuario es el claim `sub` del token. No se guardan contraseñas.
- En iOS, si se ofrece inicio de sesión con Google, también hay que ofrecer Sign in with Apple.

### 2. Base de datos en servidor: PostgreSQL

Tablas principales, todas con `usuario_id` para aislar los datos:

- `usuarios`: `id` (UUID), `google_sub` (único), `creado_en`.
- `perfiles`: `id` (UUID), `usuario_id`, `alias`, `fecha_nacimiento`, `sexo`, `actualizado_en`, `eliminado`.
- `evaluaciones`: `id` (UUID), `perfil_id`, las 8 variables, `probabilidad`, `categoria`, `version_modelo`, `creado_en`, `eliminado`.
- `factores_evaluacion`, `consultas`: mismo diseño que en el dispositivo, con UUID.
- `adjuntos`: fase posterior. Los archivos irían a almacenamiento de objetos cifrado, no a la base.

La base local también se ajusta: cada fila recibe un UUID generado en el dispositivo, un `actualizado_en` y un borrado lógico `eliminado`. Esto requiere una migración del esquema a la versión 2.

### 3. Sincronización

- `POST /v1/sync/push`: envía un lote de cambios (filas nuevas, actualizadas o borradas).
- `GET /v1/sync/pull?desde=<fecha>`: devuelve los cambios del servidor desde esa fecha.
- Las evaluaciones son inmutables: se crean o se marcan como eliminadas, nunca se editan. Así no hay conflictos reales.
- Para perfiles y consultas, el conflicto se resuelve con "gana el cambio más reciente" (`actualizado_en`).

### 4. Médico: compartir un reporte, no gestionar pacientes

Esta es la parte de mayor riesgo. Propongo, en lugar de cuentas de médico con pacientes asignados:

- El paciente decide compartir un **reporte de solo lectura** y genera un enlace con caducidad (por ejemplo, 7 días).
- El reporte incluye la última evaluación, el historial resumido, la guía de preguntas y la fecha de generación.
- El médico no necesita cuenta para verlo.
- El paciente puede revocar el enlace en cualquier momento.
- Cada acceso queda registrado (fecha y cantidad, sin datos adicionales).

Esto cubre la necesidad de que el médico revise la información, sin verificar la identidad profesional de cada médico ni gestionar relaciones paciente-médico. Un sistema con cuentas de médico y pacientes asignados implicaría verificación profesional, consentimiento por relación y auditoría completa. Eso es otro proyecto y no lo recomiendo para el alcance actual.

### 5. Guía de preguntas para la consulta

- Se genera a partir de las últimas evaluaciones, los factores que más pesan y el historial de cambios.
- Es texto orientativo, por ejemplo "¿Cómo influye mi colesterol en mi riesgo?".
- Puede usar Gemini con la misma regla de no enviar valores exactos. Las reglas locales son el respaldo.
- Nunca se presenta como diagnóstico ni como indicación de tratamiento.

### 6. Respaldo

- La sincronización cumple el respaldo de los datos recientes e historial.
- Además, se mantiene la exportación cifrada del RF-9.5 para quien no quiera depender del servidor.

### 7. Consentimiento, borrado y privacidad

- Consentimiento explícito y versionado para: sincronizar, compartir reporte y usar Gemini. Se registra en la tabla `consentimientos`.
- El usuario puede borrar su cuenta y todos sus datos desde la app. El borrado es inmediato en la base principal.
- Política de privacidad visible en la app y en la tienda.

### 8. Seguridad

- HTTPS obligatorio.
- Todas las consultas filtran por `usuario_id` del token. Se prueba explícitamente que un usuario no pueda leer datos de otro.
- Secretos (clave de Gemini, credenciales de la base) solo en variables de entorno del servidor.
- Límite de peticiones por usuario y por IP.
- Los logs no registran cuerpos de peticiones ni datos de salud.

## Consecuencias

- **La API deja de ser completamente sin estado.** Usa PostgreSQL para sincronización. Hay que actualizar el ADR de la estructura del backend.
- **Cambia el esquema local.** Migración a la versión 2 con UUID, `actualizado_en` y `eliminado`.
- **Hay costo mensual** de hosting de base de datos y de almacenamiento, aunque sea pequeño.
- **Hay que escribir la política de privacidad** y revisarla antes de publicar la app.
- **El modelo de datos gana complejidad.** Las pruebas de aislamiento entre usuarios pasan a ser obligatorias.

## Alternativas consideradas

| Alternativa | Por qué no |
|---|---|
| Cuentas de médico con pacientes asignados | Requiere verificación profesional, consentimiento por relación y auditoría. Alcance mayor del previsto. |
| Mantener el MVP local | No cubre sincronización ni respaldo del servidor. |
| Correo y contraseña propios | Obliga a guardar credenciales y a manejar recuperación. Google resuelve esto mejor. |

## Decisiones confirmadas

1. **Enlace de reporte compartido** en lugar de cuentas de médico con pacientes asignados.
2. **Borrado inmediato** de los datos al borrar la cuenta, sin periodo de retención.
3. **Hosting gratuito:**
   - **Base de datos: Neon (plan gratuito).** Ofrece 1 GB por proyecto y 100 horas de cómputo al mes. Se suspende tras 5 minutos sin uso, lo que es aceptable para este proyecto. No tiene caducidad de la base.
   - **API: Render (servicio web gratuito).** Se duerme tras 15 minutos sin tráfico y tarda alrededor de un minuto en despertar. Es aceptable para una app educativa.
   - **Descartado: base de datos gratuita de Render.** Caduca a los 30 días de creada, y tras un periodo de gracia de 14 días la elimina junto con sus datos. Con datos de salud, ese riesgo es inaceptable.

Fuentes consultadas el 2026-11-29: [límites del plan gratuito de Neon](https://neon.com/faqs/free-plan-limits-and-quotas) y [documentación de Render sobre planes gratuitos](https://render.com/docs/free). Verificar de nuevo antes de desplegar, porque los planes cambian.

## Cuentas de Google en esta etapa

Los tokens de Google se verifican en el backend. El identificador del usuario es el claim `sub`. La primera vez que un usuario entra, se crea su registro. Borrar la cuenta elimina en cascada todo lo asociado.

## Referencias

- ADR 0002: modelo de 8 variables de chequeo rutinario.
- ADR 0003: etiqueta invertida en el CSV.
- Compromisos de Gemini: solo factores categorizados, sin valores exactos.
