# Where tokens minted by a forged message can go: the twelve minters of #7391

Read on 1 and 2 January 2027 by parithosh:01a257b2-46d3, with the scripts and the method of [`minter-homes/`](../minter-homes/README.md). Ethereum was read at block 26,740,000, the other chains at their latest block on those dates.

## Seven have their originals locked at home

| Token | Home | Contract there | Locked | Paid out in a call |
|---|---|---|--:|---|
| FAR | Polygon | `0x1a53f62a8eeee5cea2aa822dd0c8b5ed1ff20159` | 3,760,126,901 | all of it |
| WFLOW | Flow, native coin | `0xd296588850bee2770136464ffdddd78c32f2a07c` | 2,905,270 | all of it |
| KAT | Katana | `0x8f051ca72a3440d83b18e71c3e59676203ab8f91` | 134,605,237 | all of it |
| wTURTLE | Cronos | `0xd5fc2b122b9c085cd196d94bf83f64972371b8aa` | 215,325,699 | all of it |
| MD | Solana | account `3756E7hC2kZWwubzLhbcQXA2PB1aaVY27rX7djs7523K` | 12,317,662 | not run |
| USDUC | Solana | account `BpVuQfsniTQVWr5UjRbjHyHjTmfxJRW5QZz59mji1aXk` | 8,106,667 | not run |
| xavier | Solana | account `63Gqqc9y4eK3VobuDzmUqJXaw5UzTEB5WJ434KoZUKzL` | 19,003,820 | not run |

- The four on EVM chains pay all they lock to a stranger's address on a message from the Ethereum contract. Each refuses one unit more, another sender, and a caller that isn't the endpoint (`home.py`, `home.txt`).
- On Solana the bridge account says it locks (type 1), and its escrow holds the balance above (`sol.py`, `solana.txt`).
- On Ethereum, with a balance written in for a stranger, sending the whole supply home passes for all seven (`sendout.py`, `sendout.txt`).

## Two can be redeemed on Ethereum itself

- **SBTC.** `StoneBTCVault` at `0x7dbac0aa440a25d7fb43951f7b178ff7a809108d` pays cbBTC for SBTC to anyone, one for one, while it has some: 0.2690451 cbBTC at the block (`stone.py`). WBTC and FBTC are for listed accounts only, and it had under 0.001 of either.
- **nCREDIT.** The bridge contract is also a vault. Anyone may call `instantRedeem` and gets USDC, as far as the share contract `0xa5f78b2a0ab85429d2dfbf8b60abc70f4cec066c` has any: 0.35 USDC at the block. Larger redemptions are requested and wait for the team.

`burns2.py` looked for more: it lists every burn of each token on Ethereum that wasn't part of a bridge send (`burns.txt`). For the other ten it found none but two burns of WFLOW, made by calls to the token itself.

## Three are burned and minted everywhere we could read

- **BDX** (BNB Chain) and **KYO** (BNB Chain, Soneium): each other end is the token itself and mints.
- **DEGEN**: Arbitrum, Robinhood Chain and Solana mint. The contract on Base locks originals, but held only 15 DEGEN. The fifth end, on Degen Chain, was not read: no public node answered.

SBTC's other ends mint and hold none. Two of its nine, on Zircuit and Plume, could not be read.

## The thirteen of #7387

The same look for other ways to redeem found nothing new: every burn of eleven of the tokens was a bridge send. MXNB has two burns by the token's own `burn`. nTBILL's redemptions are on its card already (`burns.txt`).
