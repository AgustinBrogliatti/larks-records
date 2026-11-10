// Stickers: una sola publicación (/stickers) con selector de diseño. No viven en la tabla de
// discos ni en Supabase: el listado es fijo y se edita acá. Para cambiar la foto de un diseño,
// reemplazá public/stickers/<slug>.jpg (mismo nombre de archivo).
export interface Sticker {
  slug: string
  name: string
  image: string
  // Miniatura (320px) para la fila de la galería, el carrito y el resumen.
  thumb: string
}

export const STICKER_PRICE = 1000

// El stock de cada diseño vive en la tabla stickers de Supabase (ver stores/stickerStock.ts).

// Foto de todos los diseños juntos: es la primera de la galería.
export const STICKER_OVERVIEW_IMAGE = '/stickers/todos.jpg'

function sticker(slug: string, name: string): Sticker {
  return { slug, name, image: `/stickers/${slug}.jpg`, thumb: `/stickers/thumb-${slug}.jpg` }
}

export const STICKERS: Sticker[] = [
  sticker('a-tribe-called-quest', 'A Tribe Called Quest'),
  sticker('aphex-twin', 'Aphex Twin'),
  sticker('boards-of-canada', 'Boards of Canada — Trans Canada Highway'),
  sticker('can-ege-bamyasi', 'Can — Ege Bamyasi'),
  sticker('chemical-brothers', 'The Chemical Brothers'),
  sticker('cocteau-twins', 'Cocteau Twins'),
  sticker('daft-punk', 'Daft Punk — Homework'),
  sticker('godspeed-you-black-emperor', 'Godspeed You! Black Emperor — Lift Your Skinny Fists'),
  sticker('gorillaz', 'Gorillaz'),
  sticker('kraftwerk', 'Kraftwerk — Tour de France'),
  sticker('loveless', 'My Bloody Valentine — Loveless'),
  sticker('massive-attack', 'Massive Attack — Blue Lines'),
  sticker('melvins-houdini', 'Melvins — Houdini'),
  sticker('miles-davis-bitches-brew', 'Miles Davis — Bitches Brew'),
  sticker('neu', 'Neu!'),
  sticker('new-order-bizarre-love-triangle', 'New Order — Bizarre Love Triangle'),
  sticker('primal-scream-screamadelica', 'Primal Scream — Screamadelica'),
  sticker('radiohead', 'Radiohead'),
  sticker('slowdive', 'Slowdive'),
  sticker('smashing-pumpkins', 'The Smashing Pumpkins — Mellon Collie'),
  sticker('sonic-youth', 'Sonic Youth'),
  sticker('spiritualized', 'Spiritualized — Ladies and Gentlemen We Are Floating in Space'),
  sticker('stereolab', 'Stereolab'),
  sticker('stereolab-super-45', 'Stereolab — Super 45'),
  sticker('stop-making-sense', 'Talking Heads — Stop Making Sense'),
  sticker('tortoise-tnt', 'Tortoise — TNT'),
  sticker('velvet-underground', 'The Velvet Underground'),
  sticker('velvet-underground-banana', 'The Velvet Underground — Banana'),
  sticker('warp', 'Warp Records'),
  sticker('zappa', 'Frank Zappa'),
]

const STICKERS_BY_SLUG = new Map(STICKERS.map((s) => [s.slug, s]))

export function getSticker(slug: string): Sticker | undefined {
  return STICKERS_BY_SLUG.get(slug)
}
