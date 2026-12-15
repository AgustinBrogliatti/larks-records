// Título y descripción de las páginas fijas del sitio. Los usan el router (al navegar) y el
// script de prerender (para escribirlos en el HTML estático que lee Google).
export type PageSeo = {
  title: string
  description?: string
  // Páginas que no deben aparecer en Google.
  noindex?: boolean
}

export const PAGE_SEO: Record<string, PageSeo> = {
  '/': {
    title: 'Larks Records | Disquería virtual de vinilos en La Plata',
    description:
      'Disquería virtual de La Plata especializada en krautrock, post-rock, electrónica, post-punk, indie y experimental. Vinilos nuevos y usados, envíos a todo el país y entregas en CABA.',
  },
  '/catalogo': {
    title: 'Catálogo de vinilos nuevos y usados | Larks Records',
    description:
      'Todo el stock de Larks Records: vinilos de krautrock, post-rock, electrónica, post-punk, indie, ambient y más. Nuevos y usados, con envíos a todo el país.',
  },
  '/a-pedido': {
    title: 'Vinilos a pedido: encargá el disco que buscás | Larks Records',
    description:
      'Catálogo de discos importados a pedido. Elegí el vinilo, consultá disponibilidad y reservalo con una seña. Larks Records, La Plata.',
  },
  '/stickers': {
    title: 'Stickers de bandas y discos | Larks Records',
    description: 'Stickers de bandas y discos de Larks Records. Llevate uno gratis con la compra de vinilos.',
  },
  '/cotizar-envio': {
    title: 'Cotizar envío por Correo Argentino | Larks Records',
    description:
      'Cotizá el costo de envío de tus vinilos a todo el país por Correo Argentino, a sucursal o a domicilio.',
  },
  '/carrito': { title: 'Carrito | Larks Records', noindex: true },
  '/checkout': { title: 'Finalizar compra | Larks Records', noindex: true },
  '/gracias': { title: 'Gracias por tu compra | Larks Records', noindex: true },
}
