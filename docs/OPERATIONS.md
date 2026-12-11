# OPERATIONS — mcpie

## Run locally

```bash
python3.12 -m venv .venv && . .venv/bin/activate     # Python >= 3.11
pip install -e .
cp config.example.toml ~/.config/mcpie/config.toml   # then fill in name, address, store, order
mcpie                                                # serves MCP on stdio (normally the client starts it)
```

End users: `uvx mcpie-pizza` in the MCP client config (see README), or the `.mcpb` bundle in Claude Desktop.

## Configuration (names only)

| Item | Default / variable |
|---|---|
| Config file | `MCPIE_CONFIG`, else `~/.config/mcpie/config.toml`, else `./mcpie.toml` (all gitignored) |
| Payment file | `MCPIE_PAYMENT`, else `payment.toml` beside the config; written only by `mcpie setup-payment`, mode 0600 |
| Keys in config | see `config.example.toml` (customer details, address, store id, standing order, default mode/payment, delivery tip, optional `delivery_store_id`) |

Payment CLI: `mcpie setup-payment` (enter), `--show` (type + last 4, file mode check), `--clear` (back to cash).

## Testing

There is no test suite. Safe checks: `pizza_status`, `pizza_find_store`, `pizza_menu`, `pizza_specials`, `pizza_dryrun`. **`pizza_order` with `confirm=True` places a real order** (and charges a configured card).

## Release (maintainer only — do not run casually)

1. Bump `version` in `pyproject.toml`, `manifest.json` and both fields in `server.json`; add a `docs/CHANGELOG.md` entry.
2. Commit, tag `vX.Y.Z`, push, then **publish a GitHub release** for the tag. `.github/workflows/publish.yml` triggers on `release: published` and runs: build → PyPI via Trusted Publishing (environment `pypi`, `skip-existing`) → MCP registry via `mcp-publisher` with GitHub OIDC. No tokens are stored anywhere.
3. `.mcpb` bundle: built from `manifest.json` with `.mcpbignore` exclusions; the build/upload step is not scripted in the repo.

## Troubleshooting

- **403 / CAPTCHA from Domino's** — running from a datacenter/cloud IP; run on a residential connection.
- **"config not found"** — check `MCPIE_CONFIG` or the default paths above.
- **Menu/product code errors on dryrun** — Domino's changed codes; re-run `pizza_menu` and update the config.
- **Order placed as cash despite `pay=card`** — would indicate a regression of the 0.2.0 fix (placement must bypass `Order.place()`).
- **`--show` warns the file mode isn't 0600** — `chmod 600` the payment file.
- **Breakage after a Domino's site change** — the API is undocumented; inspect `dominos.py` workarounds first.

## Backup

Nothing server-side. The user's config and payment files are theirs; deleting them removes all state.

## Claude Desktop bundle (.mcpb)

`scripts/build-mcpb.sh` validates `manifest.json`, checks its version matches `pyproject.toml`, and packs `mcpie.mcpb` (contents controlled by `.mcpbignore`: LICENSE, PRIVACY.md, README.md, config.example.toml, icon.png, manifest.json). `scripts/build-mcpb.sh --upload` also attaches it to GitHub release `v<version>`, replacing any existing asset.
