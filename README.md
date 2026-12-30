<p align="center">
  <img src="assets/logo.png" width="560" alt="The Red Blood logo">
</p>

<p align="center"><b>Complete port of <a href="https://github.com/KnightShadows/Igris">Igris</a> written in 100% <a href="https://blood-lang.org/">Blood</a>.</b></p>

<p align="center">
  <em>Intelligent cross-platform package, media, safety, and system management CLI — zero C++, zero separate Rust DLL, zero external dependencies.</em>
</p>

<p align="center">
  <a href="assets/itrb-intro.mp4">
    <img src="assets/itrb-poster.png" width="840" alt="Watch the itrb introductory video (1080p, 45s)">
  </a>
  <br>
  <sub><b>&#9654; Watch the 1080p introductory video</b> (<code>assets/itrb-intro.mp4</code> &mdash; 45s, Full HD with original soundtrack)</sub>
</p>

## Why Blood?

The original [Igris](https://github.com/KnightShadows/Igris) combined C++20, a separate Rust `igris-safe` shared library, and SQLite. **The Red Blood** unifies the entire project into a **single memory-safe Blood binary**:

- **Built-in safety core (`src/safe.blood`):** pure-Blood FIPS 180-4 **SHA-256**, strict **URL validation**, **Zip-Slip path-traversal protection**, **reserved Windows device name blocking**, filename sanitization, and installer detection — replacing `igris-safe.dll`.
- **Cross-platform:** works on **Windows**, **Linux**, and **macOS** (`cmd.exe`/`where.exe` vs `sh`/`which`).
- **Zero external dependencies:** built strictly on Blood's standard library (`std.sys`, `std.json`, `std.bytes`, `std.path`, `std.text`).

## Install

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/KnightShadows/The-Red-Blood/main/install.ps1 | iex
```

**Linux / macOS:**
```sh
curl -fsSL https://raw.githubusercontent.com/KnightShadows/The-Red-Blood/main/install.sh | sh
```

## Quick Start

```sh
itrb doctor
itrb sources
itrb search ripgrep --online
itrb install Microsoft.VisualStudioCode
itrb hash path/to/file.exe
itrb deps check
itrb env doctor --dry-run
itrb profile create developer "Dev environment"
itrb fetch -s https://api.github.com/zen
itrb mcp
```

## Commands

| Command | Description |
| --- | --- |
| `itrb doctor` | Health check for safety core, DB, package sources, and runtimes |
| `itrb sources` | Auto-detect `winget`/`scoop`/`choco`/`brew`/`apt`/`dnf`/`pacman`/`flatpak` + GitHub |
| `itrb search <query> [--online]` | Search system package manager with GitHub API fallback |
| `itrb install <pkg\|url\|file>` | Install & track packages, URLs, or local installers |
| `itrb install-file <path\|url>` | Safe installer runner (`.msi`/`.exe`/`.zip`/`.ps1`/`.sh`, `--sha256`, `--allow-script`) |
| `itrb uninstall\|upgrade\|list\|info\|outdated\|sync` | Full package lifecycle & JSONL tracking database |
| `itrb deps <check\|tree\|why\|reverse\|cleanup>` | System runtime scanner (protects pre-existing runtimes) |
| `itrb env <path\|doctor\|clean\|get\|add-path>` | Cross-platform `PATH` auditor (`--dry-run`) |
| `itrb sys <info\|disk\|ports\|ps\|kill\|services\|startup\|fw\|ip\|clean>` | System utilities |
| `itrb db <status\|backup\|restore>` | Local package/history database management |
| `itrb profile <list\|create\|add\|remove\|show\|install\|export\|import\|delete>` | Reproducible JSON profiles |
| `itrb history [--json]` | Operation history log |
| `itrb hash <file>` | Pure-Blood FIPS 180-4 SHA-256 file hash |
| `itrb fetch <url> [opts]` | HTTP/HTTPS CLI (safe URL validation, batch `--urls`, `-o`, `-X`, `-d`, `-H`, `-I`, `-f`) |
| `itrb web <query>` | DuckDuckGo Instant Answer lookup |
| `itrb image\|pdf\|video <search\|download>` | Media search & download (Openverse, arXiv, direct URLs, `yt-dlp`) |
| `itrb git\|js\|npm\|py\|pip\|uv\|cpp\|beru\|rs\|cargo` | Fastest ecosystem runner (`bun`/`uv`/`beru`/`cargo`) |
| `itrb new <blood\|rs\|py\|js\|cpp> <name>` | Project scaffolder |
| `itrb completions <pwsh\|bash\|zsh\|fish>` | Shell tab-completion generator |
| `itrb mcp` | Stdio JSON-RPC 2.0 MCP server for AI agents |

## Project Layout

```text
package.blood
src/
  main.blood         CLI router, doctor, hash, history, self-update
  types.blood        Domain structs
  util.blood         Cross-platform shell/process runner, JSON, I/O helpers
  safe.blood         Pure-Blood igris-safe (URL, Zip-Slip, sanitize, SHA-256)
  db.blood           Local JSONL package, history & profile database
  sources.blood      Multi-source package manager detection
  winget.blood       Package search/install/uninstall/upgrade/list/info/outdated
  deps.blood         System runtime scanner & ownership protection
  env.blood          PATH & environment auditor
  profiles.blood     Reproducible JSON profiles
  installer.blood    Universal installer with SHA-256 & --allow-script guard
  net.blood          HTTP/HTTPS fetch & web lookup
  media.blood        Image, PDF & video search/download
  toolchains.blood   Fastest ecosystem runner & project scaffolder
  sys.blood          Cross-platform system utilities
  completions.blood  Shell completions (pwsh/bash/zsh/fish)
  mcp.blood          Stdio JSON-RPC 2.0 MCP server
test/
  safe_tests.blood   Security & NIST FIPS 180-4 SHA-256 test vectors
  core_tests.blood   DB, profile, PATH & URL tests
```

## Build & Test

Requires Blood `0.0.25+`:

```sh
blood check
blood lint
blood test --engine native
blood build itrb.main -o itrb.exe
```

## License

Copyright (c) 2026 KnightShadows Org. Dual-licensed under your option of:

- **MIT License** ([`LICENSE-MIT`](LICENSE-MIT))
- **Apache License, Version 2.0** ([`LICENSE-APACHE`](LICENSE-APACHE))

SPDX identifier: `MIT OR Apache-2.0`
