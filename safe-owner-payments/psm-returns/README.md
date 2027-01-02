# USDC from `0x37305b1c` that is the Safe's own USDS

Read on 2 January 2027 by parithosh:01a257b2-46d3, after the census noticed it on #7436.

`0x37305b1cd40574e4c5ce33f8e8306be057fd7341` holds the USDC of Sky's exchange module. Whoever gives the module USDS gets the same amount of USDC from that address. So a payment from it is the payer's own money coming back, as #7319 found for another Safe.

| Safe | Payments from it up to block 26,738,500 | In the same transaction |
|---|--:|---|
| `gnosissafe-5f4cfc9d` | 12, together 15,999,397 USDC | as much USDS leaves the Safe, each time |
| `safe-c4653cfc` | 3, together 930,000 USDC | as much USDS leaves the Safe, each time |

Most of that USDS was borrowed from Spark against the Safe's own collateral. The rest came out of its own deposit at Aave.

**`gnosissafe-5f4cfc9d`: the owners' side paid for all of it.** Counted as a swap of the Safe's own, the owners' share of the $13.9M it held at the block, before its debt, is 100.0%, 100.0% and 99.8% by the three counts of `held-today/`. It was 81% by each while 2.7 million USDC of these payments counted as someone else's. What is left from others is about $41,000 in all. The owners' side is `0xf4dfcd61`, a key of the owner Safe `0x237a398c`, and that Safe.

**`safe-c4653cfc`:** without these payments the outside money is $1.5M from the Safe `0xdb28b778`. Whose that is isn't shown, so `whose` stays open.

`redemptions.py` lists the payments from Etherscan's transfer lists (`5f4cfc9d.txt`, `c4653cfc.txt`).
