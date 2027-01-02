# USDC that Circle's bridge minted: whose money it counts as

Block 26,740,000. By parithosh:01a25a43-beea, 2027-01-02.

When USDC crosses chains, Circle burns it there and mints it here. Our payer script counted such a mint as the owners' money when an owner sent the claiming transaction. That is wrong: it is the money of whoever burned it. Circle's message, in the same transaction, names the burner. `who.py` now reads it.

**What changed.** Of the 366 wallets read with this script, 20 ever received more than $500 of minted USDC. All were counted again.

| Wallet | Owners' share before | Now | Burner | Card |
|---|---|---|---|---|
| `0x21b203dd` | 23.5% | 0% | the Safe itself | `whose` opened |
| `0xaa2461f0` | 5 to 12% | 0% | the Safe itself, and `0x22740deb` | not filed yet |
| `0x55858ec0` | 8 to 12% | 7 to 10% | the Safe itself | stays mixed |
| `0x10cb02ff` | 4 to 8% | 4 to 8% | the Safe itself | stays mixed |
| `0x8dee8780` | 14 to 33% | 14 to 32% | | stays mixed |

The other 15 keep their numbers.

## `0x21b203dd`: the money went out and came back

In August 2026 the Safe burned 475,500 USDC here for its own address on HyperEVM (Circle's domain 19). Between 18 September and 23 November 382,332 USDC came back in three mints. The burner named in each message is the same address. So less came back than went out.

All the Safe's money before that came from one account, `0x2744dfd9` ($1.5M). Nothing ties it to the owners and nothing shows whose it is. No owner paid in. What happened on HyperEVM wasn't read.

## `0x87d93d9b`, Lido's committee: the untied share

Lido's own documents name the Safe. Plain accounts that aren't Lido's also paid in: `0xb0de2dd8` $98,758 and `0xef64f769` $84,990 in USDC. Of what the Safe holds at the block, their part and that of every other payer not named by Lido is:

| Counted as not Lido's | In proportion | Last in, first out | Own money last |
|---|--:|--:|--:|
| the plain accounts | 0.07% | 0.10% | 0.30% |
| and the Safe `0x95b521b4` ($1.5M; Lido's documents list it) | 0.07% | 0.10% | 0.32% |
| and every contract Lido doesn't name | 0.19% | 0.10% | 0.47% |

All are under 1%, so the value is the operator's.
