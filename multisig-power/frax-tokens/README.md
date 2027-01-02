# Frax's Safe `0xb1748c79`: what three owner keys can do to the tokens

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02.

The Safe needs three of its five owners, all plain keys. It is `owner_address` of FRAX and FXS, and the only admin of Frax's two-day timelock `0x8412ebf45bac1b340bbe8f318b928c466c4e39ca`.

| Token | All of it, at the block | What three forged keys do | Wait |
|---|--:|---|---|
| FRAX `0x853d955a` | 219.0M, $217.2M | `addPool` names a new minter, which mints 1 billion FRAX | none |
| FXS `0x3432b6a6` | 99.7M, $28.9M | the same minter mints 100 million FXS | none |
| frxETH `0x5e842234` | 59,890, $91.6M | `addMinter` through the timelock; the new minter mints 1 million frxETH | two days |
| sfrxUSD `0xcf62f905` | 23.9M, $29.4M | the Safe owns the ProxyAdmin: new code moves a holder's whole balance to the attacker | none |

These are the sizes of whole tokens, a ceiling for what holders lose, never what an attacker gets. Prices: DefiLlama for the block's time ($0.9915, $0.2901, $1,529.70, $1.2278).

**What made-up tokens redeem today**

| Where | Pays | When |
|---|--:|---|
| frxETH's redemption queue `0x82ba8da4` | 230.87 ETH, all it held | two days for the timelock, then 30 days for the ticket |
| frxETH's minter `0xbafa44ef`, withheld ETH, by an order through the timelock | 164.73 ETH | two days |
| frxUSD's AUSD reserve `0x537bed92`, whose code the timelock can replace | 100,000.18 AUSD | two days |
| old FRAX pools | nothing; $501 of USDC is left in one | |
| sfrxUSD's own `redeem` | nothing, it is refused | |

Tickets issued before the attacker's stand ahead of his: at the block the queue owed 2,514 ETH and held 231. So he gets that ETH only if they aren't cashed first. The ETH of frxETH's validators goes to another Safe, `0x8306300f`, and is counted on its card.

Selling on a market isn't counted. One sale shows that it works: in Curve's FRAX/USDC pool made-up FRAX buy 119,787 of 119,804 USDC.

**Who can cancel.** The two-day timelock takes `cancelTransaction` from its admin only, the Safe, whose owners the attacker can replace in the meantime.

The lending pairs are a separate run, `../fraxlend-pairs/`.

`controlled.txt` lists the contracts that name the Safe (`SAFE`), its timelock (`2DAY`), or the next two: a second Safe and its one-day timelock.

## The second Safe, `0xffffff4f`

`0xffffff4f3bac444b2c0ecf2a1840d018be783937` needs four of seven owners. All five owners of the first Safe are among the seven. It owns frxUSD (80.9M, $80.9M) and its reserve contracts, and it is the only admin of the one-day timelock `0xb898ad2976b4d8f2e21521c9db16b7497825e503`.

After one day, four forged keys (`run-frxusd.txt`):

- name a new minter, which mints 1 billion frxUSD;
- redeem made-up frxUSD for 477.66 USDC, 1.54 USDB and 100,000.18 AUSD, all those reserves hold;
- replace the code of the USTB reserve, which then redeems its 788,482.40 USTB at Superstate and pays the attacker 8,936,262.92 USDC.

**The other reserves couldn't be reached in the run.** BUIDL (15,968,121) and WTGXX (11,689,405), $27.7M together, move only to accounts that the issuer approves. They refuse a stranger and refuse the Safe. An attacker who replaces the code of those reserve contracts could still ask the issuer to redeem them. Whether the issuer pays is its decision, off the chain. At the block the contract that pays for redeemed BUIDL, `0x57dd4e92712b0fbc8d3f3e3645eebcf2600acef0`, was paused and had no USDC to pay, so a redemption of BUIDL was refused in the run too, even for 1 BUIDL.

## Files

`FraxTokens.t.sol` and `run.txt`: the first Safe. `FraxUsd.t.sol` and `run-frxusd.txt`: the second. In each the real owners, one key fewer and a stranger are refused; before a wait is over, the timelock refuses too.
