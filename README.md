# Atlas

A Mac app that draws how your repositories work and how they call each other. It reads TypeScript, JavaScript and Python. The scanner, the window and the MCP server are written in [Blood](https://blood-lang.org/).

![Three sample repositories and the calls between them](docs/map.png)

## Build

Blood 0.0.20 is a pre-alpha release, so a newer version may not compile this code.

```sh
git clone https://github.com/BrunoAndreDias/atlas.git
cd atlas
blood build atlas.main --release -o ./atlas
```

## Use

```sh
./atlas add ~/code/shop-web ~/code/shop-api
./atlas
```

Click a tile or scroll into it to go from all repositories to one, then to a box and its files. Esc goes back.

The window is dark. The button at the top right switches to light, and Atlas remembers the choice.

| Key | Does |
|---|---|
| `/` | Search boxes, files and repositories |
| `+` `-` `0` | Zoom in, zoom out, fit |
| Shift + arrows | Pan |
| `r` | Read the code again |
| Space, `←` `→` | Play or step through a story |

`./atlas map [REPO [BOX]]` prints the map as text. `./atlas picture FILE [REPO [BOX]]` saves an image of it.

## Let an agent improve the map

```sh
claude mcp add atlas -- "$PWD/atlas" mcp
```

Boxes and links come from the code, so an agent only writes names, grouping and stories. It has two tools:

- `atlas_map` returns the map as short text.
- `atlas_write` saves names, subtitles, icons, notes, link labels and stories.

An open window shows the changes within a second. Notes are saved in `~/.atlas`, never in your repositories.

## What it finds

- Imports between files, including `tsconfig` paths and workspace packages.
- Requests, matched to the route that answers them in the same repository or another one.
- Known services such as SQLite, GitHub or Discord, from packages and web addresses.

A link between two repositories needs a route or package name written in the code. An address built at run time or read from a setting is missed. Add those with `link web > api:orders | calls`.

## Test

```sh
blood test
```

## Contributing

This is a personal project. Only the owner can open issues and pull requests. You are free to fork it.

## License

[MIT](LICENSE)
