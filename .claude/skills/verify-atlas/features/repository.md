# Repository

One repository. With a way out it opens cut open, showing only the boxes that lead outside. Without one it shows all its boxes.

## Sub-features

- `repository-cut` shows the steps from an entry file to the file that reaches the service, and hides the rest.
- `repository-all` shows every box and the boxes of other repositories it talks to.
- `repository-back` goes back the way the reader came.

## How to get to it (user POV)

- Click its tile on the overview, or its tab.
- Find it with search.

## Driving it with atlas drive

Preconditions: none. Flow: `repository`.

- **Cut open.** `tile shop-api` shows `Only what leads outside`, and `Pay` is gone.
- **All boxes.** `click See all 3 boxes` shows `Pay`, and `Checkout` as `in shop-web`.
- **Back.** `key escape` returns to the cut-open view, and once more to the overview.
- **No way out.** `tile shop-web` shows all its boxes at once.

## Gotchas

- Going back to the overview shows the repository up close. `key 0` fits everything, before a `tile` that may be off screen.
- `Pay` calls a plain website, which does not count as a way out.
