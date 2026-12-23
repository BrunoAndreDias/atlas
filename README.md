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

Scroll into a tile or click it to go from all repositories to one, then to a box and its files. Scroll out or press Esc to go back. Coming out of a repository first shows it among its neighbours, and one more step shows the whole map.

![A story in a sample repository, at its third step](docs/flow.png)

In a repository, each box sits left of the boxes it uses. An amber line joins two boxes that call each other. Links that a longer path already shows are hidden until you point at a box.

The first story plays when you enter a repository. A repository without stories plays "Main path", which Atlas works out from the links. "All connections" stops the story.

Click a file and choose "If this changes" to light every file that imports or requests it, directly or through other files. The file stays lit when you go out to the repository. Esc clears it. Atlas does not read test files and can miss a link, so a box without light may still depend on the file.

The window is dark. The button at the top right switches to light, and Atlas remembers the choice.

| Key | Does |
|---|---|
| `/` | Search boxes, files and repositories |
| `+` `-` `0` | Zoom in, zoom out, fit |
| Shift + arrows | Pan |
| `r` | Read the code again |
| Space, `←` `→` | Play or step through a story |

`./atlas map [REPO [BOX]]` prints the map as text. `./atlas picture FILE [REPO [BOX]]` saves an image of it. `./atlas map REPO PATH` lists what depends on one file, and `changes:PATH` at the end of `picture` draws it.

## Let an agent improve the map

```sh
claude mcp add atlas -- "$PWD/atlas" mcp
```

Boxes and links come from the code, so an agent only writes names, grouping and stories. It has two tools:

- `atlas_map` returns the map as short text. A box with more than 24 files lists its folders, and a folder path opens one.
- `atlas_write` saves names, subtitles, icons, notes, link labels and stories. It refuses a line about a box that does not exist and answers with the nearest name.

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
