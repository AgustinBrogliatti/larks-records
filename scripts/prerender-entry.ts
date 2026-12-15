// Punto de entrada que usa scripts/prerender.mjs: junta, en un solo bundle de Node, la misma
// lógica de SEO que corre en el navegador (títulos, descripciones, JSON-LD, slugs).
export { buildSeoTags, absoluteUrl, JSON_LD_ID } from '../src/lib/seo'
export { getRecordPath, getRecordSlug } from '../src/lib/slug'
export { getRecordSeoTitle, getRecordSeoDescription, getRecordJsonLd } from '../src/lib/recordSeo'
export { isSoldOut } from '../src/types/record'
export { STORE_CONFIG } from '../src/config/store'
