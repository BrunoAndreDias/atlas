# Command line

The map as text and as pictures.

## Sub-features

- `cli-add` puts a repository on the map and refuses a missing folder, a relative path, and a folder name already on the map.
- `cli-map` prints every repository, one, a box, a file's dependents, or the ways out.
- `cli-picture` saves a PNG and shows no window.

## How to get to it (user POV)

- `atlas add DIR`, `atlas map [REPO [BOX | PATH | ways]]`, `atlas picture FILE [...]`.

## Driving it with atlas drive

Preconditions: a finished drive, for its map folder: `export ATLAS_HOME="$RUN_DIR/overview/home"`.

- **Map.** `"$RUN_DIR/atlas" map shop-api ways` prints `To SQLite` with `src/store/save.ts:2 [door]`.
- **Dependents.** `"$RUN_DIR/atlas" map shop-web src/cart/price.ts` lists `cart.ts` and `send.ts`.
- **Picture.** `"$RUN_DIR/atlas" picture "$RUN_DIR/all.png"`, then `... picture "$RUN_DIR/ways.png" ways:shop-api`, `... picture "$RUN_DIR/point.png" point:shop-api` and `... picture "$RUN_DIR/changes.png" shop-web cart changes:src/cart/price.ts`. Open each one.
- **Refusal.** `"$RUN_DIR/atlas" add /nowhere` and `add .` exit 1.

## Gotchas

- A repository name that is not on the map still gives a picture: an empty screen, or the plain overview with `point:`. With `changes:` it exits 1.
