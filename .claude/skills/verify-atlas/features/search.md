# Search

Finds boxes, files and repositories by any part of their name.

## Sub-features

- `search-results` lists up to 8 matches, with the file that matched.
- `search-enter` opens the first. A click opens any.
- `search-none` does nothing on Enter when nothing matches.
- `search-close` closes on Esc and forgets the text.

## How to get to it (user POV)

- Press `/`, or click `Search`.

## Driving it with atlas drive

Preconditions: none. Flow: `search`.

- **Find.** `key /`, `type price` shows `shop-web · price.ts`.
- **Close.** `key escape`.
- **Enter.** `click Search`, `type price`, `key enter` opens the box with `cart.ts`.
- **Click.** `click Search`, `type orders`, `click Orders` opens it.

## Gotchas

- `/`, `0`, `+`, `-` and `r` are typed as text while the search is open.
