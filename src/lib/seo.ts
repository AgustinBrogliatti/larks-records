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

export interface SeoMeta {
  attr: 'name' | 'property'
  key: string
  content: string
}

export interface SeoTags {
  title: string
  metas: SeoMeta[]
  canonical: string
  jsonLd?: Record<string, unknown>
}

export const JSON_LD_ID = 'seo-jsonld'

export function absoluteUrl(path: string): string {
  return `${STORE_CONFIG.siteUrl}${path.startsWith('/') ? path : `/${path}`}`
}

// Todo lo que va en el <head> de una página, como datos. Lo usan dos lados:
// el navegador (applySeo, al navegar) y el script de prerender (scripts/prerender.mjs,
// que lo escribe en el HTML estático para Google y para WhatsApp/Instagram).
export function buildSeoTags(options: SeoOptions): SeoTags {
  const url = absoluteUrl(options.path)
  const image = absoluteUrl(options.image ?? '/icon-512.png')
  const robots = options.noindex ? 'noindex, nofollow' : 'index, follow, max-image-preview:large'
  return {
    title: options.title,
    canonical: url,
    jsonLd: options.jsonLd,
    metas: [
      { attr: 'name', key: 'description', content: options.description },
      { attr: 'name', key: 'robots', content: robots },
      { attr: 'property', key: 'og:site_name', content: STORE_CONFIG.storeName },
      { attr: 'property', key: 'og:locale', content: 'es_AR' },
      { attr: 'property', key: 'og:type', content: options.type === 'product' ? 'product' : 'website' },
      { attr: 'property', key: 'og:title', content: options.title },
      { attr: 'property', key: 'og:description', content: options.description },
      { attr: 'property', key: 'og:url', content: url },
      { attr: 'property', key: 'og:image', content: image },
      { attr: 'name', key: 'twitter:card', content: 'summary_large_image' },
      { attr: 'name', key: 'twitter:title', content: options.title },
      { attr: 'name', key: 'twitter:description', content: options.description },
      { attr: 'name', key: 'twitter:image', content: image },
    ],
  }
}

function setMeta(meta: SeoMeta) {
  let el = document.head.querySelector<HTMLMetaElement>(`meta[${meta.attr}="${meta.key}"]`)
  if (!el) {
    el = document.createElement('meta')
    el.setAttribute(meta.attr, meta.key)
    document.head.appendChild(el)
  }
  el.setAttribute('content', meta.content)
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
  document.getElementById(JSON_LD_ID)?.remove()
  if (!data) return
  const el = document.createElement('script')
  el.id = JSON_LD_ID
  el.type = 'application/ld+json'
  el.textContent = JSON.stringify(data)
  document.head.appendChild(el)
}

// Aplica los datos del <head> en el navegador cuando se navega dentro del sitio.
export function applySeo(options: SeoOptions) {
  const tags = buildSeoTags(options)
  document.title = tags.title
  tags.metas.forEach(setMeta)
  setCanonical(tags.canonical)
  setJsonLd(tags.jsonLd)
}
