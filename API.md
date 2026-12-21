# `json_path` API

Namespace: `json_path`

## Types

- `struct Match { start: i64, stop: i64 }`

## Public Functions

- `path_diagnostic(rc: i64) -> const u8[:]` — Returns a human-readable error message for status code `rc`.
- `is_valid_query(query: const u8[:]) -> bool` — Validates JSONPath query syntax (`$`, `.key`, `["key"]`, `[idx]`, `[*]`, `.*`).
- `select_nodes(src: const u8[:], query: const u8[:], limit: i64, out: Match[>..]&, path: u8[>..]&, offset: i64&) -> i64` — Evaluates `query` against JSON `src` with nesting limit `limit`, appending matching byte spans to `out`.
- `select_first(src: const u8[:], query: const u8[:], limit: i64) -> i64, i64, i64` — Returns `(start, stop, rc)` for the first matching node, or `(-1, -1, rc)`.
- `exists(src: const u8[:], query: const u8[:], limit: i64) -> bool` — Returns `true` if `query` matches at least one node in `src`.
- `count_matches(src: const u8[:], query: const u8[:], limit: i64) -> i64, i64` — Returns `(count, rc)` for all nodes matching `query`.
