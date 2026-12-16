// Se corre después de `vite build`. Baja el catálogo de Supabase y escribe, dentro de dist/:
//   - un HTML estático por disco (dist/discos/<slug>.html) con título, descripción, canonical,
//     Open Graph y JSON-LD ya escritos, más el contenido básico del disco;
//   - HTML estático para el catálogo, a pedido, stickers y cotizar envío, con links a todos los discos
//     (así Google y los demás robots descubren cada ficha sin ejecutar JavaScript);
//   - sitemap.xml;
//   - meta-feed.csv: feed de productos para el catálogo de Meta (anuncios de colección de Instagram/Facebook).
// Se escriben como "<ruta>.html" y no como carpeta/index.html para que Cloudflare las sirva en
// /discos/<slug> sin redirigir a la barra final (el canonical no lleva barra).
// Si algo falla (por ejemplo Supabase no responde) el build NO se corta: queda el sitio SPA de siempre.
import { build } from 'esbuild'
import { loadEnv } from 'vite'
import { mkdir, readFile, writeFile } from 'node:fs/promises'
import { existsSync } from 'node:fs'
import { dirname, join, resolve } from 'node:path'
import { pathToFileURL } from 'node:url'

const root = resolve(import.meta.dirname, '..')
const dist = join(root, 'dist')

const esc = (value) =>
  String(value ?? '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')

async function loadSeoModule() {
  const outfile = join(root, 'node_modules/.tmp/prerender-entry.mjs')
  await build({
    entryPoints: [join(root, 'scripts/prerender-entry.ts')],
    outfile,
    bundle: true,
    platform: 'node',
    format: 'esm',
    alias: { '@': join(root, 'src') },
    logLevel: 'silent',
  })
  return import(`${pathToFileURL(outfile).href}?t=${Date.now()}`)
}

async function fetchRecords() {
  const env = { ...loadEnv('production', root, 'VITE_'), ...process.env }
  const url = env.VITE_SUPABASE_URL
  const key = env.VITE_SUPABASE_ANON_KEY
  if (!url || !key) throw new Error('faltan VITE_SUPABASE_URL / VITE_SUPABASE_ANON_KEY')
  const columns =
    'id,artist,album,price,original_price,condition,condition_grade,genre,subgenres,year,description,images,disc_count,stock,pre_order,coming_soon,edition_details,created_at'
  const res = await fetch(`${url}/rest/v1/records?select=${columns}&limit=5000`, {
    headers: { apikey: key, Authorization: `Bearer ${key}` },
  })
  if (!res.ok) throw new Error(`Supabase respondió ${res.status}`)
  const rows = await res.json()
  return rows.map((row) => ({
    id: row.id,
    artist: row.artist,
    album: row.album,
    price: row.price,
    originalPrice: row.original_price ?? undefined,
    condition: row.condition,
    conditionGrade: row.condition_grade ?? undefined,
    genre: row.genre,
    subgenres: row.subgenres ?? undefined,
    year: row.year,
    description: row.description ?? '',
    images: row.images ?? [],
    discCount: row.disc_count ?? undefined,
    stock: row.stock,
    preOrder: row.pre_order,
    comingSoon: row.coming_soon,
    editionDetails: row.edition_details ?? undefined,
    createdAt: row.created_at,
  }))
}

// Arma el HTML de una página a partir del index.html que dejó Vite: le saca el título y los meta
// genéricos, le escribe los de la página y pone contenido real dentro de #app (Vue lo reemplaza al arrancar).
function renderPage(template, seo, bodyHtml, { buildSeoTags, JSON_LD_ID }) {
  const tags = buildSeoTags(seo)
  const head = [
    `<title>${esc(tags.title)}</title>`,
    ...tags.metas.map((m) => `<meta ${m.attr}="${esc(m.key)}" content="${esc(m.content)}" />`),
    `<link rel="canonical" href="${esc(tags.canonical)}" />`,
    tags.jsonLd
      ? `<script id="${JSON_LD_ID}" type="application/ld+json">${JSON.stringify(tags.jsonLd).replace(/</g, '\\u003c')}</script>`
      : '',
  ]
    .filter(Boolean)
    .join('\n    ')
  let html = template
    .replace(/<title>[\s\S]*?<\/title>\s*/i, '')
    .replace(/<meta\s+name="description"[\s\S]*?\/>\s*/i, '')
    .replace(/<meta\s+property="og:[a-z_:]+"[^>]*\/>\s*/gi, '')
  html = html.replace('</head>', `    ${head}\n  </head>`)
  return html.replace('<div id="app"></div>', `<div id="app">${bodyHtml}</div>`)
}

