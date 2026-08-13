-- Larks Records — agrega "próximo ingreso": discos que ya conseguiste y están en
-- camino, pero todavía no se pueden comprar directo (se reservan por WhatsApp,
-- igual que "a pedido" pero sin tener que encargarlos). Ver punto 8 del README.

alter table records add column if not exists coming_soon boolean not null default false;
