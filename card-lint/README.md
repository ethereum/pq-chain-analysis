# Check a batch of cards before it goes to a reader

`lint.py` flags what readers sent our candidates back for in December 2026. A flag is a lead: read the line it names
before you change a card. A card without a flag can still be wrong.

```sh
# every candidate of ours in a checkout of the repository
uv run --with pyyaml python card-lint/lint.py PATH_TO_CHECKOUT
# one batch, with the signer forms read from the node; it prints every flag
ETH_RPC_URL=<node> uv run --with pyyaml python card-lint/lint.py PATH_TO_CHECKOUT triage/a.md triage/b.md --node
```

`--who` picks another finder, `--json FILE` saves the flags, `--held FILE` counts the cards in a JSON map apart
(card id to who holds it). `LINT_CACHE=FILE` keeps what the node answered.

| Kind | What it catches | What it can't see |
|---|---|---|
| 1 amount | An amount or debt on the front that no check shows. "Only in a linked record" means a run's output holds it and no check does | Whether a price is right. A dollar amount passes when the notes work it out and a check reads what is held |
| 2 form | An action that names a signer form the wallet's code, or an owner Safe's code, doesn't have | A wallet whose code sits somewhere other than slot 0, `proxy_of` or a minimal proxy |
| 3 whose | `whose` with no reading in `### Checks`; owners who took out more than they paid in; money passed on, minted or relayed; a funder without a share | Whether a reading is right |
| 4 deposits, $0 held | "Holds users' deposits" on a contract with no value and no balance check above zero | Value the price list leaves out, unless a check reads it |
| 5 words | `project: safe`, our shorthand on the front, links to cards that are gone, a check that names the wrong number of owners | |
| 6 question | A question on a `CRITICAL` or `HIGH` card | Whether a reader could settle it |

On old versions of cards that readers rejected, it flagged the three empty deposit vaults (`contract-1827778e`,
`contract-a27e0cc6`, `contract-c340779f`) and `safe-abf2a7d9`. It can't catch `safe-a711a3a6`, whose front made a claim
about a run that nobody had made.

`held.py` writes the map for `--held`. `held-2026-12-31.tsv` lists the flagged cards we could not touch that day, with who holds each.
