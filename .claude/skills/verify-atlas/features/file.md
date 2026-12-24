# File

A file's exports and users, and with "If this changes" every file that depends on it.

## Sub-features

- `file-about` lists exports with their lines, and who uses them.
- `file-changes` lights the files that import or request it, directly or through others, and counts them.
- `file-stays` keeps it lit on the way out to the repository. Esc clears it.

## How to get to it (user POV)

- Open a repository, then a box, then click a file.

## Driving it with atlas drive

Preconditions: none. Flow: `file`.

- **About.** `click shop-web #1`, `tile Cart`, `tile price.ts` shows `EXPORTS`.
- **Changes.** `click If this changes` shows `2 directly, 1 through other files` and `you change this`.
- **Out.** `icon arrow.up.left` keeps it lit. `key escape` clears it, and the next one goes up.

## Gotchas

- The light is colour: open `lit-repository.png` and check that `Orders` is faded. In `lit.png` every tile depends on the file, so nothing fades.
