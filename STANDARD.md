# AI-Native CLI Standard (`krwg-tap` v1)

This document defines the shared contract for **Wang (`.wg`)** and **Kara (`.kr`)** CLI tools published in `karawangdev/krwg-tap`, so both humans and AI agents get fast, predictable, low-token tools.

## 1. CLI Contract
- **`-h` / `--help`**: concise (≤ 10 lines). Start with `usage: <name> <args> [flags]`.
- **`-v` / `--version`**: single line: `<name> <semver>`.
- **`-j` / `--json`**: emit valid JSON to `stdout` with no ANSI colors or banners.
- **Exit codes**: `0` success, `1` runtime/input error, `2` invalid usage/flags.
- **Errors**: print to `stderr` as `<name>: <short reason>`.
- **TTY safety**: disable ANSI colors automatically when stdout is not a TTY.

## 2. Resource Budget
- **Single native binary**, zero external runtime (`pip`, `npm`, `venv`, etc.).
- Target **≤ 100 KB** stripped for general CLI utilities, **≤ 5 ms** cold startup.

## 3. Package Manifest (`pkgs/<name>.pkg`)
Required keys: `name`, `repo` (`https://`), `lang` (`wg` | `kr`), `build` (`make` | `auto` | `example:...`), `desc`.  
Optional keys: `version`, `license`, `author`, `homepage`, `ai_hint` (one line describing when an AI agent should choose this tool).

## 4. Verification
- Provide a reproducible offline smoke test (`make test`).
- Run `sh scripts/validate.sh` before opening a Pull Request.
