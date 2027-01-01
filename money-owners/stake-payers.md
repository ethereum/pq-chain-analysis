# Who paid the stake behind 27 validator wallets

Read on 1 January 2027 for ethereum/pq-chain-analysis#6677 and #7039, from Etherscan's full lists, by full address, in ETH, and from the node for owners. Blocks are mainnet's.

## Two payers staked for 24 Safes, and both belong to the group of the Safes' owners

All 24 Safes have the same six owners ([the group](../key-groups/bd4400be.md)).

| | `0x8e697774ed53600e3f804463e393735928a9b1c4` | `0x5a436013386f7d60b965e8ece3113036aa3cf212` |
|---|---|---|
| What it ever sent | 479 transactions, all to the deposit contract: 15,328 ETH | 1,006 transactions, all to the deposit contract: 32,192 ETH |
| From | block 20,568,195 | block 18,219,632 |
| ETH from Safes with the same six owners | 15,353 ETH, all it ever got; 14,841 of it from `0xf94332fa154adbd22e61f901010c9d2ad70c2886` | 246 ETH from Safes of the list, and part of the last row |
| ETH from `0x477b8d5ef7c2c42db84deb555419cd817c336b6f` | none directly | 27,466 ETH |
| ETH from others | none | 4,483 ETH from 48 accounts. Five of them are Safes with the same six owners: `0x35e593c4`, `0xa626b391`, `0x2b17aab5`, `0x13f096ab`, `0x48fb6cac` |

So neither payer is an outsider. Each only passes ETH into deposits. The question moves to where that ETH came from.

**It came from one busy account, `0x477b8d5e`, which trades ETH with the group's Safes in both directions.**

- It paid 27,682 ETH to `0xf94332fa`, the source of the first payer.
- `0xd3621b7e`, another Safe of the group, sent it 213,544 ETH and got 182,485 ETH back. `0xbd4400be` sent it 8,185 ETH and got 11,833 ETH.
- It had sent 730,954 transactions at block 26,740,000. Its last 999 token transfers before that went to 493 different accounts and came from 155.
- Public label lists call it the hot wallet of an exchange. They are other people's lists. No page of the exchange's own that names one of these addresses was found.

The flows fit one service that pays its customers from `0x477b8d5e`, keeps the rest in these Safes and stakes part of it. If so, the money is its customers' and perhaps partly its own. The chain doesn't say how much is whose.

The six owners' own accounts give no tie: in their first 200 transactions each got at most half an ETH, from accounts that are not in the group.

## `safe-a4961892`: the stake came from an exchange's hot wallet, not from the owner

The payer `0xea09738aaca3f6003ec2cbb0d9fd113fea974438` staked 576 ETH for this Safe: 31 ETH at block 23,441,721, then 128, 123, 122 and 44 ETH up to block 23,471,933, then 32 ETH four times up to block 26,249,756.

- Each time, `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` had sent it that ETH just before: 12 to 122 blocks for all but the 44 ETH, which waited 416 blocks. It has sent 2.1 million transactions, as an exchange's hot wallet does.
- Owner `0x8b021a0d` sent the payer 569 ETH in 35 payments. The payer then sent at least 95% of each on to something else, such as liquidity positions, wrapped or restaked ETH and swaps: within 49 blocks for all but one, which took 930. None of it is needed to explain these deposits.

So the owner's ETH isn't in the stake. The payer and the Safe also pass wstETH to each other, and the payer may well be the owner's second account, but no rule so far counts an account that an owner funds.

## `gnosissafe-2ef3e4bf` and `gnosissafe-a09f3431`: all of it leads back to a former owner of their sister Safe

- **12,800 ETH came from Safe `0x651bbd829a7cbd32f35dfc099cbde1e04789393c`.** It sent 8,000 ETH to owner `0xd21b3247` (blocks 18,624,445 to 18,753,224) and 4,800 ETH to `0xd2f35fc3` (18,967,715), who staked it at once. At those blocks it had **the same eleven owners** as both Safes. It asked for four signatures, they for three.
- **That Safe's ETH came from two accounts:** 24,000 ETH from `0xea659c08320ef25d0dd893e8306119281ad417d3` (blocks 16,387,351 to 16,596,135) and 25,000 ETH from `0xb4dc7d0a2d651fc0d68be054997c8b06e91fe89b` (16,660,844). Owner `0xd21b3247` had paid 1,460 ETH.
- **`0xea659c08` was an owner of that Safe** until block 16,267,734. It had also sent owner `0xd21b3247` 5,891 ETH in 17 payments from block 8,167,435 to 12,513,227, years before the two Safes were set up (16,388,454 and 16,582,389).
- **`0xb4dc7d0a` had its ETH from `0xea659c08`** too: 24,000 ETH at block 9,164,390. It sent owner `0xd21b3247` 3,000 ETH at block 6,315,574.
- The older stake is the same money. `0xd2f35fc3` had 1,932 ETH from `0xea659c08` in 2020, and `0x6c26a07c` had 2,000 ETH from it in 2022.

`0xea659c08`'s own ETH came mostly out of a Maker vault proxy, `0xc84461ac` (71,512 ETH), and two private accounts (22,000 ETH).
