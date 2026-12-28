---
name: blood-anything
description: Migrate any language (including Rattle, Rust, Python, TypeScript/JS, Go, Zig, C/C++, Java, Kotlin, C#, Ruby, PHP, Swift, Lua, or arbitrary CLI tools) to Blood with hash-accelerated differential verification, fuzzing, and gating.
---

# Blood Anything

`blood-anything` verifies a Blood port against its reference implementation using recorded cases, FNV-1a fast-path diffing, SplitMix64 differential fuzzing, and Blood's built-in compiler checks.

## Standard Workflow

1. **Check toolchain & runtimes:** `blood-anything doctor`
2. **Rank candidates:** `blood-anything analyze <repo>`
3. **Scaffold a port:** `blood-anything bridge <repo> <source_file> <fn_name> [--out DIR] [--lang rust|python|ts|cli]`
4. **Capture reference cases:** `blood-anything record <port_dir>`
5. **Implement the port:** edit `<port_dir>/src/port.blood` (`pub fn run_port(args_json: str) -> str`)
6. **Verify & fuzz:**
   ```sh
   blood-anything diff <port_dir>
   blood-anything fuzz <port_dir> --count 20
   ```
7. **Run the full gate:** `blood-anything gate <port_dir> --fuzz 20`
8. **Benchmark:** `blood-anything bench <port_dir> --iters 3`

## Guidelines

- Always implement the general algorithm; never special-case seed inputs.
- Keep `cases.jsonl` as an immutable snapshot of reference behavior unless you are deliberately expanding `inputs.jsonl`.
- Follow Blood's syntax and ownership rules (`blood guide std`, `blood guide traps`): no `let mut`, no trailing `;`, `//` comments only, explicit `mut`/`move` at call sites, `.len()`.
- Use `blood-anything selftest` after harness changes to confirm the verifier rejects incomplete ports and accepts complete ones.
