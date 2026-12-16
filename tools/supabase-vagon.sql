-- LE VAGON · Classement : wagons traversés sans boire, une colonne par taille de wagon (5 à 10 cartes)
-- À coller une seule fois dans Supabase → SQL Editor → Run. Ne touche à aucune table de BLACKOUT.

create table if not exists public.vagon_scores (
  uid uuid primary key default auth.uid() references auth.users on delete cascade,
  name text not null default 'Joueur' check (char_length(name) <= 20),
  color int not null default 0 check (color between 0 and 11),
  lvl int not null default 1 check (lvl between 1 and 200),
  photo text not null default '' check (char_length(photo) <= 20000 and (photo = '' or photo like 'data:image/jpeg;base64,%')),
  w5 int not null default 0 check (w5 between 0 and 1000000),
  w6 int not null default 0 check (w6 between 0 and 1000000),
  w7 int not null default 0 check (w7 between 0 and 1000000),
  w8 int not null default 0 check (w8 between 0 and 1000000),
  w9 int not null default 0 check (w9 between 0 and 1000000),
  w10 int not null default 0 check (w10 between 0 and 1000000),
  updated_at timestamptz not null default now()
);

alter table public.vagon_scores enable row level security;

-- tout le monde peut voir le classement (même sans compte)
drop policy if exists "classement vagon lisible" on public.vagon_scores;
create policy "classement vagon lisible" on public.vagon_scores for select to anon, authenticated using (true);

-- chacun n'écrit que sa propre ligne, et seulement avec un compte e-mail
drop policy if exists "score vagon créé par lui-même" on public.vagon_scores;
create policy "score vagon créé par lui-même" on public.vagon_scores for insert to authenticated
  with check (auth.uid() = uid and coalesce(auth.jwt() ->> 'is_anonymous', 'false') <> 'true');
drop policy if exists "score vagon modifié par lui-même" on public.vagon_scores;
create policy "score vagon modifié par lui-même" on public.vagon_scores for update to authenticated
  using (auth.uid() = uid) with check (auth.uid() = uid);

-- un score ne peut que monter (pas de retour en arrière ni de triche par remise à zéro des autres)
create or replace function public.vagon_scores_up() returns trigger language plpgsql as $$
begin
  new.w5 := greatest(new.w5, old.w5); new.w6 := greatest(new.w6, old.w6); new.w7 := greatest(new.w7, old.w7);
  new.w8 := greatest(new.w8, old.w8); new.w9 := greatest(new.w9, old.w9); new.w10 := greatest(new.w10, old.w10);
  new.updated_at := now();
  return new;
end $$;
drop trigger if exists vagon_scores_up on public.vagon_scores;
create trigger vagon_scores_up before update on public.vagon_scores for each row execute function public.vagon_scores_up();

create index if not exists vagon_scores_w5 on public.vagon_scores (w5 desc);
create index if not exists vagon_scores_w6 on public.vagon_scores (w6 desc);
create index if not exists vagon_scores_w7 on public.vagon_scores (w7 desc);
create index if not exists vagon_scores_w8 on public.vagon_scores (w8 desc);
create index if not exists vagon_scores_w9 on public.vagon_scores (w9 desc);
create index if not exists vagon_scores_w10 on public.vagon_scores (w10 desc);
