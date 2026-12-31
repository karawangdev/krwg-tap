# krwg-tap

Official community package registry (**tap**) for [**`krwg` (`kw`)**](https://github.com/karawangdev/krwg) — the launcher and package manager for **Wang (`.wg`)** and **Kara (`.kr`)**.

## Quick Usage

```sh
kw list                                  # browse all packages in krwg-tap
kw search media                          # search by name or description
kw info mdlp                             # inspect package manifest
kw install mdlp                          # install into ~/.local/bin/mdlp
kw update mdlp                           # pull & rebuild (omit name for all)
kw uninstall mdlp                        # remove binary & cached source
```

## Add a Custom Tap

```sh
kw tap add <owner>/<repo>                # register a community tap
kw tap list                              # list active taps
kw install <owner>/<repo>/<package>      # install from a specific tap
kw tap remove <owner>/<repo>             # remove tap
```

## Publish Your Own Package

1. Fork this repository.
2. Add **one file**: `pkgs/<name>.pkg` (see [`CONTRIBUTING.md`](CONTRIBUTING.md)).
3. Run `sh scripts/validate.sh` and open a Pull Request.

Once merged, anyone can install your tool with `kw install <name>`.

## Ecosystem Terminology

| Term | Meaning | Example |
| :--- | :--- | :--- |
| **`std`** | Built-in standard library shipped with the language | `std/json.wg`, `std/jwt.wg` |
| **`Silo`** | External library registry for project dependencies (`wang.toml` + `wang.lock`) | `wang_pkg add ...` |
| **`tool`** | Ready-to-run CLI utility installed into `~/.local/bin` via `kw install` | `mdlp`, `wgrep`, `wjq` |
| **`app`** | GUI, server, security lab, or IoT application | `wterm`, `semu`, `kara-irigasi` |
| **`lib`** | Native runtime or reusable library package | `wgpu`, `wview` |

## Manifest Format

```ini
name=mdlp
repo=https://github.com/madnaen/mdlp
lang=wg
kind=tool
category=media
build=make
version=0.3.0
license=MIT
author=madnaen
desc=Fast 51KB multi-platform media downloader (YouTube, TikTok, X, IG, HLS)
```

## License

MIT — see [LICENSE](LICENSE).
