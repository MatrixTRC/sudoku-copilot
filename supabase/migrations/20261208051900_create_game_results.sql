create table public.game_results (
  id uuid primary key default gen_random_uuid(),
  player_nickname text not null,
  puzzle_id text not null,
  elapsed_ms bigint not null,
  completed_at timestamptz not null default now(),
  constraint game_results_nickname_valid check (
    player_nickname = btrim(player_nickname)
    and char_length(player_nickname) between 1 and 32
    and player_nickname !~ '[[:cntrl:]]'
  ),
  constraint game_results_puzzle_id_valid check (
    puzzle_id = btrim(puzzle_id)
    and char_length(puzzle_id) > 0
    and puzzle_id !~ '[[:cntrl:]]'
  ),
  constraint game_results_elapsed_ms_positive check (elapsed_ms > 0)
);

create index game_results_completed_at_idx
  on public.game_results (completed_at desc);

alter table public.game_results enable row level security;

revoke all on table public.game_results from public, anon, authenticated;
grant select on table public.game_results to anon, authenticated;
grant insert (player_nickname, puzzle_id, elapsed_ms)
  on table public.game_results to anon, authenticated;

create policy game_results_select
  on public.game_results
  for select
  to anon, authenticated
  using (true);

create policy game_results_insert
  on public.game_results
  for insert
  to anon, authenticated
  with check (true);
