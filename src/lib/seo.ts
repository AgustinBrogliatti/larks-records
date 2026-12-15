import { STORE_CONFIG } from '@/config/store'

export interface SeoOptions {
  title: string
  description: string
  // Ruta pública de la página (sin dominio ni query): define la URL canónica.
  path: string
  image?: string
  type?: 'website' | 'product'
  // Páginas que no deben aparecer en Google (carrito, checkout, agradecimiento).
  noindex?: boolean
  jsonLd?: Record<string, unknown>
}

export function absoluteUrl(path: string): string {
  return `${STORE_CONFIG.siteUrl}${path.startsWith('/') ? path : `/${path}`}`
}

function setMeta(attr: 'name' | 'property', key: string, content: string | null) {
  let el = document.head.querySelector<HTMLMetaElement>(`meta[${attr}="${key}"]`)
  if (content === null) {
    el?.remove()
    return
  }
  if (!el) {
    el = document.createElement('meta')
    el.setAttribute(attr, key)
    document.head.appendChild(el)
  }
  el.setAttribute('content', content)
}

function setCanonical(href: string) {
  let el = document.head.querySelector<HTMLLinkElement>('link[rel="canonical"]')
  if (!el) {
    el = document.createElement('link')
    el.setAttribute('rel', 'canonical')
    document.head.appendChild(el)
  }
  el.setAttribute('href', href)
}

function setJsonLd(data: Record<string, unknown> | undefined) {
  const id = 'seo-jsonld'
  document.getElementById(id)?.remove()
  if (!data) return
  const el = document.createElement('script')
  el.id = id
  el.type = 'application/ld+json'
  el.textContent = JSON.stringify(data)
  document.head.appendChild(el)
}

// Título, descripción, URL canónica, Open Graph (cómo se ve el link al compartirlo) y datos
// estructurados de la página actual.
export function applySeo(options: SeoOptions) {
  const url = absoluteUrl(options.path)
  const image = absoluteUrl(options.image ?? '/icon-512.png')
  document.title = options.title
  setMeta('name', 'description', options.description)
  setMeta('name', 'robots', options.noindex ? 'noindex, nofollow' : 'index, follow, max-image-preview:large')
  setCanonical(url)
  setMeta('property', 'og:site_name', STORE_CONFIG.storeName)
  setMeta('property', 'og:locale', 'es_AR')
  setMeta('property', 'og:type', options.type === 'product' ? 'product' : 'website')
  setMeta('property', 'og:title', options.title)
  setMeta('property', 'og:description', options.description)
  setMeta('property', 'og:url', url)
  setMeta('property', 'og:image', image)
  setMeta('name', 'twitter:card', 'summary_large_image')
  setMeta('name', 'twitter:title', options.title)
  setMeta('name', 'twitter:description', options.description)
  setMeta('name', 'twitter:image', image)
  setJsonLd(options.jsonLd)
}