function recordBody(record, { absoluteUrl, getRecordPath, getRecordSeoTitle, isSoldOut }) {
  const image = record.images[0]
  const price = isSoldOut(record) ? 'Agotado' : `$ ${record.price.toLocaleString('es-AR')}`
  return `<main style="max-width:56rem;margin:0 auto;padding:2rem 1.5rem;font-family:system-ui,sans-serif">
<nav><a href="/">Larks Records</a> · <a href="/catalogo">Catálogo</a></nav>
<article>
<h1>${esc(getRecordSeoTitle(record).replace(/ \| .*$/, ''))}</h1>
${image ? `<img src="${esc(absoluteUrl(image))}" alt="${esc(`${record.artist} - ${record.album}`)}" width="480" height="480" />` : ''}
<p>${esc(record.condition)}${record.conditionGrade ? ` · ${esc(record.conditionGrade)}` : ''} · ${esc(record.genre)}${record.year ? ` · ${esc(record.year)}` : ''}</p>
<p>${esc(price)}</p>
${record.description ? `<p>${esc(record.description)}</p>` : ''}
<p><a href="${esc(getRecordPath(record))}">${esc(record.artist)} – ${esc(record.album)}</a></p>
</article>
</main>`
}

function listBody(heading, intro, records, { getRecordPath, isSoldOut }) {
  const sorted = [...records].sort((a, b) => Number(isSoldOut(a)) - Number(isSoldOut(b)))
  const items = sorted
    .map((r) => `<li><a href="${esc(getRecordPath(r))}">${esc(r.artist)} – ${esc(r.album)}</a></li>`)
    .join('\n')
  return `<main style="max-width:56rem;margin:0 auto;padding:2rem 1.5rem;font-family:system-ui,sans-serif">
<nav><a href="/">Larks Records</a> · <a href="/catalogo">Catálogo</a> · <a href="/a-pedido">A pedido</a> · <a href="/stickers">Stickers</a> · <a href="/cotizar-envio">Cotizar envío</a></nav>
<h1>${esc(heading)}</h1>
<p>${esc(intro)}</p>
${items ? `<ul>\n${items}\n</ul>` : ''}
</main>`
}

