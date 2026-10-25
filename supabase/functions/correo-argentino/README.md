# Edge Function `correo-argentino`

Intermediaria entre la web y la API **MiCorreo v1** de Correo Argentino. Las credenciales de
Correo viven como secretos de Supabase: el navegador nunca las ve.

Hace tres cosas: buscar sucursales donde el cliente puede retirar su envío, cotizar el envío, y cargar el envío en MiCorreo cuando un pedido se confirma.

```
POST /functions/v1/correo-argentino
{ "action": "agencies", "provinceCode": "B", "query": "1900" }
→ { "branches": [{ code, name, address, city, postalCode, hours }], "total": 26, "stale": false }
```

- `provinceCode`: letra de provincia de Correo (B = Buenos Aires, C = CABA, X = Córdoba…).
- `query`: código postal de 4 dígitos, o texto (localidad, nombre de sucursal, calle). Devuelve hasta 20.
- Las sucursales se guardan una semana en la tabla `correo_agencies`. Si Correo no responde se usa la lista vieja (`"stale": true`); si tampoco hay lista, responde 502 y el checkout deja escribir la sucursal a mano.
### Cotizar

```
POST /functions/v1/correo-argentino
{ "action": "quote", "postalCode": "4750", "weightGrams": 1000 }
→ { "branch": 7500, "home": 11200 }
```

- Cotiza el servicio Clásico de Correo desde La Plata (CP 1900), en una caja de 35 x 35 x 4 cm, a sucursal y a domicilio.
- El precio vuelve redondeado al $100 más cercano (1.510 queda en 1.500 y 1.580 en 1.600), sin margen. Es el que cobra la web.
- `weightGrams`: entero entre 1 y 25000. La web lo calcula con `getCartWeightGrams()` en `src/services/shipping.ts`.
- Se recuerda una hora por destino y peso. Si falla, la web usa las tarifas fijas de `src/config/store.ts`.

### Cargar el envío en MiCorreo (automático)

Cuando en el Table Editor de Supabase pasás un pedido de `pendiente` a **`confirmado`** (ya verificaste la
transferencia), un webhook de la tabla `orders` llama a esta función, que carga el envío en MiCorreo
(`POST /shipping/import`) con los datos del pedido: destinatario, sucursal o dirección, peso y valor declarado.

- El resultado queda en el mismo pedido: `correo_status` (`importado` o `error`), `correo_imported_at` y
  `correo_error` (el motivo, para cargar ese envío a mano). Si no hay datos en esas columnas, no se intentó.
- **No paga ni genera la etiqueta:** el envío queda cargado en MiCorreo y vos lo pagás e imprimís ahí.
- No se cargan solos: retiros, sucursales escritas a mano (sin código) y pedidos viejos sin los datos nuevos.
  En esos casos `correo_error` explica qué falta (los retiros no dejan marca).
- Se carga una sola vez: `extOrderId` es `LARKS-<id del pedido>`, y si MiCorreo dice que ya existía lo da por cargado.
  Si cambiás el estado a `confirmado` otra vez después de un `error`, vuelve a intentarlo.
- Solo atiende al webhook si trae el header `x-webhook-secret` igual al secreto `WEBHOOK_SECRET`.

Configuración (una sola vez):

1. Correr [`migration_015_correo_import_fields.sql`](../../migration_015_correo_import_fields.sql).
2. Elegir una clave larga cualquiera y cargarla como secreto (la misma que va en el webhook):
   ```bash
   supabase secrets set WEBHOOK_SECRET=<la clave que elijas>
   ```
3. Volver a desplegar la función (`supabase functions deploy correo-argentino`).
4. En Supabase, Database > Webhooks > Create a new hook:
   - Name: `correo-import`. Table: `orders`. Events: solo **Update**.
   - Type: **Supabase Edge Functions**, function `correo-argentino`, method `POST`.
   - HTTP Headers: agregar `x-webhook-secret` con la misma clave del paso 2.

Para probar sin tocar tu cuenta real, se puede apuntar la función al ambiente de test de Correo con dos secretos
temporales (`CORREO_API_BASE_URL=https://apitest.correoargentino.com.ar/micorreo/v1` y
`CORREO_CUSTOMER_ID=0005006144`) y, al terminar, quitarlos: `supabase secrets unset CORREO_API_BASE_URL CORREO_CUSTOMER_ID`.

Con tu número de cliente real en `CA_CUSTOMER_ID` (o `CORREO_CUSTOMER_ID`, que tiene prioridad) la función se
saltea el paso de validar tu cuenta de MiCorreo: una llamada menos, que a veces falla.

### Notas

- MiCorreo falla de forma intermitente: cada llamada se reintenta hasta 3 veces.

## Archivos

- `index.ts`: entrada de Deno (CORS, caché en Supabase, lee los secretos).
- `handler.ts`: cliente de MiCorreo y manejador. No usa APIs de Deno, así que se prueba con node.
- `shipments.ts`: arma el envío para MiCorreo a partir de un pedido y decide qué se puede cargar solo.
- `agencies.ts`: normaliza sucursales, resume horarios y busca.

## Desplegar (lo hacés vos, una sola vez)

1. Correr [`migration_014_correo_branches.sql`](../../migration_014_correo_branches.sql) en el SQL Editor de Supabase.
2. Instalar la CLI de Supabase y entrar a tu cuenta:
   ```bash
   brew install supabase/tap/supabase
   supabase login
   supabase link --project-ref <ref de tu proyecto>
   ```
   El `ref` está en Supabase, Settings > General, o en la URL del proyecto (`https://<ref>.supabase.co`).
3. Cargar los secretos desde tu archivo local (no pasan por el chat ni por git):
   ```bash
   supabase secrets set --env-file .env.correo
   ```
   La función usa `CA_USER`, `CA_PASSWORD`, `CA_MICORREO_EMAIL` y `CA_MICORREO_PASSWORD`.
   `CA_BASE_URL` de ese archivo (si lo tenés) es del ambiente de **test** y la función lo ignora: va
   a producción. `CA_CUSTOMER_ID` tiene que ser tu número de cliente **real** de MiCorreo (con el de test,
   las llamadas a producción fallan); si no lo ponés, la función lo obtiene validando tu cuenta.
4. Desplegar:
   ```bash
   supabase functions deploy correo-argentino
   ```

Si se cambian las credenciales de Correo, se repite el paso 3. No hace falta volver a desplegar.
