-- 토큰 소각장 랭킹 테이블. Supabase 대시보드의 SQL Editor에 통째로 붙여 넣고 Run을 누르세요.
create table if not exists public.scores (
  player uuid primary key,
  name text not null,
  best bigint not null default 0,
  plays integer not null default 0,
  total bigint not null default 0,
  updated_at timestamptz not null default now()
);
-- 정책을 하나도 두지 않아 테이블을 직접 읽거나 쓸 수 없고, 아래 두 함수로만 접근합니다.
alter table public.scores enable row level security;

create or replace function public.submit_score(p_player uuid, p_name text, p_score bigint)
returns void language plpgsql security definer set search_path = public as $$
begin
  if p_score < 0 or p_score > 60000000
     or char_length(btrim(p_name)) not between 1 and 12 then
    raise exception 'bad input';
  end if;
  insert into scores (player, name, best, plays, total)
  values (p_player, btrim(p_name), p_score, 1, p_score)
  on conflict (player) do update set
    name = excluded.name,
    best = greatest(scores.best, excluded.best),
    plays = scores.plays + 1,
    total = scores.total + excluded.total,
    updated_at = now();
end $$;

create or replace function public.top_scores(p_player uuid)
returns table (name text, best bigint, plays integer, is_me boolean)
language sql stable security definer set search_path = public as $$
  select s.name, s.best, s.plays, (s.player = p_player)
  from scores s order by s.best desc, s.updated_at asc limit 100;
$$;

revoke all on function public.submit_score(uuid, text, bigint) from public;
revoke all on function public.top_scores(uuid) from public;
grant execute on function public.submit_score(uuid, text, bigint) to anon;
grant execute on function public.top_scores(uuid) to anon;
