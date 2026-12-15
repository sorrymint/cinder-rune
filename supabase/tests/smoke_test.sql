-- Inserts sample data, checks that bad data is rejected, then rolls back.
\set ON_ERROR_STOP on
begin;
set local search_path = card_game;

insert into game (game_id, name) values (-1, 'Test A'), (-2, 'Test B');
insert into color (color_id, game_id, name, hex_value) values (-1, -1, 'Red', '#FF0000'), (-2, -2, 'Blue', '#0000FF');
insert into card_layout (layout_id, game_id, name, card_category, width, height)
  values (-1, -1, 'N', 'normal', 630, 880), (-2, -1, 'C', 'character', 630, 880);
insert into layout_element (layout_id, element_type, position_x, position_y, width, height) values (-1, 'title', 10, 10, 200, 40);
insert into card_set (set_id, game_id, name, code) values (-1, -1, 'Base', 'BS');
insert into card (card_id, set_id, layout_id, card_number, name, card_category)
  values (-1, -1, -1, '1', 'Grunt', 'normal'), (-2, -1, -2, '2', 'Hero', 'character');
insert into normal_card values (-1, 3);
insert into character_card values (-2);
insert into character_ability (card_id, name) values (-2, 'Strike');
insert into card_type (type_id, game_id, name) values (-1, -1, 'Beast');
insert into card_type_map (card_id, type_id) values (-1, -1);
insert into card_color_map (card_id, color_id) values (-1, -1);
insert into card_effect (card_id, target_color_id, effect_type) values (-1, -1, 'damage');
insert into deck (deck_id, game_id, name) values (-1, -1, 'D'), (-2, -2, 'Other');
insert into deck_card (deck_id, card_id, quantity) values (-1, -1, 2);

create function pg_temp.rejects(q text) returns void language plpgsql as $$
begin
  begin
    execute q;
  exception when integrity_constraint_violation or check_violation or not_null_violation
              or unique_violation or foreign_key_violation then
    raise notice 'ok, rejected: %', q;
    return;
  end;
  raise exception 'SHOULD HAVE FAILED: %', q;
end $$;

select pg_temp.rejects($q$insert into normal_card values (-2, 1)$q$);
select pg_temp.rejects($q$insert into character_ability (card_id, name) values (-1, 'x')$q$);
select pg_temp.rejects($q$insert into card_color_map (card_id, color_id) values (-1, -2)$q$);
select pg_temp.rejects($q$insert into card_effect (card_id, target_color_id, effect_type) values (-1, -2, 'x')$q$);
select pg_temp.rejects($q$insert into card_effect (card_id, effect_type) values (-1, 'x')$q$);
select pg_temp.rejects($q$insert into deck_card (deck_id, card_id) values (-2, -1)$q$);
select pg_temp.rejects($q$insert into deck_card (deck_id, card_id, quantity) values (-1, -2, 0)$q$);
select pg_temp.rejects($q$update card set layout_id = -2 where card_id = -1$q$);
select pg_temp.rejects($q$update card set card_category = 'character', layout_id = -2 where card_id = -1$q$);
select pg_temp.rejects($q$update color set game_id = -2 where color_id = -1$q$);
select pg_temp.rejects($q$delete from card where card_id = -1$q$); -- still in a deck

rollback;
