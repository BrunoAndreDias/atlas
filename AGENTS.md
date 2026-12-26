This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).
To release, set the new version in `package.blood`, `lib/package.blood`, `src/agent/mcp.blood` and the README's `tag:`, merge, then run `gh release create vX.Y.Z --target main --generate-notes`. While Atlas is `0.x`, raise the middle number when a `lib/` function, a command, an MCP tool, the notes format or the Blood version changes in a way that breaks users, and the last number for anything else. Never move a published tag.
Verify a change to the window with `.claude/skills/verify-atlas`. It drives a window that is never shown: do not open `./atlas` or bring it to the front to test it.

Each folder under `lib/` and `src/` is one namespace and one deep module.

`lib/` is the package `atlas`, which other Blood projects can depend on without the app. It reads files and runs tasks, nothing else:

- `notes`: the lines an agent writes about the map, and their text form.
- `code`: reads repositories and builds the graph of files, boxes, links and ways out.
- `map`: lays a graph out as screens and moves between them.

`src/` and `main.blood` are the package `atlas.app`, the Mac app:

- `store`: the map folder in `~/.atlas`.
- `window`: the Mac window, what it draws and how it reacts, and `atlas drive`.
- `agent`: the MCP server and the map as text.

Make a new top-level item `priv` unless another folder needs it. `layout_tests.blood` holds this and which folder may use which. `blood check` does not hold `lib/` to its own package, so the test also does that.
`blood map lib/<folder> --sig` prints what a folder shows the others.
