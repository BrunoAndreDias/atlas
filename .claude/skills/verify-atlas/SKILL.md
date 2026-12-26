---
name: verify-atlas
description: Drive the Atlas Mac app (a Blood window that maps repositories) with real clicks, keys and scrolling in a window that is never shown, and save pictures and on-screen text as proof. Use to verify any change to what Atlas draws, how it reacts, its map text or its MCP server, before calling it done.
---

# Verify Atlas

Atlas is one window: an overview of repositories, a repository (cut open to its ways out, or whole), a box and its files. `atlas drive` runs the same drawing and the same reactions as the window, on the real renderer, without opening one. It takes no focus, needs no macOS permission, and several can run at once.

**Never verify with `osascript`, `CGEvent`, `screencapture`, or by opening `./atlas`.** They take the screen from the user. A flow the driver cannot reach is unverified: say so.

Read [`features/README.md`](features/README.md), then the feature file that matches the change.

## Launch

```sh
.claude/skills/verify-atlas/scripts/launch.sh     # prints RUN_DIR=<repo>/.verify/<time>
```

It builds this checkout into `RUN_DIR`, never over `./atlas`, which the user may be running. Nothing stays running. After a code change, launch again.

## Doctor

```sh
.claude/skills/verify-atlas/scripts/doctor.sh "$RUN_DIR"
```

It fails when the code is newer than the build, when nothing is drawn, or when the process registers as a visible app.

## Drive

```sh
.claude/skills/verify-atlas/scripts/flows.sh "$RUN_DIR"             # every flow, side by side
.claude/skills/verify-atlas/scripts/flows.sh "$RUN_DIR" file view   # only these
.claude/skills/verify-atlas/scripts/agent-edit.sh "$RUN_DIR"        # an agent edits an open map
.claude/skills/verify-atlas/scripts/reread.sh "$RUN_DIR"            # the code changes under an open map
.claude/skills/verify-atlas/scripts/drive.sh "$RUN_DIR" my-check <<'STEPS'
tile shop-api
see Only what leads outside
shot cut-open.png
STEPS
```

Each drive gets its own map folder and its own copy of two sample repositories, `shop-web` and `shop-api` in `fixture/`. `REPOS="/path/a /path/b"` before `drive.sh` reads real ones instead.

| Step | Does |
|---|---|
| `tile NAME` | Clicks a name drawn on the map: a repository, a box, a file, a service |
| `click LABEL` | Clicks any other text: a tab, a button, a search result |
| `icon SYMBOL` | Clicks an icon by its SF Symbol: `plus #2` (zoom in, after the one of Add project), `minus`, `viewfinder` (fit), `arrow.up.left` (out of a box) |
| `at X Y` | Clicks a point of the 1440 x 900 window |
| `point NAME` | Moves the pointer to a tile |
| `key NAME` | `escape` `enter` `backspace` `up` `down` `left` `right`, `shift+left`, or one character |
| `type TEXT` | Types into the focused field |
| `wheel DY [TIMES]` | Scrolls at the pointer. Negative zooms in |
| `drag DX DY` | Presses at the pointer and pulls |
| `folders PATH...` | Sets what the Mac's folder window answers the next time `Add project` opens it. No path: closed without picking |
| `see TEXT`, `gone TEXT` | Fails unless the text is, or is not, on screen |
| `text` | Prints every text and icon on screen with its place. Start here when a step finds nothing |
| `shot FILE` | Saves a PNG in the drive's folder |
| `size W H`, `wait MS` | Resizes the window, lets it run |

The first failed step ends the drive with exit code 1. A name that is on screen twice, such as a tab and a line in the notes, needs its number: `click shop-web #1`. Each step waits until nothing moves.

## Evidence

`RUN_DIR/<drive>/` holds `steps.log` and the pictures. A proof:

- drives the path a reader takes, with `see` before and after the action that changed;
- has a picture of the result **that you opened and looked at**. `see` reads text, so it cannot tell a wrong colour, a crossed line or an overlap;
- for something saved (notes, theme), also shows the file in `RUN_DIR/<drive>/home`;
- for a change of looks, has the same steps on `origin/main` as the before picture. From a commit older than `atlas drive`, there is none.

Not covered, so report it as unverified: the Mac's folder window, how smooth a movement looks, the title bar, full screen, and trackpad gestures.

## Cleanup

```sh
.claude/skills/verify-atlas/scripts/cleanup.sh "$RUN_DIR"
```

It removes the build, the sample copies and the map folders, and keeps logs and pictures. Copy what you need out of `home` first. Leave any other running `atlas` alone.
