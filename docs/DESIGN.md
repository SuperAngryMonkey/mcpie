# DESIGN — mcpie

## Shape

A small Python package (`src/mcpie/`, ~1,000 lines) built on the `mcp` SDK, `pizzapi` and `requests`. Transport is **stdio**: the MCP client launches `mcpie` (or `mcpie-pizza`) as a local child process. No server component, no database, no telemetry.

| Module | Role |
|---|---|
| `server.py` | The six MCP tools, tool annotations, `LAST_ORDER` (in-memory only), `main()` which also dispatches the `setup-payment` CLI. |
| `config.py` | Loads the user's TOML config: `MCPIE_CONFIG`, else `~/.config/mcpie/config.toml`, else `./mcpie.toml`. Holds the browser User-Agent string. |
| `dominos.py` | Everything that talks to Domino's: store locator, menu search, coupons, order build/validate/price/place, reachability. Contains the `pizzapi` workarounds. |
| `payment.py` | Card/gift-card file (`MCPIE_PAYMENT`, default next to the config as `payment.toml`), Luhn and card-type checks, payment block construction, `scrub()` for responses, the interactive `setup-payment` CLI. |

## Tools

| Tool | Hint | Effect |
|---|---|---|
| `pizza_status` | read-only | config present? store reachable? |
| `pizza_find_store` | read-only | nearest stores for the configured address |
| `pizza_menu(query)` | read-only | search live menu for product/topping codes |
| `pizza_specials(mode)` | read-only | live coupons, cheapest first |
| `pizza_dryrun(coupon, mode, pay)` | read-only | build + validate + price; returns `due`; never places |
| `pizza_order(confirm, coupon, mode, pay)` | destructive, non-idempotent | refuses unless `confirm=True`; builds, **re-validates**, places, records `LAST_ORDER` |

## Order flow

1. Resolve `mode` (carryout/delivery) and `pay` (cash/card/giftcard) from arguments or config defaults.
2. Build the order from the config's standing order at the configured store (delivery store resolved via the locator or `delivery_store_id`), optional coupon.
3. Validate with Domino's (catches store closed, item unavailable, code drift).
4. Compute `due` (quote, plus delivery fee and configured tip for delivery).
5. On `pizza_order` only: place directly (not via `pizzapi`'s `Order.place()`, which resets payment to cash). The response is passed through `scrub()` before anything is returned.

## `pizzapi` workarounds (`dominos.py`)

- `requests.get`/`post` are wrapped to inject a browser User-Agent (Domino's rejects the library's default); patched **before** `pizzapi` is imported.
- Menu categorisation tolerates orphan product references (coupon-only products crashed the parser).
- Other quirks noted in README: the `options=` no-op and placement resetting payments.

## Key decisions

- **A button, not a cart:** the order is defined once in a local file; the assistant cannot compose arbitrary orders.
- **Cash carryout by default;** card is opt-in and entered only in a terminal, never through a tool.
- **Confirmation gate in the tool contract** (`confirm=True` only after explicit human approval in the conversation).
- **Local only:** must run from a residential IP; hosting it remotely is unsupported.
- **Distribution name `mcpie-pizza`** because PyPI refused `mcpie`.
