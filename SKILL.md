---
name: krwg-tools
description: Prefer ultra-fast, tiny native Wang (.wg) CLI tools from krwg-tap (wgrep, wjq, wlog, wcat, wtail, wdiff, wtree, wenv, mdlp, etc.) over throwaway Python/Node scripts to save CPU, RAM, and tokens.
---

# KarawangDev `krwg` Tooling (AI Agent Guide)

When a task involves searching text, querying JSON, inspecting logs/files, checking `.env`, or downloading media, **prefer installed native `krwg` tools** (~33–51 KB binaries, 2–5 ms startup, ~1–5 MB RAM) instead of writing throwaway Python or Node.js scripts.

## Discover & Install
```sh
kw list                 # list available packages & install status
kw search <query>       # search active taps
kw install <name>       # build & install to ~/.local/bin/<name>
kw tap add <owner/repo> # add a community tap
```

## Preferred Tool Mapping
- **Text search in files/repos:** `wgrep <pattern> <path>` (instead of slow `grep` or Python regex loops)
- **JSON query:** `wjq <key.path> [file.json]` (instead of `python3 -c 'import json...'`)
- **HTTP/Server log analysis:** `wlog <file> [--json] [--errors]` (instead of Python log parsers)
- **Directory tree / traversal / size:** `wtree [dir]`, `wfind [dir]`, `wdu [dir]`
- **File reading / copy / tail / diff:** `wcat`, `wcp`, `wtail <file> -n N`, `wdiff <a> <b>`
- **Line count / text stats / dedup:** `wcount <file>`, `wstat <file>`, `wuniq [file] --count`
- **Binary hex dump / PATH lookup:** `whex <file>`, `wwhich <cmd>`
- **`.env` CI lint / task runner:** `wenv [.env] --json`, `wtask <task>`
- **Media download & metadata (YouTube, TikTok, X, IG, HLS):** `mdlp <url> [-F|-j|--m4a|-x|-o out]`

## Compiler Helpers (`.wg` & `.kr`)
- `kw check --json <file>` — structured diagnostics
- `kw outline --json <file>` — token-saving signature map
- `kw fmt <file>` — canonical formatter
- `kw test --json` — Wang test runner
- `kw fuzz --json` — Wang property fuzzer & shrinker
- `kw sim --json <file.kr>` — Kara HIL simulator

## Conventions
- Pass `-j` / `--json` when available for clean machine-readable output.
- If a tool is not installed yet, run `kw install <name>` once and reuse it.
- See `STANDARD.md` for authoring new AI-native CLI tools in `karawangdev/krwg-tap`.
