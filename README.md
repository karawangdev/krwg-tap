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

## Manifest Format

```ini
name=mdlp
repo=https://github.com/madnaen/mdlp
lang=wg
build=make
version=0.3.0
license=MIT
author=madnaen
desc=Fast 51KB multi-platform media downloader (YouTube, TikTok, X, IG, HLS)
```

## License

MIT — see [LICENSE](LICENSE).
