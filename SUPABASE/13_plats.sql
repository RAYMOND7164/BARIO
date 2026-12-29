-- =====================================================================
-- 13_plats.sql  —  Plats et boissons dans le meme menu (Bario)
-- ---------------------------------------------------------------------
-- Ajoute le type d'une categorie : 'boisson' (par defaut) ou 'plat'.
-- Les boutons « Ajouter des boissons » / « Ajouter des plats » filtrent
-- le menu selon ce type. Re-executable sans risque.
-- =====================================================================
alter table public.categories
  add column if not exists kind text not null default 'boisson';

alter table public.categories drop constraint if exists categories_kind_check;
alter table public.categories
  add constraint categories_kind_check check (kind in ('boisson', 'plat'));
