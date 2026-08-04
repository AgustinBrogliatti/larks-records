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
  return `ARRAY[${arr.map(sqlStr).join(',')}]`;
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
lines.push('-- Correr después de schema.sql. Los ids los asigna la identity column, en el');
lines.push('-- mismo orden en que aparecen acá.');
lines.push('');
lines.push('insert into records');
lines.push('  (artist, album, price, condition, genre, year, description, images, featured, created_at, stock, pre_order, edition_details)');
lines.push('values');

const rows = records.map((r) => {
  const vals = [
    sqlStr(r.artist),
    sqlStr(r.album),
    r.price,
    sqlStr(r.condition),
    sqlStr(r.genre),
    r.year,
    sqlStr(r.description),
    sqlArray(r.images),
    sqlBool(!!r.featured),
    sqlStr(r.createdAt),
    r.stock ?? 1,
    sqlBool(!!r.preOrder),
    sqlJsonb(r.editionDetails),
  ];
  return `  (${vals.join(', ')})`;
});

lines.push(rows.join(',\n') + ';');
console.log(lines.join('\n'));
