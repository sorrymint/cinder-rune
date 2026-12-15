-- WARNING: permanently deletes every card_game table and all data in them.
-- Fails, rather than cascading, if something outside the schema depends on it.
begin;
drop table card_game.deck_card, card_game.deck, card_game.card_effect,
  card_game.card_color_map, card_game.card_type_map, card_game.card_type,
  card_game.character_ability, card_game.character_card, card_game.normal_card,
  card_game.card, card_game.card_set, card_game.layout_element,
  card_game.card_layout, card_game.color, card_game.game;
drop function card_game.forbid_change(), card_game.game_of_card(bigint),
  card_game.check_card(), card_game.check_subtype(), card_game.check_same_game(),
  card_game.check_deck_card();
drop schema card_game;
commit;
