// Datos reales de Larks Records (se usan en el flujo de compra y en el footer).
export const STORE_CONFIG = {
  storeName: 'Larks Records',
  // Dominio público canónico (con www): es el que figura en Google y en las URLs canónicas.
  siteUrl: 'https://www.larksrecords.com.ar',
  aboutBlurb: 'Disquería virtual de vinilos especializada en krautrock, post-rock, electronica, post-punk, 90s, indie, experimental, art-rock y más.',
  bankAlias: 'larks.records',
  CBU: '0070722230004010936341',
  cuil: '20-42780108-0',
  bankAccountName: 'Agustin Brogliatti',
  bankName: 'Banco Galicia',
  whatsappNumber: '5492212040118', // formato internacional sin '+' ni espacios
  whatsappDisplay: '+54 9 221 204-0118',
  contactEmail: 'larks.records@gmail.com',
  // Dirección aproximada a propósito (cruce de calles, no la puerta exacta) —
  // esto se muestra públicamente en el footer y en el checkout.
  address: 'La Plata, Buenos Aires, Argentina',
  instagramUrl: 'https://www.instagram.com/larks.records/',
  // Los envíos van por Correo Argentino y se cobra por peso (tarifas de respaldo actualizadas 9/12/2026, medidas con la cotización en vivo de Correo para el tramo estándar: CP 1000, 2000, 5000, 8000; el precio real depende del código postal). Con el packaging real (~500-600g el primer
  // disco simple, +200g por cada disco adicional, contando cada "doble" como 2),
  // hasta 3 discos en total el envío entra en el tramo liviano (~1kg); a partir
  // de 4 discos pasa al tramo siguiente. Ver getCartWeightTier() en
  // src/services/shipping.ts para la lógica completa.
  shippingToBranchLight: 7100,
  shippingToHomeLight: 10800,
  shippingToBranchHeavy: 8400,
  shippingToHomeHeavy: 11200,
}
