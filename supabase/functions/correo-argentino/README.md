# Edge Function `correo-argentino`

Intermediaria entre la web y la API **MiCorreo v1** de Correo Argentino. Las credenciales de
Correo viven como secretos de Supabase: el navegador nunca las ve.

Hace dos cosas: buscar sucursales donde el cliente puede retirar su envío, y cotizar el envío.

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
- El precio vuelve redondeado hacia arriba a los $100, sin margen. Es el que cobra la web.
- `weightGrams`: entero entre 1 y 25000. La web lo calcula con `getCartWeightGrams()` en `src/services/shipping.ts`.
- Se recuerda una hora por destino y peso. Si falla, la web usa las tarifas fijas de `src/config/store.ts`.

### Notas

- MiCorreo falla de forma intermitente: cada llamada se reintenta hasta 3 veces.

## Archivos

- `index.ts`: entrada de Deno (CORS, caché en Supabase, lee los secretos).
- `handler.ts`: cliente de MiCorreo y manejador. No usa APIs de Deno, así que se prueba con node.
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
   `CA_BASE_URL` y `CA_CUSTOMER_ID` de ese archivo son del ambiente de **test** y la función los
   ignora: va a producción y obtiene el `customerId` de tu cuenta real de MiCorreo.
4. Desplegar:
   ```bash
   supabase functions deploy correo-argentino
   ```

Si se cambian las credenciales de Correo, se repite el paso 3. No hace falta volver a desplegar.
