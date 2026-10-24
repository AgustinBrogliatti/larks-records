// Datos reales de Larks Records (se usan en el flujo de compra y en el footer).
export const STORE_CONFIG = {
  storeName: 'Larks Records',
  aboutBlurb: 'Disquería virtual de vinilos, nuevos y usados. Especializada en krautrock, post-rock, electronica, post-punk, indie, experimental, art-rock y más.',
  bankAlias: 'larks.records',
  CBU: '0070722230004010936341',
  cuil: '20-42780108-0',
  bankAccountName: 'Agustin Brogliatti',
  bankName: 'Banco Galicia',
  whatsappNumber: '5493364379499', // formato internacional sin '+' ni espacios
  whatsappDisplay: '+54 9 336 437-9499',
  contactEmail: 'larks.records@gmail.com',
  // Dirección aproximada a propósito (cruce de calles, no la puerta exacta) —
  // esto se muestra públicamente en el footer y en el checkout.
  address: 'La Plata, Buenos Aires, Argentina',
  instagramUrl: 'https://www.instagram.com/larks.records/',
  // Los envíos van por Correo Argentino y se cobra por peso (tarifas actualizadas 24/10/2026). Con el packaging real (~500-600g el primer
  // disco simple, +200g por cada disco adicional, contando cada "doble" como 2),
  // hasta 3 discos en total el envío entra en el tramo liviano (~1kg); a partir
  // de 4 discos pasa al tramo siguiente. Ver getCartWeightTier() en
  // src/services/shipping.ts para la lógica completa.
  shippingToBranchLight: 6700,
  shippingToHomeLight: 10200,
  shippingToBranchHeavy: 7900,
  shippingToHomeHeavy: 10500,
}
