# HYROX TRACKER · V2.3

Aplicación web móvil instalable (PWA) para registrar sesiones HYROX, gimnasio, cargas, series, repeticiones, tiempos, kilómetros y medidas corporales.

## Publicación
1. Sube **todo el contenido de esta carpeta** a la raíz de un repositorio GitHub.
2. Publica el repositorio mediante GitHub Pages, Netlify o Vercel usando HTTPS.
3. Abre la URL en Safari en el iPhone → Compartir → Añadir a pantalla de inicio.

## Datos y privacidad
Los registros se guardan localmente en el navegador mediante `localStorage`. No hay cuenta ni sincronización entre dispositivos en esta versión. En Progreso puedes exportar entrenamientos a CSV y descargar un respaldo JSON. La sección PR / Cargas guarda récords personales por ejercicio y estima 1RM mediante Epley (peso × [1 + repeticiones / 30]) para series de 1 a 10 repeticiones. Muestra referencias de carga al 60, 65, 70, 75, 80 y 85 % del 1RM estimado. Las cargas son orientativas y deben ajustarse a la técnica, RIR y recuperación. Guarda respaldos periódicos; borrar los datos del navegador puede eliminar el historial.

## Offline
El service worker almacena la aplicación y sus iconos para permitir abrirla sin conexión después de la primera visita correcta por HTTPS.

## Sincronización futura
Supabase Auth, PostgreSQL y políticas RLS no están configurados en esta versión. No agregues claves secretas al HTML público.
