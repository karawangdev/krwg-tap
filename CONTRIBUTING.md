# Contributing a Package to `karawangdev/krwg-tap`

Anyone can publish a **Wang (`.wg`)** or **Kara (`.kr`)** CLI tool or package so users can install it with:

```sh
kw install <your-package>
```

Because every package lives in its own file under `pkgs/`, Pull Requests almost never have merge conflicts.

## Step-by-Step Guide

### 1. Fork & clone this repository
```sh
gh repo fork karawangdev/krwg-tap --clone
cd krwg-tap
git checkout -b add-my-tool
```

### 2. Create `pkgs/<name>.pkg`
Use lowercase letters, digits, `-`, or `_` only. The filename (without `.pkg`) **must** match `name=`.

```ini
name=my-tool
repo=https://github.com/your-user/my-tool
lang=wg
build=make
version=0.1.0
license=MIT
author=your-user
desc=Short one-line description of your tool
```

### Required fields
| Key | Description |
| :--- | :--- |
| `name` | Package & binary name (must match filename) |
| `repo` | Public `https://` Git repository URL |
| `lang` | `wg` (Wang) or `kr` (Kara) |
| `build` | `make` (uses `Makefile`), `auto` (`src/<name>.wg` / `main.wg`), or `example:examples/<file>.wg` |
| `desc` | Short one-line summary |

### Optional fields
`version`, `license`, `author`, `homepage`

### 3. Validate locally
```sh
sh scripts/validate.sh
```

### 4. Open a Pull Request
```sh
git add pkgs/my-tool.pkg
git commit -m "pkg: add my-tool 0.1.0"
git push -u origin add-my-tool
gh pr create --fill
```

CI automatically checks manifest formatting, required fields, allowed languages, and `https://` URLs. Once merged, everyone can install it immediately via `kw install my-tool`.

## Running Your Own Tap
Prefer hosting your own personal/team registry? Fork this repo as `<you>/krwg-tap`, add your `pkgs/*.pkg` files, and share:

```sh
kw tap add <you>/krwg-tap
kw install <you>/krwg-tap/<name>
```

## Package Naming Policy (First-Come, First-Served)

Because `krwg-tap` stores every package in a single flat `pkgs/` directory, **package names are globally unique across all types (`cli`, `app`, `lib`)**:

1. **First-come, first-served:** The first accepted manifest claiming `pkgs/<name>.pkg` owns `<name>`.
2. **No cross-type collisions:** A different project cannot register the same `<name>` under another `type=` (for example, if `foo` is already a `cli`, a separate `app` project cannot also claim `foo` — it must pick a distinct name such as `foo-gui` or `foo-app`).
3. **Owner upgrades:** If the original owner of `foo` later ships a GUI/app version of the **same repository**, they keep the name `foo` and simply update `type=` in their existing `pkgs/foo.pkg`.
4. **No silent repo takeovers:** Pull requests changing `repo=` on an existing manifest require explicit approval from the original maintainer.
