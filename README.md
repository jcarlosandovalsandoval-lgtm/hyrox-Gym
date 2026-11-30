# HYROX TRACKER · V2.4

Aplicación web móvil instalable (PWA) para registrar sesiones HYROX, gimnasio, cargas, series, repeticiones, tiempos, kilómetros, medidas corporales y récords personales.

## Novedades V2.4

- Guías con fotografías de ejercicios integradas en el paquete, no iconos ni dibujos SVG.
- Las fotografías se guardan en `images/` y el service worker las incorpora a la caché para uso offline tras la primera carga.
- Nueva pestaña **Cuenta** para configurar autenticación y sincronización opcional con Supabase.
- Se conserva `localStorage` y la clave de almacenamiento anterior (`hyrox_v21`) para mantener los registros existentes en ese navegador.
- Exportación de respaldo JSON y entrenamientos CSV.

## Publicar con GitHub Pages

1. Sube **todo el contenido de esta carpeta** a la raíz del repositorio.
2. En GitHub: Settings → Pages → Deploy from a branch → `main` → `/(root)`.
3. Espera a que termine el despliegue y abre la URL HTTPS de GitHub Pages.
4. En iPhone, abre el sitio en Safari → Compartir → Añadir a pantalla de inicio.

## Dónde se guardan los datos

Por defecto, los entrenamientos, mediciones, días completados y PR se guardan localmente en el navegador mediante `localStorage`. Cada navegador/dispositivo mantiene su propia copia. Publicar una nueva versión no debería borrar esa clave, pero borrar los datos del sitio o del navegador sí puede eliminarlos.

Para sincronizar entre iPhone, Mac y otros dispositivos, configura un proyecto Supabase propio siguiendo `SUPABASE_SETUP.md` y ejecuta `supabase-schema.sql`. Hasta completar esos pasos, **la nube no está conectada**.

## Seguridad

La aplicación usa una clave pública publishable/anon de Supabase en el cliente y depende de Row Level Security (RLS) para aislar los datos por usuario. Nunca pongas una clave `service_role` o `secret` dentro de `index.html`.

## Ejercicios e imágenes

Las fotografías de referencia son imágenes demostrativas para identificar patrones de movimiento. No sustituyen la instrucción técnica presencial ni garantizan por sí solas una ejecución correcta.
