# Add project

Putting a repository on the map from the window.

## Sub-features

- `add-one` opens the picked project, also when it was on the map already.
- `add-many` puts several on the map and shows the overview.
- `add-refused` says under the tabs why a folder stays off the map: its name is taken, or it has no code Atlas reads. Esc or the next click closes it.
- `add-none` changes nothing when the reader closes the folder window.

## How to get to it (user POV)

- `Add project` at the top right, then the Mac's folder window.

## Driving it with atlas drive

Preconditions: none. Flow: `add`. `folders PATH...` sets what the folder window answers to the next `click Add project`. A path without a leading `/` starts in the drive's folder. Afterwards `RUN_DIR/<drive>/home/repos` lists the projects.

## Gotchas

- The Mac's folder window never opens in a drive, so report it as unverified.
