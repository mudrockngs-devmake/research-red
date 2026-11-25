# Theming suggestions (draft for the owner, 2026-11-25)

You asked (2026-10-30) for suggestions on the overall look, including font colour. The tan
"notebook" look itself is already in the game (v0.0.23, DESIGN.md "Interface look"). These are
ideas only: nothing here is built. Say yes / no / change per line, and a test build gets the yeses.

## Font colour
1. **Keep dark brown ink** (`#32261c`) for all normal text. It reads well on the tan paper, also on
   a handheld screen. Pure black would look harsher; lighter brown would get hard to read.
2. **A rule for coloured text (#161):** blue for things you can *use or remember* (item names,
   key words, Pokémon you can catch), green for *places* (Viridian City, Route 22), and the
   speaker's own name-plate colour only inside that speaker's lines when they shout or stress a
   word. Red stays for warnings only (low HP, "can't do that"). One rule, easy to check in rr_check.py.

## Small touches that fit the notebook idea
3. **Pencil-grey hint text:** the little help lines at the bottom of menus (e.g. the Bag's item
   description) in a soft pencil grey-brown instead of ink, so they read as notes in the margin.
4. **A stamped look for "new" things:** a new Pokédex entry or Field Guide page already gets an
   ink stamp in the banter cutscene; the same stamp colour (deep brown-red) could mark "New!" in
   menus.
5. **Night stays out of the boxes** (already the rule): worth keeping, so text never gets darker
   at night.

## Things to leave alone
6. Type badges, HP bars, the map, PC wallpapers and the Trainer Card keep their colours (already
   decided). Battle backgrounds have their own cosy palette (#74), so they don't need tan.

## How to see it
If any of 2-4 sound good, a sample build on a `try/` branch with screenshots of each screen is
about an hour of Claude's time; you'd look at the pictures in the viewer before anything goes in.
