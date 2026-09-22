import { readFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { dirname, join } from 'node:path'

const __dirname = dirname(fileURLToPath(import.meta.url))
const records = JSON.parse(readFileSync(join(__dirname, '../src/data/records.json'), 'utf-8'))

function sqlStr(value) {
  if (value === null || value === undefined) return 'null';
  return `'${String(value).replace(/'/g, "''")}'`;
}

function sqlArray(arr) {
  if (!arr) return 'null';
  return `ARRAY[${arr.map(sqlStr).join(',')}]`;
}

function sqlNum(value) {
  return value === null || value === undefined ? 'null' : value;
}

function sqlBool(b) {
  return b ? 'true' : 'false';
}

function sqlJsonb(obj) {
  if (!obj) return 'null';
  const json = JSON.stringify(obj);
  return `${sqlStr(json)}::jsonb`;
}

const lines = [];
lines.push('-- Larks Records — carga el catálogo real (generado desde src/data/records.json).');
lines.push('-- Correr después de schema.sql (o migration_005_upsert_catalog.sql si la tabla ya existía).');
lines.push('-- Es un upsert: matchea por (artist, album). Si la fila ya existe la actualiza');
lines.push('-- en el lugar (conserva su id y sus reservas/ventas asociadas); si no existe,');
lines.push('-- la crea. Seguro de correr las veces que haga falta, no truncatea nada.');
lines.push('');
lines.push('insert into records');
lines.push(
  '  (artist, album, price, original_price, condition, condition_grade, genre, subgenres, year, description, images, featured, created_at, disc_count, stock, pre_order, coming_soon, edition_details)',
);
lines.push('values');

const rows = records.map((r) => {
  const vals = [
    sqlStr(r.artist),
    sqlStr(r.album),
    r.price,
    sqlNum(r.originalPrice),
    sqlStr(r.condition),
    sqlStr(r.conditionGrade),
    sqlStr(r.genre),
    sqlArray(r.subgenres),
    r.year,
    sqlStr(r.description),
    sqlArray(r.images),
    sqlBool(!!r.featured),
    sqlStr(r.createdAt),
    sqlNum(r.discCount),
    r.stock ?? 1,
    sqlBool(!!r.preOrder),
    sqlBool(!!r.comingSoon),
    sqlJsonb(r.editionDetails),
  ];
  return `  (${vals.join(', ')})`;
});

lines.push(rows.join(',\n'));
lines.push('on conflict (artist, album) do update set');
lines.push('  price = excluded.price,');
lines.push('  original_price = excluded.original_price,');
lines.push('  condition = excluded.condition,');
lines.push('  condition_grade = excluded.condition_grade,');
lines.push('  genre = excluded.genre,');
lines.push('  subgenres = excluded.subgenres,');
lines.push('  year = excluded.year,');
lines.push('  description = excluded.description,');
lines.push('  images = excluded.images,');
lines.push('  featured = excluded.featured,');
lines.push('  disc_count = excluded.disc_count,');
lines.push('  stock = excluded.stock,');
lines.push('  pre_order = excluded.pre_order,');
lines.push('  coming_soon = excluded.coming_soon,');
lines.push('  edition_details = excluded.edition_details;');
console.log(lines.join('\n'));
