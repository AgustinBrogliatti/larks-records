// Ruta de la miniatura de una foto (/records/x/1.jpg -> /records/x/thumb-1.jpg). Es una copia
// chica (640px, ~100KB) que se genera con scripts/optimize-image.sh. Si la foto no sigue ese
// formato, o la miniatura no existe todavía, quien la muestre debe caer a la foto original.
export function toThumbnail(imagePath: string): string {
  return imagePath.replace(/\/(\d+)\.jpg$/, '/thumb-$1.jpg')
}
