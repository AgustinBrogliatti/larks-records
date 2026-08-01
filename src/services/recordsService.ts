import type { VinylRecord } from '@/types/record'
import recordsData from '@/data/records.json'

const records = recordsData as VinylRecord[]

// Todas las funciones son async a propósito: hoy resuelven contra el JSON
// local, pero la firma ya queda lista para reemplazar la implementación
// interna por un fetch a una API/DB sin tener que tocar quién las consume
// (stores, componentes).

export async function getAllRecords(): Promise<VinylRecord[]> {
  return records
}

export async function getRecordById(id: number): Promise<VinylRecord | undefined> {
  return records.find((record) => record.id === id)
}

export async function getFeaturedRecords(): Promise<VinylRecord[]> {
  return records.filter((record) => record.featured)
}

export async function getLatestRecords(limit = 6): Promise<VinylRecord[]> {
  return [...records]
    .sort((a, b) => (b.createdAt ?? '').localeCompare(a.createdAt ?? ''))
    .slice(0, limit)
}
