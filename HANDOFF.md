# HANDOFF — mcpie

**State as of 2026-12-09.** Released and public. Current version **0.2.0** (GitHub release 2026-10-30; the publish workflow succeeded). No code changes since; the only later commit is `CLAUDE.md`.

## What it is

A local **stdio** MCP server that places your pre-configured "usual" Domino's order (US/Canada) through the unofficial web-ordering API (via `pizzapi`). Six tools; only `pizza_order` places anything, and only with `confirm=True`. Cash carryout by default; delivery and card / gift-card payment are opt-in since 0.2.0, with card entry possible only through the terminal command `mcpie setup-payment`.

## Where it runs / how it is distributed

- **Source:** GitHub `SuperAngryMonkey/mcpie` (public, MIT, © 800 Pound Gorilla Inc.).
- **PyPI:** `mcpie-pizza` (the bare name `mcpie` is blocked by PyPI's typosquatting filter). Commands `mcpie` and `mcpie-pizza`.
- **MCP registry:** `io.github.SuperAngryMonkey/mcpie` (`server.json`), published by the same workflow.
- **Claude Desktop bundle:** `manifest.json` describes a uvx-based `.mcpb`; a built `mcpie.mcpb` (2026-10-29) sits in the working tree, gitignored.
- **Runtime:** the user's own machine, on a residential connection (Domino's blocks datacenter IPs).

## Recent changes

- **2026-10-29/30 (0.2.0):** `mode` (carryout/delivery) and `pay` (cash/card/giftcard) on dryrun/order/specials; separate 0600 `payment.toml` written only by `mcpie setup-payment`; card fields scrubbed from every Domino's response; delivery store auto-resolved; tip applied; dryrun returns `due`; order placement bypasses `pizzapi`'s `Order.place()` (which resets payment to cash).
- **2026-08-21:** copyright holder set to 800 Pound Gorilla Inc.
- **2026-08-15/16 (0.1.0–0.1.2):** first public release, PyPI name settled, trusted publishing, MCP registry, `.mcpb` manifest, privacy policy, CI action bumps.

## Needs attention / loose ends

- **No tests** in the repo; changes to `dominos.py` / `payment.py` are verified only by live use.
- **No changelog existed** before 2026-12-09; `docs/CHANGELOG.md` is reconstructed from git and release titles. Update it with each release from now on.
- Building the `.mcpb` bundle is not scripted in the repo (`.mcpbignore` + `manifest.json` only). Uploading it as a release asset is likewise manual — whether 0.2.0's bundle was attached is unknown.
- A release needs `pyproject.toml`, `manifest.json` and both `version` fields in `server.json` bumped together.
- Depends on an undocumented Domino's API and on monkey-patching `pizzapi`; expect breakage when Domino's changes its site.

## Where to look

- `README.md` (install, configure, tools, fine print), `PRIVACY.md`, `config.example.toml`.
- `docs/DESIGN.md`, `docs/OPERATIONS.md`, `docs/SECURITY.md`, `docs/CHANGELOG.md`.
- `src/mcpie/server.py` (tools), `dominos.py` (API + quirk workarounds), `payment.py`, `config.py`.
