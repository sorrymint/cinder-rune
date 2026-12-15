-- Module 4: Supabase access rules. Replace this file if the host has its own.
-- Card data: anyone may read, only the server (service_role) may write.
-- Decks: server only, because the diagram has no deck owner column.

grant usage on schema card_game to anon, authenticated, service_role;
grant all on all tables in schema card_game to service_role;
grant usage on all sequences in schema card_game to service_role;

do $$
declare t text;
begin
  for t in select tablename from pg_tables where schemaname = 'card_game' loop
    execute format('alter table card_game.%I enable row level security', t);
    if t not in ('deck', 'deck_card') then
      execute format('grant select on card_game.%I to anon, authenticated', t);
      execute format('create policy public_read on card_game.%I for select to anon, authenticated using (true)', t);
    end if;
  end loop;
end $$;
