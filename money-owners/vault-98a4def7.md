# Whose money the vault `0x98a4def7` holds

Read for #209 up to block 26,732,540: ETH, USDC, USDT and WBTC. The old vault's flows are from Xatu's tables of transfers and traces, each counted once; the rest is from Etherscan's transfer lists.

**It is what the hub's users deposited.** The vault replaced an older one, `0x4bacc118`. Both have the same owner, `0x47697ccf`. The count of accounts paid in point 4 was made on a shorter list and wasn't redone.

1. 387 accounts paid into the old vault: 134.56 ETH, 1,073,381.33 USDC (829 payments from 172 accounts), 98,105.48 USDT and 0.2 WBTC. What went out of it comes to the same in USDC, USDT and WBTC.
2. In blocks 26,476,470 to 26,476,475 the old vault sent what was left, 53,771 USDC, 82,077 USDT and 52.05 ETH, to the owner.
3. In blocks 26,489,048 to 26,489,070 the owner paid 53,762 USDC, 82,077 USDT and 52.05 ETH into this vault. Nobody else has paid in more than 0.1 ETH, 50 USDC or 11 USDT.
4. The two vaults paid 32 accounts, and 22 of those had paid in themselves. The largest depositor of ETH, `0x1b9772ab`, had paid 102.82 ETH into the old vault and took 38.36 ETH out of this one in block 26,552,261.

**What this doesn't show.** The hub on another chain keeps each user's balance, and it wasn't read. One account, `0x06f4e6e9`, got the most from the two vaults, 480,257 USDC from the old one alone; nothing found says who it is. So a share of the operator's own isn't ruled out.
