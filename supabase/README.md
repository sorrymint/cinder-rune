# card_game database

PostgreSQL / Supabase schema for the card game ERD: 15 tables in the `card_game` schema.

| Migration | Contents |
|---|---|
| `..._core.sql` | game, color, card_layout, layout_element |
| `..._cards.sql` | card_set, card, normal_card, character_card, character_ability, card_type, card_type_map, card_color_map, card_effect |
| `..._decks.sql` | deck, deck_card (optional) |
| `..._access.sql` | Supabase permissions and row level security (swappable) |

Apply them in filename order. core and cards are required.

## Install
- Supabase CLI: `npx supabase init` (once), `npx supabase link`, `npx supabase db push`
- Or paste each file, in order, into the Supabase SQL editor.

To query it from the app, add `card_game` to the exposed schemas in the Data API
settings (and `[api] schemas` in `config.toml` for local development), then:

    supabase.schema('card_game').from('card').select('*, card_set(*)')

## Moving it into another site
Copy the migration files into that project. Nothing references `public` or `auth`.
To link your own tables, reference e.g. `card_game.card (card_id)` from your side.
On plain PostgreSQL, skip the access file (it needs Supabase's roles).

## Rules added beyond the diagram
- card_category is `normal` or `character`; a card's layout must match it.
- A subtype row must match the card's category. A card *can* exist without one.
- Cards, sets, layouts, types, colours and decks cannot be mixed across games.
- Unique: set code, colour name and type name per game; card number per set;
  no duplicate type/colour on a card; one deck row per card per main/sideboard.
- A card in a deck cannot be deleted; a game that still has cards cannot be
  deleted until its decks and cards are removed.

## Test
`psql "$DATABASE_URL" -f supabase/tests/smoke_test.sql` (rolls back afterwards)
