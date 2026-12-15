import type { VinylRecord } from '@/types/record'
import { isSoldOut } from '@/types/record'
import { STORE_CONFIG } from '@/config/store'
import { absoluteUrl } from '@/lib/seo'
import { getRecordPath } from '@/lib/slug'

const SUFFIX = STORE_CONFIG.storeName

function isCd(record: VinylRecord): boolean {
  return /\(CD\)\s*$/i.test(record.album)
}

// Título del disco sin el "(CD)" final, para poder armar frases ("Long Season de Fishmans en CD").
function plainAlbum(record: VinylRecord): string {
  return record.album.replace(/\s*\(CD\)\s*$/i, '')
}

// Solo se aclara el formato cuando no es un vinilo simple: "(2 LP)", "(3 LP)" o "(CD)".
function formatHint(record: VinylRecord): string {
  if (isCd(record)) return ' (CD)'
  const discs = record.discCount ?? 1
  return discs > 1 ? ` (${discs} LP)` : ''
}

export function getRecordSeoTitle(record: VinylRecord): string {
  const album = isCd(record) ? plainAlbum(record) : record.album
  return `${record.artist} – ${album}${formatHint(record)} | ${SUFFIX}`
}

export function getRecordSeoDescription(record: VinylRecord): string {
  const cd = isCd(record)
  const discs = record.discCount ?? 1
  const parts: string[] = []
  const format = cd ? 'CD' : discs > 1 ? `vinilo doble (${discs} LP)` : 'vinilo'
  const lead = `${plainAlbum(record)} de ${record.artist} en ${format}.`
  parts.push(isSoldOut(record) || record.preOrder || record.comingSoon ? lead : `Comprá ${lead}`)

  const edition = record.editionDetails
  const editionBits = [
    edition?.editionYear ? `edición ${edition.editionYear}` : null,
    edition?.country ? `prensado en ${edition.country}` : null,
    edition?.vinylColor ?? null,
  ].filter(Boolean)
  if (editionBits.length > 0) parts.push(`${editionBits.join(', ')}.`.replace(/^./, (c) => c.toUpperCase()))

  parts.push(
    record.condition === 'Usado'
      ? `Usado${record.conditionGrade ? ` (${record.conditionGrade})` : ''}.`
      : 'Nuevo.',
  )
  if (isSoldOut(record)) parts.push('Agotado por ahora.')
  else if (record.preOrder) parts.push('A pedido: consultá disponibilidad.')
  else if (record.comingSoon) parts.push('Próximo ingreso: reservalo por WhatsApp.')
  else parts.push(`$ ${record.price.toLocaleString('es-AR')}.`)
  parts.push('Disquería virtual de La Plata: envíos a todo el país y entregas en CABA.')

  const text = parts.join(' ')
  return text.length <= 300 ? text : `${text.slice(0, 297).trimEnd()}...`
}

export function getRecordJsonLd(record: VinylRecord): Record<string, unknown> {
  const barcode = record.editionDetails?.barcode?.replace(/\D/g, '')
  const gtin = barcode && [8, 12, 13, 14].includes(barcode.length) ? { [`gtin${barcode.length}`]: barcode } : {}
  const availability = isSoldOut(record)
    ? 'https://schema.org/OutOfStock'
    : record.preOrder || record.comingSoon
      ? 'https://schema.org/PreOrder'
      : 'https://schema.org/InStock'
  return {
    '@context': 'https://schema.org',
    '@type': 'Product',
    name: `${record.artist} – ${record.album}`,
    description: getRecordSeoDescription(record),
    image: record.images.map((src) => absoluteUrl(src)),
    sku: String(record.id),
    ...gtin,
    category: isCd(record) ? 'CD' : 'Vinilo',
    brand: { '@type': 'Brand', name: record.artist },
    itemCondition: record.condition === 'Usado' ? 'https://schema.org/UsedCondition' : 'https://schema.org/NewCondition',
    offers: {
      '@type': 'Offer',
      url: absoluteUrl(getRecordPath(record)),
      priceCurrency: 'ARS',
      price: record.price,
      availability,
      seller: { '@type': 'Organization', name: STORE_CONFIG.storeName },
    },
  }
}
