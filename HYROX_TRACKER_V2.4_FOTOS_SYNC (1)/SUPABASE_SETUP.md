# Conectar sincronización en la nube

La V2.4 conserva el guardado local y añade sincronización opcional con Supabase. La conexión **no queda activa hasta que se configure un proyecto propio**.

## 1. Crear el proyecto

1. Crea un proyecto en https://supabase.com/.
2. En el panel del proyecto, abre **Project Settings → API** (o **Data API / API Keys**, según la interfaz).
3. Copia el **Project URL** y la clave pública **publishable** (`sb_publishable_...`) o la clave heredada `anon`.
4. No uses ni publiques la clave `service_role` o una `secret`.

## 2. Crear la tabla segura

1. En Supabase abre **SQL Editor → New query**.
2. Copia y ejecuta el contenido de `supabase-schema.sql`.
3. La tabla `public.hyrox_user_data` debe quedar con Row Level Security (RLS) activado.

La política limita cada fila a la cuenta autenticada cuyo `auth.uid()` coincide con `user_id`.

## 3. Conectar la aplicación

1. Abre HYROX TRACKER publicada con HTTPS.
2. Entra en la pestaña **Cuenta**.
3. Pega Project URL y la clave pública publishable/anon.
4. Pulsa **Guardar configuración**.
5. Escribe tu correo y contraseña y pulsa **Crear cuenta**. Si Supabase pide confirmar el correo, abre el mensaje de confirmación y luego inicia sesión.
6. Al entrar, la app combina los datos locales con los datos de la nube y los sincroniza. Los guardados posteriores se sincronizan automáticamente cuando hay conexión.

## Consideraciones importantes

- Los datos siguen guardándose primero en `localStorage` en el dispositivo.
- La sincronización requiere conexión a internet y la configuración de Supabase.
- La primera sincronización combina listas locales y remotas sin reemplazar deliberadamente una copia completa por la otra. Los elementos exactamente iguales se deduplican.
- Mantén exportaciones JSON periódicas desde **Progreso** o **Cuenta**.
- La clave publishable/anon es de cliente. La protección real depende de RLS y de la política SQL de este proyecto.
- No introduzcas una `service_role`/secret en la aplicación web.
