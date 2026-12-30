<p align="center">
  <img src="assets/logo-banner.png" width="640" alt="Blood Anything">
</p>

<p align="center"><b>Differential migration and verification harness for porting code to Blood.</b></p>

<p align="center">
  <a href="assets/blood-anything-demo.mp4">
    <img src="assets/blood-anything-poster.png" width="840" alt="Watch the Blood Anything launch video (1080p, 58s)">
  </a>
  <br>
  <sub><b>&#9654; Watch the 1080p launch film</b> (<code>assets/blood-anything-demo.mp4</code> &mdash; 58s, Full HD with original soundtrack)</sub>
</p>

**Blood Anything** is a fast, local-first CLI tool and coding-agent skill written in **100% Blood**. It helps you migrate functions from **Rust**, **Python**, and **TypeScript/JavaScript** into the [Blood](https://github.com/anomalyco/blood) language with deterministic replay, hash-accelerated diffing, and SplitMix64 differential fuzzing.

No telemetry, no accounts, and no mandatory cloud calls.

## Key Engineering Highlights

- **64-bit FNV-1a fast-path diffing:** skips byte-by-byte comparison when normalized lengths and hashes match; separates the mismatch scan from line/column calculation.
- **Zero-allocation risk bitmasks:** static analyzer encodes portability risks (`async`, `net`, `fs`, `process`, `unsafe`, `ffi`, `dynamic`) as a single `u32` bitmask per file — zero per-function vector cloning.
- **SplitMix64 differential fuzzing:** generates reproducible boundary and randomized inputs to catch incomplete implementations that pass seed cases.
- **Zero-dependency Blood stdlib:** built entirely on Blood's standard library (`std.sys`, `std.json`, `std.perf`, `std.bytes`, `std.path`, `std.text`).

## Quick Start

```sh
blood-anything doctor
blood-anything analyze .
blood-anything bridge . src/tags.ts normalizeTag
# add representative cases to blood/normalizeTag/inputs.jsonl
blood-anything record blood/normalizeTag
# implement blood/normalizeTag/src/port.blood
blood-anything diff blood/normalizeTag
blood-anything fuzz blood/normalizeTag --count 20
blood-anything gate blood/normalizeTag --fuzz 20
blood-anything bench blood/normalizeTag --iters 3
```

## Commands

| Command | Purpose |
| --- | --- |
| `doctor` | Checks `blood`, `clang`, `lld-link`, `node`, `python3`/`python`, `rustc`, `cargo` |
| `analyze <repo>` | Scans Rust, Python, and TypeScript/JS files, ranks candidates with risk bitmasks |
| `bridge <repo> <file> <fn>` | Scaffolds a Blood package, driver script, `manifest.json`, and `inputs.jsonl` |
| `record <port_dir>` | Captures reference behavior from `inputs.jsonl` into `cases.jsonl` |
| `diff <port_dir>` | Replays `cases.jsonl` using FNV-1a fast-path matching and line/col mismatch reports |
| `fuzz <port_dir>` | Runs SplitMix64-generated inputs against both reference and Blood port |
| `gate <port_dir>` | Verifies `cases.jsonl`, `blood check`, `blood lint`, `blood test`, `diff`, and `fuzz` |
| `bench <port_dir>` | Times reference vs Blood port across recorded cases |
| `selftest` | Runs the built-in `normalizeTag` differential verifier self-test |

## Supported Source Languages

- **Rattle** (`.rt`, `.rattle`) — detects `requires`/`ensures`/`proof` contracts (maps cleanly to Blood contracts)
- **Rust** (`.rs`)
- **Python** (`.py`)
- **TypeScript / JavaScript** (`.ts`, `.tsx`, `.js`, `.jsx`, `.mjs`, `.cjs`)
- **Go** (`.go`), **Zig** (`.zig`), **C / C++** (`.c`, `.h`, `.cc`, `.cpp`, `.cxx`, `.hpp`)
- **Java** (`.java`), **Kotlin** (`.kt`), **C#** (`.cs`), **Ruby** (`.rb`), **PHP** (`.php`), **Swift** (`.swift`), **Lua** (`.lua`)
- **R** (`.r`, `.R`) and **SQL** (`.sql` — maps cleanly to Blood's `sql`, `sql.sqlite`, and `sql.pg` packages)
- **Any Programming Language** via `--lang cli` and any executable `original_cmd` in `manifest.json`

## Agent Skill

See [`skills/blood-anything/SKILL.md`](skills/blood-anything/SKILL.md) for coding-agent instructions.

## Build & Test

Requires Blood `0.0.25+` (and LLVM + MSVC Build Tools on Windows):

```sh
blood check
blood lint
blood test
blood build blood_anything.main -o blood-anything.exe
```

## License

Copyright (c) 2026 KnightShadows Org. Dual-licensed under your option of:

- **MIT License** ([`LICENSE-MIT`](LICENSE-MIT))
- **Apache License, Version 2.0** ([`LICENSE-APACHE`](LICENSE-APACHE))

SPDX identifier: `MIT OR Apache-2.0`
