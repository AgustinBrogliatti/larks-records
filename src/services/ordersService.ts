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
}

interface OrderShipping {
  method: string
  label: string
  cost: number
}

interface OrderItemInput {
  recordId: number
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
