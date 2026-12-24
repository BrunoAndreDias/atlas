# View

Zoom, pan, the notes panel, the theme and the window size.

## Sub-features

- `view-zoom` by key, button and wheel. The wheel never opens a tile.
- `view-pan` by dragging and by Shift with an arrow.
- `view-notes` slides the panel out and in, and the map takes its room.
- `view-theme` switches light and dark and is remembered.
- `view-size` fits a smaller window.

## How to get to it (user POV)

- `+`, `-`, `0`, the wheel, the buttons at the bottom right.
- `Field notes` and `Light` or `Dark` at the top right.

## Driving it with atlas drive

Preconditions: none. Flow: `view`.

- **Zoom.** `key +` shows `135%`, `key 0` shows `100%`. `point shop-api` then `wheel -60 5` zooms in and stays on the overview.
- **Pan.** `drag 100 40`. The `text` step before and after gives the tile's place.
- **Notes.** `click Field notes` twice.
- **Theme.** `click Light` shows `Dark`. `RUN_DIR/<drive>/home/theme` says `light`.
- **Size.** `size 900 600`.

## Gotchas

- `drag` starts where the pointer is, so `point` or `at` first.
