# Atlas

A Mac app that draws how your repositories work and how they call each other. It reads TypeScript, JavaScript, Python and Blood. The scanner, the window and the MCP server are written in [Blood](https://blood-lang.org/).

![Three sample repositories and the calls between them](docs/map.png)

## Build

Atlas is built with Blood 0.0.23, a pre-alpha release. `workspace.blood` pins that version, and `blood` downloads it if you have another one.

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

"Add project" at the top of the window does the same as `./atlas add`: pick one or more folders.

Point at a repository on the overview to see its ways out: for each outside service, the steps the code takes from a screen or entry file to the file that reaches it. A plain website does not count as a way out, and test files are not read.

Click a repository with a way out and it opens cut open: only the boxes on those steps, with the box that reaches a service showing its files. "See all boxes" shows the whole map. A repository with no way out opens its whole map at once.

Click a tile to go from all repositories to one, then to a box and its files. Scroll to zoom. Scrolling never opens a tile. Press Esc to go back, or scroll out again once the map fits the window. Coming out of a repository first shows it among its neighbours, and one more step shows the whole map.

In a repository, each box sits left of the boxes it uses, and light runs from the box that uses to the box it uses, more of it where more names are used. An amber line joins two boxes that use each other. Links that a longer path already shows are hidden until you point at a box.

Click a file and choose "If this changes" to light every file that uses it, directly or through other files. The file stays lit when you go out to the repository. Esc clears it. Atlas does not read test files and can miss a link, so a box without light may still depend on the file.

The window is dark. The button at the top right switches to light, and Atlas remembers the choice.

| Key | Does |
|---|---|
| `/` | Search boxes, files and repositories |
| `+` `-` `0` | Zoom in, zoom out, fit |
| Shift + arrows | Pan |
| `r` | Read the code again |

`./atlas map [REPO [BOX]]` prints the map as text, and `./atlas map REPO ways` prints the ways out. `./atlas picture FILE [REPO [BOX]]` saves an image of the map, with `point:REPO` for the overview pointing at a repository and `ways:REPO` for one cut open. `./atlas map REPO unsure` lists the calls that pick a file while they run. `./atlas map REPO PATH` lists what depends on one file, and `changes:PATH` at the end of `picture` draws it.

## Let an agent improve the map

```sh
claude mcp add atlas -- "$PWD/atlas" mcp
```

Boxes and links come from the code, so an agent only writes names, grouping, link labels and short notes. It has two tools:

- `atlas_map` returns the map as short text. A box with more than 24 files lists its folders, and a folder path opens one.
- `atlas_write` saves names, subtitles, icons, notes, link labels and what a file does. It refuses a line about a box that does not exist and answers with the nearest name.

A line such as `file server/db.ts | opens the database` says what a file does. Each step of a way out through that file then shows it, and `file server/db.ts |` takes it back. `atlas_map` lists the files on the ways out, so an agent knows which to describe.

An open window shows the changes within a second. Notes are saved in `~/.atlas`, never in your repositories. A saved line Atlas does not read is kept as it is, after the ones it does.

## What it finds

- Imports between files, including `tsconfig` paths and workspace packages.
- Names one Blood file uses from another. Blood has no imports, so Atlas matches each name to the namespace that declares it.
- Files matched by Vite's `import.meta.glob`, as imports, because Vite turns the pattern into one import for each file.
- Requests, matched to the route that answers them in the same repository or another one.
- Known services such as SQLite, GitHub or Discord, from packages and web addresses.

Some code picks the file to load while it runs, as in `` import(`./songs/${name}.ts`) ``. Atlas cannot follow that, so it draws no link and counts no dependent. `atlas map` and `atlas_map` say it instead:

- `atlas map REPO PATH` adds a `maybe:` line for each call that could load the file, or a file that depends on it. A call counts when the known parts of its path fit.
- A call with nothing known, such as `import(url)`, could load any file. Two or more are given as a number.
- `atlas map REPO unsure` lists every such call.

It reads `import()`, `require()`, `require.resolve()`, and `import_module()` and `__import__()` in Python. In JavaScript and TypeScript, a path made only from constants of the same file is a normal link. The window does not show unsure calls.

In Blood, a method called on a value, as in `cart.total()`, does not say which type it belongs to, so it makes no link by itself. Atlas does not look for requests or services in Blood code. A Blood package taken from Git links to the repository that publishes it, when that is on the map too.

A link between two repositories needs a route or package name written in the code. An address built at run time or read from a setting is missed. Add those with `link web > api:orders | calls`. A link to a whole repository, such as `link web > ui | buttons`, is saved only when the box imports a package of it.

## Use it in another Blood project

The code that reads repositories is a package of its own, in `lib/`. It brings no window and needs only to read files and run tasks. Add it to your `package.blood` with the version you want, then run `blood pkg lock`:

```blood
deps: [
    Dep { name: "atlas", source: .Git { url: "https://github.com/BrunoAndreDias/atlas.git", tag: "v0.1.0", path: "lib" }, caps: [.Fs, .Scheduler] }
]
```

This prints how many files depend on one file, directly or through other files:

```blood
let repo = atlas.code.build("shop", folder, atlas.code.read(folder)?, atlas.notes.read(""))
if repo.file_at("src/cart/price.ts") is .Some(f) { std.sys.Stdio.eprintln("${atlas.map.walk(repo, f).total}") }
```

The app and this package share one version. While it is `0.x`, a new middle number (`0.2.0`) can break your code and a new last number (`0.1.1`) does not. The [releases](https://github.com/BrunoAndreDias/atlas/releases) say what changed.

## Test

```sh
blood test
```

`./atlas drive < STEPS` clicks, types and scrolls in a window that is never shown, and saves pictures of it. The steps and ready flows are in [.claude/skills/verify-atlas](.claude/skills/verify-atlas/SKILL.md).

## Contributing

This is a personal project. Only the owner can open issues and pull requests. You are free to fork it.

## License

[MIT](LICENSE)
