# Five wallets that can mint a large token

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02. `Ctrl.t.sol`, output in `run.txt`.

For the four Safes, test keys take the owners' places; the Safe with its real owners, one key fewer, and a stranger are refused. The WBTC wallet counts confirmations by who sends the transaction, so the test sends them from six owners that are plain accounts; with five nothing happens. No path has a timelock.

| Token | Wallet | Keys | All of it | What the run does |
|---|---|---|--:|---|
| WBTC | `0x972eed35` | 6 of 10 | 117,484.62, $5.66B | `setFactory` on the contract that owns WBTC names a new factory, which mints 1 million WBTC |
| PIEVERSE | `0x1b24eea1` | 2 of 3 | 909,238,908 | `setMinter` names a minter. The cap of 1 billion refuses him. `syncSupplyAllChains(0)`, for the owner only, resets the counter behind the cap, and the cap is minted twice |
| BTW | `0x89ab9241` | 2 of 3 | 7,291,863,942 | `setConfig` at LayerZero makes the attacker the only verifier; his message mints 1 billion BTW |
| MORPHO | `0xcba28b38` | 6 of 10 | 1,000,000,000, $1.46B | `mint`, without a cap: 10 billion. And 173,140,345 old MORPHO that the Safe holds become new MORPHO in the attacker's hands, $253.1M |
| ONDO | `0x677fd4ed` | 4 of 8 | 10,000,000,000, $1.46B | `mint`: 10 billion. The token counts in 96 bits, so about 79 billion is its limit. The Safe also holds 5,179,207,574 ONDO, $753.7M |

"All of it" is the whole supply, a ceiling for what holders lose and never what an attacker gets. Prices: DefiLlama at the block's time ($48,211.00, $1.4620, $0.14552). PIEVERSE and BTW have no price here. DefiLlama's price for PIEVERSE would value all of it at $4.4B, which nobody checked against what can be sold. For BTW the liquidity found on its home chain was about $89,000 (the card `bitwayoft-3a63de35-dvn-mint`).

**WBTC, the shorter way.** The custodian's wallet needs two of three signers, and with one merchant's key they mint WBTC: three keys (the card `wbtc-2260fac5-custodian-keys`). What six keys of `0x972eed35` add: they replace the factory, so that the custodian and the merchants no longer count, and they can stop all minting and transfers.

**WBTC's owners.** Seven of the ten are plain accounts and have sent transactions. Two are Safes that need three and two signatures, and one is an old BitGo wallet that needs two, so six keys is the fewest.
