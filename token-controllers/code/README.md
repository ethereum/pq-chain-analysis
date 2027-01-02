# Five Safes that can replace a large token's code

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02. `Code.t.sol`, output in `run.txt`.

Each token is a proxy, and the Safe owns the contract that may change its code. In the run, test keys take the owners' places. The Safe gives the token code that writes the attacker's balance, 10 billion tokens, and then puts the real code back. Under the real code the attacker sends all of them on. The Safe refuses with its real owners and with one key fewer, and the contract that changes the code refuses a stranger.

| Token | Safe | Keys | Wait | All of it, whole tokens | At DefiLlama's price for the block's time |
|---|---|---|---|--:|---|
| bUSD0 `0x35d89493` | `0xaada2435` | 8 of 15 | none | 476,406,256 | $0.97672, $465.3M |
| FDUSD `0xc5f0f7b6` | `0xfa771871` | 4 of 6 | none | 187,442,599 | $0.99654, $186.8M |
| earnETH `0xbbfc8683` | `0x81698f87` | 5 of 8 | none | 87,303 | $1,579.95, $137.9M |
| LINEA `0x1789e004` | `0x892bb7ee` | 5 of 9 | none | 71,593,816,499 | $0.0016499, $118.1M |
| EIGEN `0xec53bf91` | `0x369e6f59` | 9 of 13 behind it, or 3 of 5 | none, or 10 days | 1,877,489,464 | $0.064937, $121.9M |

"All of it" is the whole supply on Ethereum, a ceiling for what holders lose and never what an attacker gets. Prices: DefiLlama, read for 30 December 2026, 02:00 UTC, each within eight minutes of the block.

**EIGEN.** The Safe `0x369e6f59` has two owners, and one is enough. The 9-of-13 Safe `0xfea47018` is one of them, so nine keys act at once. The other is the timelock `0xc06fd4f8`, whose orders come from the 3-of-5 Safe `0x461854d8`: three keys act after ten days. The run refuses the order one second before the wait ends. Who can stop it on the long way is on the card `gnosissafe-369e6f59-admin-owner-keys`.

**bUSD0.** The contract holds 476,406,256 USD0, one for each bUSD0. The same Safe can already replace USD0's code, so these are not counted again.

**FDUSD needs no new code.** Its Safe is also the token's owner, and `mint` is for the owner alone. In a run of its own, four test keys mint 10 billion FDUSD in one call (`test_fdusd_mint`). The owner can also pause the token and freeze accounts, so a thief who has the four keys first can stop anyone from using it.
