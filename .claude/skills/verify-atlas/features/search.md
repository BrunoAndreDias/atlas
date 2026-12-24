# Search

Finds repositories and boxes by any part of their name, and a box by the path of a file in it.

## Sub-features

- `search-results` lists up to 8 matches, with the file when only a file matched. Opening it opens its box.
- `search-enter` opens the first. A click opens any.
- `search-none` does nothing on Enter when nothing matches.
- `search-close` closes on Esc, or on a click that leaves the screen, and forgets the text. A zoom closes it once the map has arrived on another screen; one that stays, or a slight roll that springs back, leaves it open.

## How to get to it (user POV)

- Press `/`, or click `Search`.

## Driving it with atlas drive

Preconditions: none. Flow: `search`.

- **Find.** `key /`, `type price` shows `shop-web · price.ts`.
- **Close.** `key escape`. Open it again and the text is gone.
- **Another screen.** With the search open, `click See all 3 boxes` or `click Overview` closes it, and `key +` zooms again.
- **Leaving a box.** With the search open inside a box, `icon arrow.up.left` (the button with the box's name) and `icon minus` each go up and close it, also with a file picked. `point price.ts`, `wheel 5` springs back and keeps it.
- **Enter.** `click Search`, `type price`, `key enter` opens the box with `cart.ts`.
- **Click.** `click Search`, `type orders`, `click Orders` opens it.

## Gotchas

- `/`, `0`, `+`, `=`, `-` and `r` are typed as text while the search is open.
