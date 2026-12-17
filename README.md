# Registro Gym

Web app para planificar los entrenos que manda la entrenadora y apuntar cada serie. Funciona en el iPhone y en el Mac, y los datos se sincronizan entre los dos. Todo con planes gratuitos.

- **App**: un solo `index.html` (JavaScript sin dependencias), publicado en GitHub Pages.
- **Datos**: Supabase, en el **mismo proyecto que Mis gastos** (tablas `gym_plans` y `gym_sessions`). Sin login.
- **Sin conexión**: la app abre y guarda en el dispositivo; sube los cambios cuando vuelve la conexión.
- El workflow de Mis gastos ya mantiene activo el proyecto de Supabase; aquí no hace falta otro.

> ⚠️ Sin login, cualquiera que tenga la URL de la app puede ver y cambiar los datos. Haz de vez en cuando *Exportar datos* como copia de seguridad.

## Puesta en marcha (una vez, unos 5 minutos)

### 1. Supabase
1. Abre el proyecto de **Mis gastos** en https://supabase.com.
2. **SQL Editor → New query**, pega el contenido de `supabase/schema.sql` y pulsa **Run**.

La URL y la clave pública ya están en `config.js`.

### 2. GitHub Pages
1. Crea en GitHub un repositorio **público** llamado `registro-gym` (Pages es gratis en repos públicos) y sube **todos** los archivos de esta carpeta: **Add file → Upload files**.
2. **Settings → Pages → Source: Deploy from a branch**, rama `main`, carpeta `/ (root)` → **Save**.
3. En 1–2 minutos estará en `https://sracacias.github.io/registro-gym/`.

### 3. Instalar y pasar los datos
- **iPhone**: abre la URL en Safari → **Compartir → Añadir a pantalla de inicio**.
- **Mac**: Safari → **Archivo → Añadir al Dock**.
- En la app de Claude: **Exportar datos → Descargar archivo** (o *Copiar texto*). En la app nueva: **Importar datos** y elige el archivo o pega el texto. Puedes importar más de una vez: no duplica nada.

## Cambiar algo
Edita el archivo en GitHub (botón ✏️) y guarda: GitHub Pages la vuelve a publicar sola. Si cambias `index.html` y no ves el cambio en el móvil, cierra y abre la app una vez.

## Modo local
Si `config.js` está vacío, la app funciona sin Supabase y guarda los datos solo en ese navegador.
