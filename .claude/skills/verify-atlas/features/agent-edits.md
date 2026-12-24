# Agent edits

An agent names boxes and links over MCP, and an open window follows within a second.

## Sub-features

- `agent-map` returns the map as text.
- `agent-write` saves names and notes in the map folder. A write that fails after adding a repository still says it added it.
- `agent-live` shows them in a window that is already open.

## How to get to it (user POV)

- `claude mcp add atlas -- "$PWD/atlas" mcp`, then ask the agent.

## Driving it with atlas drive

Preconditions: none.

- **Live edit.** `scripts/agent-edit.sh "$RUN_DIR"` opens `shop-web`, renames `Cart` to `Basket` through `atlas mcp`, and requires `Basket` on screen with no click. It prints the saved `shop-web.map`.
- **Read.** `printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"atlas_map","arguments":{}}}' | ATLAS_HOME=<a drive's home> "$RUN_DIR/atlas" mcp`.

## Gotchas

- Always set `ATLAS_HOME` for `mcp`, `add` and `map`. Without it they use the user's own `~/.atlas`.
