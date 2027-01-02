# Frax's Safe `0xb1748c79`: what three owner keys can do to the tokens

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02.

The Safe needs three of its five owners, all plain keys. It is `owner_address` of FRAX and FXS, and the only admin of Frax's two-day timelock `0x8412ebf45bac1b340bbe8f318b928c466c4e39ca`.

| Token | All of it, at the block | What three forged keys do | Wait |
|---|--:|---|---|
| FRAX `0x853d955a` | 219.0M, $217.2M | `addPool` names a new minter, which mints 1 billion FRAX | none |
| FXS `0x3432b6a6` | 99.7M, $28.9M | the same minter mints 100 million FXS | none |
| frxETH `0x5e842234` | 59,890, $91.6M | `addMinter` through the timelock; the new minter mints 1 million frxETH | two days |
| sfrxUSD `0xcf62f905` | 23.9M, $29.4M | owns the ProxyAdmin, so it can replace the token's code. Read, not run | none |

These are the sizes of whole tokens, an upper bound for what holders lose, never what an attacker gets. In the run 200 million made-up FRAX buy 119,787 of the 119,804 USDC in Curve's FRAX/USDC pool. How much real money can be bought with made-up tokens elsewhere wasn't counted. Prices: DefiLlama for the block's time.

The lending pairs are a separate run, `../fraxlend-pairs/`: $12.56M.

`controlled.txt` lists the contracts that name the Safe (`SAFE`), its timelock (`2DAY`), or the next two: a second Safe and its one-day timelock.

**The second Safe**, `0xffffff4f3bac444b2c0ecf2a1840d018be783937`, needs four of seven owners. The same five people's keys are among the seven. It owns frxUSD (80.9M, $80.9M) and the contracts that hold frxUSD's reserves: 15,968,121 BUIDL, 11,689,405 WTGXX and 788,482 USTB. It has no card. Nothing about it was run yet.

Run: `FraxTokens.t.sol`, output in `run.txt`. The real owners, two keys and a stranger are refused; before the two days are over, the timelock refuses too.
