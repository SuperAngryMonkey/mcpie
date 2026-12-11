# Changelog — mcpie

Format loosely follows Keep a Changelog 1.1. Reconstructed on 2026-12-09 from git history and GitHub release titles.

## [Unreleased]
- **Docs:** CLAUDE.md (2026-12-09); HANDOFF, docs/DESIGN, OPERATIONS, SECURITY and CHANGELOG added.

## [0.2.0] — 2026-10-29 (released 2026-10-30) — "delivery and opt-in card payment"
- **Added:** `mode` (`carryout` | `delivery`) and `pay` (`cash` | `card` | `giftcard`) arguments on `pizza_dryrun`, `pizza_order`, `pizza_specials`; defaults unchanged (carryout + cash).
- **Added:** `mcpie setup-payment [--show | --clear]` terminal command: masked prompts, Luhn/type check, writes a separate `payment.toml` with mode 0600. No MCP tool accepts or returns card data.
- **Added:** every Domino's response is scrubbed of card fields before reaching the assistant.
- **Added:** delivery store auto-resolved from the store locator (or `delivery_store_id`); address type/unit; configurable delivery tip; `pizza_dryrun` returns `due`.
- **Fixed:** card payments were reset to cash by `pizzapi`'s `Order.place()`; placement now bypasses it.
- **Docs:** README, PRIVACY, manifest and `server.json` updated for the new trust story.

## 2026-08-21
- **Changed:** copyright holder named as 800 Pound Gorilla Inc.

## 2026-08-16
- **CI:** GitHub Actions bumped off the deprecated Node 20 runtimes.

## [0.1.2] — 2026-08-15 — "annotated, iconed, and privacy-policied"
- **Added:** `.mcpb` manifest for one-click Claude Desktop install (uvx-based, requires uv); icon; tool annotations.
- **Added:** `PRIVACY.md`, `privacy_policies` in the manifest, README privacy section, explicit data-retention statement.

## [0.1.1] — 2026-08-15 — "now in the MCP registry"
- **Added:** `server.json`, OIDC MCP-registry publish job, `mcp-name` ownership proof; registry description under 100 chars.
- **Changed:** PyPI upload uses `skip-existing` so a release can be re-cut.

## [0.1.0] — 2026-08-15 — "the pizza button goes public"
- **Added:** initial release: `pizza_status`, `pizza_find_store`, `pizza_menu`, `pizza_specials`, `pizza_dryrun`, `pizza_order` (gated on `confirm=True`); cash carryout; local TOML config.
- **Changed:** PyPI distribution named `mcpie-pizza` (briefly `pizza-button`); trusted-publishing workflow added.

## 2026-12-11
- Added `scripts/build-mcpb.sh` (validate, pack, optional `--upload` to the release). `.mcpbignore` now excludes docs/, scripts/, CLAUDE.md, HANDOFF.md so the bundle matches the published 0.2.0 asset exactly.
