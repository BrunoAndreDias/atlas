# Atlas verification map

What a reader can do in Atlas and how to prove it. Every step runs through `scripts/drive.sh` on the two sample repositories unless a file says otherwise. In `fixture/`, `shop-web` calls `/api/orders` in `shop-api`, and `shop-api` has one way out, to SQLite.

A file with a flow names it: run it with `scripts/flows.sh "$RUN_DIR" <name>`. When a change alters what a flow expects, change the flow in the same pull request.

- [Overview](overview.md): repositories, the calls between them, pointing at one
- [Add project](add-project.md): picking a folder to put on the map
- [Repository](repository.md): cut open to its ways out, or all its boxes
- [File](file.md): what a file is, and what depends on it
- [Search](search.md): finding a box, a file or a repository
- [View](view.md): zoom, pan, notes, theme, window size, reading the code again
- [Agent edits](agent-edits.md): the MCP server, and an open window that follows
- [Command line](command-line.md): `add`, `map`, `picture`

Report the feature IDs you drove. One entry point does not prove another.
