# View

Zoom, pan, the notes panel, the theme, the window size and reading the code again.

## Sub-features

- `view-zoom` by key, button and wheel. The wheel never opens a tile.
- `view-pan` by dragging and by Shift with an arrow.
- `view-notes` slides the panel out and in, and the map takes its room.
- `view-theme` switches light and dark and is remembered.
- `view-size` fits a smaller window.
- `view-reread` reads the code again by key and button. The highlight under a resting pointer stays.

## How to get to it (user POV)

- `+` or `=`, `-`, `0`, the wheel, the buttons at the bottom right.
- `Field notes`, `Read code again` (or `r`) and `Light` or `Dark` at the top right.

## Driving it with atlas drive

Preconditions: none. Flow: `view`.

- **Zoom.** `key +` shows `135%`, `key 0` shows `100%`. `point shop-api` then `wheel -60 5` zooms in and stays on the overview.
- **Pan.** `drag 0 -500` takes `shop-api` off the screen, and `key 0` brings it back. The `text` step before and after gives the tile's place.
- **Notes.** `click Field notes` twice.
- **Theme.** `click Light` shows `Dark`. `RUN_DIR/<drive>/home/theme` says `light`.
- **Size.** `size 900 600`.
- **Read again.** `scripts/reread.sh "$RUN_DIR"` adds a file to `shop-web` before `key r` and another before `click Read code again`, and requires each on screen. It then rests the pointer on `Cart`, presses `r` and requires the line about its links to still be there.

## Gotchas

- `drag` starts where the pointer is, so `point` or `at` first.
- `-` on a map that already fits goes up a level, as Esc does.
- Atlas also compares the files by itself every 30 seconds and reads the code when one changed, so a longer wait proves nothing about `r`.
