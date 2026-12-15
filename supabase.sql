-- Reality World leaderboard: run this once in Supabase (SQL Editor -> New query -> Run).
-- Design: the public (anon) key can READ scores but cannot write the table directly.
-- Writes go only through submit_score(), which validates the data and keeps each player's best score per day.

create table if not exists public.scores (
  day        date    not null,
  player_id  text    not null check (char_length(player_id) between 8 and 64),
  name       text    not null check (name ~ '^[A-Za-z0-9 _.-]{3,16}$'),
  score      int     not null check (score between 0 and 200000),
  kills      int     not null check (kills between 0 and 20000),
  secs       int     not null check (secs between 5 and 900),
  extracted  boolean not null default false,
  mods       text    not null default '' check (char_length(mods) <= 80),
  created_at timestamptz not null default now(),
  primary key (day, player_id)
);
create index if not exists scores_day_score_idx on public.scores (day, score desc);

alter table public.scores enable row level security;
drop policy if exists "public read" on public.scores;
create policy "public read" on public.scores for select to anon using (true);
-- Intentionally NO insert/update/delete policy for anon.

create or replace function public.submit_score(
  p_day date, p_player text, p_name text, p_score int, p_kills int,
  p_secs int, p_extracted boolean, p_mods text
) returns void
language plpgsql security definer set search_path = public as $$
begin
  if p_day <> (now() at time zone 'utc')::date then raise exception 'wrong day'; end if;
  if p_name !~ '^[A-Za-z0-9 _.-]{3,16}$'
     or lower(p_name) ~ '(fuck|shit|cunt|nigg|rape|nazi|hitler)' then raise exception 'bad name'; end if;
  if char_length(p_player) not between 8 and 64 then raise exception 'bad player'; end if;
  -- plausibility checks (not bulletproof anti-cheat, but blocks casual forging)
  if p_secs < 5 or p_secs > 900 or p_kills < 0 or p_kills > p_secs * 20 then raise exception 'implausible run'; end if;
  if p_score < 0 or p_score > 4000 + p_secs * 3 + p_kills * 100 then raise exception 'implausible score'; end if;
  if p_extracted and p_secs < 150 then raise exception 'implausible extraction'; end if;

  insert into public.scores (day, player_id, name, score, kills, secs, extracted, mods)
  values (p_day, p_player, p_name, p_score, p_kills, p_secs, p_extracted, left(coalesce(p_mods, ''), 80))
  on conflict (day, player_id) do update
    set name = excluded.name, score = excluded.score, kills = excluded.kills,
        secs = excluded.secs, extracted = excluded.extracted, mods = excluded.mods, created_at = now()
    where excluded.score > public.scores.score;   -- keep only the best run of the day
end $$;

revoke all on function public.submit_score(date, text, text, int, int, int, boolean, text) from public;
grant execute on function public.submit_score(date, text, text, int, int, int, boolean, text) to anon;
grant select on public.scores to anon;
