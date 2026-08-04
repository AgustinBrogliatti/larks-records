# Migración a Supabase — pasos

## 1. Crear la cuenta y el proyecto (esto lo hacés vos)

1. Andá a [supabase.com](https://supabase.com) y creá una cuenta gratis (podés entrar con GitHub o email).
2. Creá un proyecto nuevo:
   - Nombre: `larks-records` (o el que quieras).
   - Database password: elegí una y guardala en un lugar seguro (no hace falta para lo que sigue, pero Supabase la pide).
   - Región: la más cercana a Argentina que tengas disponible (ej. South America / São Paulo si aparece).
3. Esperá a que el proyecto termine de aprovisionarse (1-2 minutos).

## 2. Cargar el esquema y los datos

Con el proyecto abierto, andá a **SQL Editor** (en el menú de la izquierda) y corré, en este orden, pegando cada archivo completo y apretando "Run":

1. [`schema.sql`](./schema.sql) — crea la tabla `records` con los mismos campos que ya usa la web.
2. [`seed.sql`](./seed.sql) — carga el catálogo real que hoy está en `src/data/records.json` (se regenera con `node supabase/generate-seed.js > supabase/seed.sql` si el JSON cambia antes de migrar).
3. [`storage.sql`](./storage.sql) — crea un bucket público `record-images` para cuando subas fotos nuevas (no es necesario para los discos actuales, esos ya están en `public/records/`).

Después podés ir a **Table Editor > records** y vas a ver el catálogo cargado — ahí es donde vas a editar precios, stock, agregar discos nuevos, etc. una vez que la web ya esté leyendo de acá.

## 3. Pasarme las credenciales

Andá a **Settings > API** y pasame estos dos valores (no son secretos sensibles, son las claves públicas pensadas para usarse en el frontend):

- **Project URL** (algo como `https://xxxxx.supabase.co`)
- **anon public key** (una clave larga, empieza con `eyJ...`)

**Importante:** no me pases la `service_role key` (esa sí es secreta, nunca debe estar en el código del frontend).

Con esos dos datos, actualizo `src/services/recordsService.ts` para que la web lea el catálogo desde Supabase en vez del JSON local, y probamos que todo siga funcionando igual (filtros, búsqueda, fichas, carrito).

## 4. Cómo actualizar el catálogo de acá en adelante

La web ya lee en vivo desde la tabla `records` de Supabase — `src/data/records.json` **no se usa más en producción**, solo queda como herramienta para armar cargas masivas (ver abajo).

**Cambios chicos** (precio, stock, marcar vendido, agregar un disco suelto con su foto ya subida a Storage): editá directo en **Table Editor > records** en Supabase. Es inmediato, no hace falta redeploy ni tocar este repo.

**Cargas masivas** (agregar muchos discos nuevos de una — por ejemplo la lista en [`pending-catalog.md`](./pending-catalog.md) cuando tengan fotos):

1. Editá `src/data/records.json` agregando los discos nuevos (y copiá sus fotos a `public/records/<slug>/`, igual que los que ya están).
2. Regenerá el seed:
   ```bash
   node supabase/generate-seed.js > supabase/seed.sql
   ```
3. **Importante:** `seed.sql` siempre se genera completo (los 21+ discos, no solo los nuevos). Si lo pegás tal cual en el SQL Editor vas a duplicar todo lo que ya está cargado. Para que ande bien tenés dos opciones:
   - **Reemplazar todo** (perdés cualquier edición que hayas hecho a mano en el Table Editor mientras tanto): corré primero `truncate table records restart identity;` y después pegás `seed.sql` completo.
   - **Sumar solo lo nuevo** (recomendado si venís editando en el Table Editor): pedime que te arme el `INSERT` solo con las filas nuevas, o copiá a mano del `seed.sql` regenerado únicamente las líneas de los discos que todavía no existen en la tabla.

Si vas mezclando Table Editor para el día a día y `records.json` para cargas grandes ocasionales, tené en cuenta que **van a desincronizarse** — eso está bien, `records.json` no necesita reflejar el estado real de la tabla en todo momento, es solo un punto de partida para armar altas masivas.
