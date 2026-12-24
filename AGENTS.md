This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).
Verify a change to the window with `.claude/skills/verify-atlas`. It drives a window that is never shown: do not open `./atlas` or bring it to the front to test it.

Each folder under `src/` is one namespace and one deep module:

- `notes`: the lines an agent writes about the map, and their text form.
- `code`: reads repositories and builds the graph of files, boxes, links and ways out.
- `store`: the map folder in `~/.atlas`.
- `map`: lays a graph out as screens and moves between them.
- `window`: the Mac window, what it draws and how it reacts, and `atlas drive`.
- `agent`: the MCP server and the map as text.

Make a new top-level item `priv` unless another folder needs it. `layout_tests.blood` holds this and which folder may use which.
`blood map src/<folder> --sig` prints what a folder shows the others.
