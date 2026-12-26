# HYROX TRACKER · V2.15

Aplicación web móvil instalable (PWA) para registrar sesiones HYROX, gimnasio, cargas, series, repeticiones, tiempos, kilómetros, medidas corporales y récords personales.

## Novedades V2.15 · Plan Brasil

- **Nueva pestaña Comida:** tres menús (A, B, C) que rotan, con todos los alimentos pesados en cocido, calorías y macros calculados, equivalencias, lista de compras semanal y reglas. Sin pescado salvo lomitos de atún al agua (solo 2 veces por semana).
- **Plan Brasil en Inicio:** cuenta regresiva, fase de la semana (base, revisión, descarga, cierre, últimos días) y 5 hábitos diarios. La fecha del viaje se edita en la pestaña Comida.
- **Rutina:** nuevos bloques de core de definición (lunes y viernes por la tarde, miércoles por la mañana) y caminata larga el domingo.

## Novedades V2.14

- **Cronómetro de descanso por ejercicio:** cada ejercicio tiene ⏱ con − / + (pasos de 15 s) para regular su descanso; se guarda en el dispositivo. Al tocarlo suena y vibra al terminar.
- La app ya no se queda vacía si hay un registro guardado dañado: los ignora y, si falla una pantalla, muestra el error con botón de respaldo.

## Novedades V2.12

- Nuevo diseño: paleta grafito, latón y salvia, tipografía serif en títulos, íconos de navegación coherentes y animaciones sobrias (respetan *reducir movimiento*).
- Rutinas rehechas para el equipo disponible: press banca, barra olímpica, mancuernas, discos hasta 120 kg, banco abdominal, trotadora y cuerda.
- **Mañana (en ayunas):** sesiones Hyrox de intensidad moderada (RPE 4–7).
- **Tarde (intensa):** fuerza pesada con superseries y finisher metabólico para quemar grasa conservando músculo.
- **Marcas base** editables (peso muerto, sentadilla, press militar, press banca) en la pestaña PR; de ahí salen las cargas sugeridas.
- Cada ejercicio muestra tu última carga registrada y un botón **Registrar** que precarga el formulario.
- Imágenes: cada ejercicio usa solo la foto que realmente lo muestra; el resto usa un pictograma. Se retiró la foto de remo en polea.
- Gráficas nítidas en pantallas retina, con ejes y área.

## Instalar en iPhone

Abre la URL de GitHub Pages en Safari → Compartir → **Añadir a pantalla de inicio**. Se abre a pantalla completa como una app y funciona sin conexión.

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
