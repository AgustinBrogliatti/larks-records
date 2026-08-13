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

1. Editá `src/data/records.json` (agregando discos nuevos, o corrigiendo datos de los que ya están — copiá las fotos nuevas a `public/records/<slug>/` si hace falta).
2. Regenerá el seed:
   ```bash
   node supabase/generate-seed.js > supabase/seed.sql
   ```
3. Pegá `seed.sql` completo en el SQL Editor y corré. Es un **upsert** (matchea por artista + álbum): si la fila ya existe la actualiza en el lugar sin tocar su `id` ni sus reservas/ventas asociadas; si no existe, la crea. Podés correrlo las veces que quieras, sobre catálogo cargado o vacío — nunca hace falta truncar la tabla (de hecho, ya no se puede: `order_items` la referencia por FK, y truncar rompería el registro de ventas).

Si vas mezclando Table Editor para el día a día y `records.json` para cargas grandes ocasionales, tené en cuenta que **van a desincronizarse** — eso está bien, `records.json` no necesita reflejar el estado real de la tabla en todo momento, es solo un punto de partida para armar altas masivas. Ojo con un caso: si corregís un disco a mano en el Table Editor y *después* corrés un `seed.sql` desactualizado (que todavía tiene los datos viejos de ese disco), el upsert va a pisar tu edición manual con los datos viejos del JSON.

## 5. Migraciones de esquema (cuando se agregan campos nuevos)

Cuando el catálogo suma un campo nuevo (como pasó con subgénero, cantidad de vinilos y grado de estado), hay un archivo `migration_00N_<nombre>.sql` en esta carpeta. A diferencia de `schema.sql` (que es para un proyecto nuevo), estos migration scripts son **seguros de correr sobre tu tabla existente** — solo agregan columnas, no borran nada. Corré el que corresponda en el SQL Editor, y después regenerá y volvé a cargar `seed.sql` como en el punto 4 para que los datos existentes también tengan el campo nuevo completo.

Migraciones aplicadas hasta ahora:
- [`migration_002_subgenres.sql`](./migration_002_subgenres.sql) — agrega `condition_grade`, `subgenres` y `disc_count`.
- [`migration_003_reservations.sql`](./migration_003_reservations.sql) — agrega `reserved_until` y la función `reserve_records()` (reserva todo o nada, para varios discos a la vez) para la reserva temporal en el checkout.
- [`migration_004_orders.sql`](./migration_004_orders.sql) — crea las tablas `orders` y `order_items` (registro de ventas, sin lectura pública) y la función `create_order()` que usa el checkout para guardar cada pedido. **Todavía no corrida.**
- [`migration_005_upsert_catalog.sql`](./migration_005_upsert_catalog.sql) — agrega una unique constraint en `(artist, album)`, necesaria para que `seed.sql` pueda hacer upsert en vez de truncate + insert (ver punto 4). **Corré esta antes de volver a pegar un `seed.sql` regenerado.** Si tira error de duplicados, corré antes [`fix_duplicate_records.sql`](./fix_duplicate_records.sql) (limpia copias repetidas de una misma edición anterior, sin tocar el registro de ventas).
- [`migration_006_order_status_automation.sql`](./migration_006_order_status_automation.sql) — agrega un trigger que, al cambiar `orders.status`, actualiza solo los discos de ese pedido en `records` (ver punto 6).
- [`migration_007_extend_reservation_24h.sql`](./migration_007_extend_reservation_24h.sql) — extiende la reserva temporal del checkout de 2hs a 24hs (más realista para una transferencia bancaria real). **Todavía no corrida.**
- [`migration_008_add_street.sql`](./migration_008_add_street.sql) — agrega `street` (calle, altura, piso, depto) a `orders`, que faltaba para poder entregar los envíos a domicilio. **Todavía no corrida.**
- [`migration_009_profit_tracking.sql`](./migration_009_profit_tracking.sql) — agrega la tabla `record_costs` y las vistas `sales_profit` / `sales_summary` para calcular ganancia (ver punto 7). **Todavía no corrida.**
- [`migration_010_coming_soon.sql`](./migration_010_coming_soon.sql) — agrega `coming_soon` a `records`, para discos que ya conseguiste y están en camino pero todavía no se pueden comprar (ver punto 8).

## 6. Ver el registro de ventas

Cada vez que alguien termina el checkout, además de abrirse WhatsApp con el comprobante, queda guardado un pedido en **Table Editor > orders** (datos del pedido, envío, total) con sus discos en **order_items**. Estas tablas no tienen lectura pública — solo las ves vos, logueado en tu cuenta de Supabase.

`orders.status` arranca siempre en `pendiente`. Cuando confirmás el pago por WhatsApp, marcá el pedido como `confirmado` editando esa celda en el Table Editor — un trigger (`migration_006_order_status_automation.sql`) actualiza automáticamente los discos de ese pedido en `records`:

- **`confirmado`** → resta la cantidad vendida al `stock` de cada disco y limpia `reserved_until` (pasa de "Reservado" a "Vendido" en la web, o vuelve a haber stock si tenías más de una unidad).
- **`cancelado`** → solo limpia `reserved_until`, sin tocar `stock` — el disco vuelve a estar disponible para la venta porque nunca se llegó a concretar.
- **`pendiente`** → no dispara nada, es el estado inicial mientras esperás el comprobante.

## 7. Ver la ganancia de las ventas

El costo de cada disco vive en **Table Editor > record_costs** — una tabla aparte de `records`, sin lectura pública (nunca se expone a la web, ni siquiera indirectamente). Para cargar el costo de un disco: agregá una fila con `record_id` (el id del disco en `records`, lo ves en esa misma tabla) y `cost`.

Con eso cargado, dos vistas ya calculadas te esperan en **Table Editor**:

- **`sales_profit`** — el detalle, un renglón por disco vendido (solo pedidos `confirmado`): precio de venta, costo y ganancia de ese ítem puntual.
- **`sales_summary`** — el resumen: cantidad de pedidos confirmados, facturación total, ganancia total, y `items_missing_cost` (cuántos ítems vendidos todavía no tienen costo cargado — esos no suman a la ganancia hasta que lo completes).

No hace falta que cargues el costo antes de vender — podés hacerlo después, incluso para ventas ya confirmadas: `sales_profit` recalcula sola apenas complete el `record_costs` correspondiente. Para ventas nuevas, el costo queda "fotografiado" en el momento de la venta (por si más adelante corregís el costo de ese disco en el catálogo, no te cambia retroactivamente la ganancia ya calculada).

No hace falta tocar `records` a mano en ningún caso — alcanza con cambiar el estado del pedido. Un detalle: si confirmás un pedido y después le cambiás el estado de nuevo (a mano, por error), al volver a marcarlo `confirmado` se resta el stock una segunda vez. En el uso normal (marcás `confirmado` una sola vez, cuando llega la transferencia) esto no pasa.

## 8. Discos "próximo ingreso"

Para un disco que ya conseguiste y está en camino, pero todavía no querés vender directo (por ejemplo, mientras confirmás que llega bien): marcá `coming_soon = true` en **Table Editor > records**. En la web aparece con el badge "Próximo ingreso" y, en vez de poder agregarse al carrito, muestra un botón "Reservar por WhatsApp".

Es parecido a `pre_order` ("a pedido") pero con una diferencia clave: `pre_order` es para discos que ni siquiera tenés todavía (hay que encargarlos), mientras que `coming_soon` es para discos que ya compraste y solo estás esperando que lleguen. Cuando el disco efectivamente llega, editá esa fila y poné `coming_soon = false` — vuelve a ser un disco normal, comprable desde el carrito.