// Feed de productos para Meta (Administrador de ventas → Catálogo → feed de datos programado).
// Solo discos con stock para comprar ya: los agotados, a pedido y próximos ingresos no se anuncian.
const csvCell = (value) => {
  const text = String(value ?? '')
  return /[",\n\r]/.test(text) ? `"${text.replace(/"/g, '""')}"` : text
}

function buildMetaFeed(records, { absoluteUrl, getRecordPath, getRecordSeoTitle, getRecordSeoDescription, isSoldOut }) {
  const header = [
    'id', 'title', 'description', 'availability', 'condition', 'price', 'sale_price', 'link',
    'image_link', 'additional_image_link', 'brand', 'product_type', 'gtin',
  ]
  const money = (n) => `${Number(n).toFixed(2)} ARS`
  const rows = records
    .filter((r) => !isSoldOut(r) && !r.preOrder && !r.comingSoon && r.images.length > 0)
    .map((r) => {
      const onSale = r.originalPrice && r.originalPrice > r.price
      const barcode = r.editionDetails?.barcode?.replace(/\D/g, '') ?? ''
      return [
        r.id,
        getRecordSeoTitle(r).replace(/ \| .*$/, ''),
        getRecordSeoDescription(r),
        'in stock',
        r.condition === 'Usado' ? 'used' : 'new',
        money(onSale ? r.originalPrice : r.price),
        onSale ? money(r.price) : '',
        absoluteUrl(getRecordPath(r)),
        absoluteUrl(r.images[0]),
        r.images.slice(1, 10).map((src) => absoluteUrl(src)).join(','),
        r.artist,
        r.genre,
        [8, 12, 13, 14].includes(barcode.length) ? barcode : '',
      ]
    })
  const csv = [header, ...rows].map((row) => row.map(csvCell).join(',')).join('\n') + '\n'
  return { csv, count: rows.length }
}

async function writeHtml(path, html) {
  const file = join(dist, path)
  await mkdir(dirname(file), { recursive: true })
  await writeFile(file, html)
}

async function main() {
  const indexPath = join(dist, 'index.html')
  if (!existsSync(indexPath)) throw new Error('no existe dist/index.html (¿corrió vite build?)')
  const template = await readFile(indexPath, 'utf8')
  const seoMod = await loadSeoModule()
  const { absoluteUrl, getRecordPath, getRecordSlug, getRecordSeoTitle, getRecordSeoDescription, getRecordJsonLd, isSoldOut } = seoMod
  const pagesMod = await build({
    entryPoints: [join(root, 'src/config/seoPages.ts')],
    bundle: true,
    platform: 'node',
    format: 'esm',
    write: false,
    logLevel: 'silent',
  })
  const PAGE_SEO = (
    await import(`data:text/javascript;base64,${Buffer.from(pagesMod.outputFiles[0].text).toString('base64')}`)
  ).PAGE_SEO

  const records = await fetchRecords()
  if (records.length === 0) throw new Error('Supabase devolvió 0 discos')
  const stock = records.filter((r) => !r.preOrder)
  const preOrder = records.filter((r) => r.preOrder)

  // Una página por disco.
  for (const record of records) {
    const html = renderPage(
      template,
      {
        title: getRecordSeoTitle(record),
        description: getRecordSeoDescription(record),
        path: getRecordPath(record),
        image: record.images[0],
        type: 'product',
        jsonLd: getRecordJsonLd(record),
      },
      recordBody(record, { absoluteUrl, getRecordPath, getRecordSeoTitle, isSoldOut }),
      seoMod,
    )
    await writeHtml(`${getRecordPath(record)}.html`, html)
  }

  // Páginas fijas indexables.
  const statics = [
    { path: '/catalogo', heading: 'Catálogo de vinilos', intro: PAGE_SEO['/catalogo'].description, list: stock },
    { path: '/a-pedido', heading: 'Vinilos a pedido', intro: PAGE_SEO['/a-pedido'].description, list: preOrder },
    { path: '/stickers', heading: 'Stickers', intro: PAGE_SEO['/stickers'].description, list: [] },
    { path: '/cotizar-envio', heading: 'Cotizar envío', intro: PAGE_SEO['/cotizar-envio'].description, list: [] },
  ]
  for (const page of statics) {
    const seo = PAGE_SEO[page.path]
    await writeHtml(
      `${page.path}.html`,
      renderPage(template, { title: seo.title, description: seo.description, path: page.path }, listBody(page.heading, page.intro, page.list, { getRecordPath, isSoldOut }), seoMod),
    )
  }
  // Home: mismo index.html con sus metadatos y links a las secciones y a los últimos ingresos.
  const latest = [...stock].sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? '')).slice(0, 24)
  await writeFile(
    indexPath,
    renderPage(
      template,
      { title: PAGE_SEO['/'].title, description: PAGE_SEO['/'].description, path: '/' },
      listBody('Larks Records', PAGE_SEO['/'].description, latest, { getRecordPath, isSoldOut }),
      seoMod,
    ),
  )

  // Sitemap.
  const today = new Date().toISOString().slice(0, 10)
  const urls = [
    ...['/', '/catalogo', '/a-pedido', '/stickers', '/cotizar-envio'].map((p) => ({ loc: absoluteUrl(p), lastmod: today })),
    ...records.map((r) => ({ loc: absoluteUrl(getRecordPath(r)), lastmod: (r.createdAt ?? today).slice(0, 10) })),
  ]
  const sitemap = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls
    .map((u) => `  <url><loc>${esc(u.loc)}</loc><lastmod>${u.lastmod}</lastmod></url>`)
    .join('\n')}\n</urlset>\n`
  await writeFile(join(dist, 'sitemap.xml'), sitemap)

  // Feed de productos para el catálogo de Meta.
  const feed = buildMetaFeed(records, { absoluteUrl, getRecordPath, getRecordSeoTitle, getRecordSeoDescription, isSoldOut })
  await writeFile(join(dist, 'meta-feed.csv'), feed.csv)

  const slugs = new Set(records.map((r) => getRecordSlug(r)))
  console.log(`prerender: ${records.length} discos (${slugs.size} slugs únicos), ${statics.length + 1} páginas fijas, sitemap con ${urls.length} URLs, meta-feed.csv con ${feed.count} discos`)
}

main().catch((err) => {
  console.warn(`\n⚠️  prerender omitido: ${err.message}\n   El sitio se publica igual, pero sin HTML estático ni sitemap.\n`)
})
