import { supabase } from '@/lib/supabaseClient'

interface OrderCustomer {
  name: string
  phone: string
  email: string
  street?: string
  locality?: string
  province?: string
  postalCode?: string
  branchName?: string
  branchCode?: string
  // Datos separados para cargar el envío en MiCorreo (los pedidos con retiro no los llevan).
  provinceCode?: string
  streetName?: string
  streetNumber?: string
  streetFloor?: string
  streetApartment?: string
}

interface OrderShipping {
  method: string
  label: string
  cost: number
  weightGrams: number
}

interface OrderItemInput {
  // null para los stickers: no son un disco del catálogo, no se reservan.
  recordId: number | null
  // Solo stickers: la base descuenta su stock al crear el pedido (tabla stickers).
  stickerSlug?: string
  artist: string
  album: string
  unitPrice: number
  quantity: number
}

// Guarda el pedido en el registro de ventas (ver create_order() en Supabase).
// Devuelve el id del pedido creado.
export async function createOrder(
  customer: OrderCustomer,
  shipping: OrderShipping,
  items: OrderItemInput[],
): Promise<number> {
  const { data, error } = await supabase.rpc('create_order', {
    p_customer: customer,
    p_shipping: shipping,
    p_items: items,
  })
  if (error) throw new Error(error.message)
  return data as number
}
