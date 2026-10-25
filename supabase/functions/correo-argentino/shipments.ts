// Arma el envío que se carga en MiCorreo (POST /shipping/import) a partir de un pedido de la tabla
// `orders`. Lógica pura, sin red, para probarla con node.

// Caja de vinilo estándar (cm). La usan la cotización y la carga del envío.
export const PACKAGE_CM = { height: 4, width: 35, length: 35 }

// Fila de `orders` con lo que necesita MiCorreo (nombres de columna de Supabase).
export interface OrderRow {
  id: number
  status: string
  customer_name: string | null
  customer_phone: string | null
  customer_email: string | null
  shipping_method: string | null
  subtotal: number | string | null
  weight_grams: number | null
  province_code: string | null
  postal_code: string | null
  locality: string | null
  street_name: string | null
  street_number: string | null
  street_floor: string | null
  street_apartment: string | null
  branch_code: string | null
  correo_status?: string | null
}

export interface ImportPayload {
  customerId: string
  extOrderId: string
  orderNumber: string
  sender: Record<string, null>
  recipient: { name: string; phone: string; cellPhone: string; email: string }
  shipping: {
    deliveryType: 'D' | 'S'
    agency: string | null
    address: {
      streetName: string
      streetNumber: string
      floor: string
      apartment: string
      city: string
      provinceCode: string
      postalCode: string
    }
    weight: number
    declaredValue: number
    height: number
    length: number
    width: number
  }
}

export type BuildResult =
  | { kind: 'ok'; payload: ImportPayload }
  // No es un envío por Correo (retiro): no hay nada que cargar.
  | { kind: 'skip'; reason: string }
  // Es un envío por Correo pero falta algún dato: se carga a mano.
  | { kind: 'invalid'; reason: string }

const text = (value: string | null | undefined) => (value ?? '').trim()
const postalDigits = (postalCode: string | null) => text(postalCode).match(/\d{4}/)?.[0] ?? ''

export function buildImportPayload(order: OrderRow, customerId: string): BuildResult {
  const method = order.shipping_method
  if (method !== 'branch' && method !== 'home') {
    return { kind: 'skip', reason: 'El pedido es de retiro, no lleva envío por Correo' }
  }

  const missing: string[] = []
  const name = text(order.customer_name)
  const email = text(order.customer_email)
  // MiCorreo espera el teléfono solo con dígitos (característica + número, sin espacios ni guiones).
  const phone = text(order.customer_phone).replace(/\D/g, '')
  const weight = order.weight_grams
  const subtotal = Number(order.subtotal)
  const provinceCode = text(order.province_code)
  const postalCode = postalDigits(order.postal_code)
  const branchCode = text(order.branch_code)

  if (!name) missing.push('nombre')
  if (!email) missing.push('email')
  if (!weight || weight < 1) missing.push('peso')
  if (!Number.isFinite(subtotal) || subtotal <= 0) missing.push('valor declarado')

  if (method === 'branch') {
    if (!branchCode) missing.push('código de sucursal (se escribió a mano)')
  } else {
    if (!text(order.street_name)) missing.push('calle')
    if (!text(order.street_number)) missing.push('número')
    if (!text(order.locality)) missing.push('localidad')
    if (!provinceCode) missing.push('provincia')
    if (!postalCode) missing.push('código postal')
  }

  if (missing.length > 0) {
    return { kind: 'invalid', reason: `Faltan datos para cargar el envío: ${missing.join(', ')}` }
  }

  return {
    kind: 'ok',
    payload: {
      customerId,
      extOrderId: `LARKS-${order.id}`,
      orderNumber: String(order.id),
      // Sin datos de remitente MiCorreo usa los de tu cuenta.
      sender: { name: null, phone: null, cellPhone: null, email: null },
      recipient: { name, phone, cellPhone: phone, email },
      shipping: {
        deliveryType: method === 'branch' ? 'S' : 'D',
        agency: method === 'branch' ? branchCode : null,
        address: {
          streetName: text(order.street_name),
          streetNumber: text(order.street_number),
          // MiCorreo trunca piso y departamento a 3 caracteres.
          floor: text(order.street_floor).slice(0, 3),
          apartment: text(order.street_apartment).slice(0, 3),
          city: text(order.locality),
          provinceCode,
          postalCode,
        },
        weight: weight as number,
        declaredValue: Math.round(subtotal * 100) / 100,
        height: PACKAGE_CM.height,
        length: PACKAGE_CM.length,
        width: PACKAGE_CM.width,
      },
    },
  }
}
