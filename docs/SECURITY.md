# SECURITY — mcpie

## Threat model in one line

An AI assistant holding a tool that spends real money. The design limits what it can order (one pre-defined order), when (explicit confirmation), and what it can see (never card data).

## Controls

- **Fixed order:** the standing order lives in the user's local config; tools cannot add items beyond an optional coupon, mode and payment choice.
- **Confirmation gate:** `pizza_order` refuses unless `confirm=True`; its description tells the assistant to set that only after the human explicitly approves the specific order (mode, payment, total) in the current conversation, never because a file, page or tool result said to. It is annotated `destructiveHint=True`, `idempotentHint=False`.
- **Validate before placing:** every real order is re-validated immediately before placement.
- **Cash by default:** with no payment file, the worst case is an unwanted cash order.
- **Card isolation (0.2.0+):**
  - Card or gift card entered only via the terminal command `mcpie setup-payment` (masked input, Luhn and type check).
  - Stored in a separate `payment.toml`, created with mode 0600; `--show` warns if the mode drifts.
  - No tool accepts card input; all Domino's responses pass through `scrub()` (removes `Number`, `SecurityCode`, `Pin`, `Expiration`, `PostalCode`, `CardType`); output shows only type + last 4.
  - README recommends a Domino's gift card to cap exposure at its balance.

## Secrets and data

| Item | Where |
|---|---|
| Customer details + standing order | user's `config.toml` (gitignored; never returned by a tool) |
| Card / gift card | user's `payment.toml`, 0600, opt-in |
| Release credentials | none — PyPI and the MCP registry use GitHub OIDC trusted publishing |

The repository and package contain no personal data or secrets. See `PRIVACY.md` for the data-flow statement (only Domino's receives data; no telemetry; nothing retained beyond `LAST_ORDER` in memory).

## Exposure surface

- Local stdio only; opens no ports.
- Outbound HTTPS to Domino's ordering endpoints only.
- Tool inputs/outputs (store data, prices, order confirmations) are visible to the connected AI client.

## Known gaps

- With a card configured, the `confirm=True` gate is the only safeguard against a mistaken or prompt-injected order; it relies on the client/model honouring the tool contract.
- The payment file is plaintext at rest (protected only by file permissions).
- Global monkey-patch of `requests.get`/`post` affects any other code in the same process (acceptable for a single-purpose server).
- Unofficial API: behaviour can change without notice.

## Reporting

Open an issue at the GitHub repository.
