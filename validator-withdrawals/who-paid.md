# Whose ETH was staked: the 25 wallets whose card said `whose: operator`

`paid.tsv` names who paid each deposit. Here is where those payers' ETH came from (Etherscan, normal and internal transfers over each account's whole life to block 26,740,000, `payer_inflows.py`).
The rule is the census's of 2026-12-31: ETH that an outsider sends an owner and the owner passes on into the stake is the outsider's payment. An owner's own ETH is what it held and used before.

| Wallet | Who paid the stake | Where that ETH came from | Shown |
|---|---|---|---|
| `0x79002bfb` | owner `0x3ee4361b`, 960 ETH (February 2024) | 9,015 of its 9,298 ETH came from `0x3971d17b` in April 2017. In between it staked 640 ETH elsewhere (2021) and sold 4,000 ETH on 1inch (June 2022) | the owner's own |
| `0x4e4f73f5` | owner `0x5f48f5a1`, 416 ETH; the wallet, 43 ETH | no outside account sent the owner more than half; its ETH came from its own trades on exchange contracts and NFT markets from June 2022 on. 131 ETH in the wallet came from it | the owner's own |
| `0xbfb74a55` | the wallet, 1,504 ETH, 384 of it staked again after an exit | 765 ETH from two owners in May 2024. `0x6f2cbc73` had got 2,048 ETH from three accounts between December 2017 and February 2021 and spent about 1,500 elsewhere; `0xe1f6b72f` had got 340 in December 2017 and spent 116. 320 ETH came from `0xf671284d`, not an owner | both, of all it ever staked; today's stake is the owners' own (last section) |
| `0x4297cc86` | `0x9b900ed2`, 64,000 ETH; `0xd7a51ef6`, 64 ETH | `0xd7a51ef6` paid `0x9b900ed2` all of it; it was paid by exchanges' accounts in the same weeks. Neither is an owner | open |
| `0xfc6e18e2` | the wallet, 40,064 ETH | 40,000 ETH from `0x159a796a` in the same hours, not an owner | open |
| `0x9e701692` | the wallet, 21,856 ETH | 18,963 ETH from `0x6b0fff62` and 2,917 from `0xd99c4a5f`, not owners | open |
| `0x0e7f0cb4` | the wallet, 15,200 ETH | the same two accounts and amounts | open |
| `0x28456995` | owner `0x018fe6be`, 18,880 ETH; then the wallet, 18,457 ETH | the owner withdrew 18,880 ETH from three services to its own account: Coinbase's `0xa9d1e08c` 12,080, `0x7c195d98` 5,100 and `0x95a9bd20` 1,700. The wallet's part is that stake coming back: 577 exits of 32 ETH or more brought 20,045 ETH, and only 196 ETH ever reached the wallet by transfer | the owner's own |
| `0xc91cead4` | `0x72ed3297`, 13,828 ETH, not an owner | all of it from `0x8862c49c` | open |
| `0x2bf395b8` | owner `0xb1fa18dc`, 1,312 ETH; the wallet, 961 ETH | the owner withdrew 1,196 ETH from the service `0xd24400ae` to its own account; 117 came from the wallet. The wallet's part was mostly its own stake, which had come back as ETH and wrapped ETH, and 164 ETH from the service `0xf5171001` (729,681 transactions sent), which names no owner (`0xab373351…3a54` and two more) | both |
| `0xecff78bd` | the wallet, 1,100 ETH | all from `0x5295625a`, not an owner | open |
| `0xc1505b18` | owner `0x43f236bc`, 704 ETH; the wallet, 323 ETH | the owner withdrew 704 ETH from Coinbase's `0xa9d1e08c` to its own account just before. Coinbase paid another 277 ETH straight into the wallet, which names no owner | both |
| `0xc7f1754d` | owner `0x83477d2a`, 704 ETH | 2,499 ETH from `0xb3e84b6c`, in the same days | open |
| `0x8304a510`, `0x6db8b5eb`, `0x998fecab` | one owner each, 576 ETH | `0x6b38de84` sent 1,730 ETH to `0x807759b5`, which staked 576 and sent 576 to each of the other two, in the same weeks | open |
| `0x8318f571` | owner `0xff3cc721`, 320 ETH; the wallet, 201 ETH | the owner had 999 ETH out of Tornado Cash in 2020 and withdrew 174 ETH from Coinbase's `0xa9d1e08c`; 131 came from the wallet. The private account `0xb5f60d2a`, tied to no owner, paid 8.18 ETH into the wallet (`0xae294989…791c`), which went to the owner and into the stake. Coinbase's 94 ETH (January 2025) had left the wallet before it staked | both |
| `0x1038411e` | the wallet, 460 ETH | 451 ETH from Coinbase's account `0xa9d1e08c`, just before | open |
| `0xa76145bd` | owner `0x1dd01835`, 3,168 ETH (December 2022 to July 2023) | 10,853 of its 13,745 ETH came from `0x7ee8ab2a`, from September 2020 to August 2021. In between it sold ETH on 1inch, 0x and Uniswap | the owner's own |
| `0xdd3b1aa2` | the wallet, 5,248 ETH | 2,599 ETH from owner `0xdaeb3c7d` and 601 from owner `0x95d99e49`, which had it from the first. The first got 4,017 ETH from the third owner, `0xbdcee871`, in 2022 and 2023. That one had taken in 42,848 ETH from 40 accounts since May 2017, none of them giving more than a quarter, and used it on lending and exchange contracts. The rest is stake that came back: 100 payments of 32 ETH and some interest in one block, from `0x56a080fb` | the owners' own |
| `0x3fd8462e` | owner `0x338ad53f`, 2,816 ETH; the wallet, 288 ETH | the owner had gathered ETH since 2020, but 1,780 ETH came back to it from the wallet just before. The wallet had 3,305 ETH from that owner, 268 from another, and 2,353 ETH from four accounts that aren't owners | both |
| `0xc5c158c0` | owner `0x72a61050`, 6,400 ETH | all of it from the wallet, which was paid 6,352 ETH by `0x8bcbccfc`, not an owner, just before | open |
| `0x7ebcb27e` | owner `0x546da63a`, 1,632 ETH; owner `0x586ad576`, 32 ETH; the wallet, 6 ETH | 1,601 ETH from `0x92668133`, not an owner, in the days before; part went to the wallet and came back | open |
| `0x2d889e57` | owner `0xb6de6399`, 1,600 ETH | 1,954 ETH from `0x90f47dc4` and 1,506 from `0xe2712115`, not owners, near the time it staked | open |

## Nine more, after the helper's trace on #7039

A payout by a service that serves the public, to an owner's own account, is the owner's money (census, 8228097487). An account that gave an owner the ETH for all its runs of the wallet counts as an owner's. I read each account's whole list of ETH transfers and found the same amounts and blocks as the helper.

| Wallet | Who paid the stake | Where that ETH came from | Shown |
|---|---|---|---|
| `0xecb5c1c1` | `0xb9734a50`, an owner when it paid, 5,024 ETH; then the wallet, 6,112 ETH | the owner withdrew it from four services: `0x7c195d98` 2,688, Coinbase's `0xa9d1e08c` 1,748, `0xb5d85cbf` 544 and `0x267be1c1` 44. The wallet's part is that stake coming back: 157 exits brought 5,024 ETH (blocks 21,480,623 to 21,542,260). Coinbase paid 88 ETH straight into the wallet (`0x239cb800…d766`), which was staked too and names no owner | both |
| `0x88d45cf1` | `0x7b0eb4fd`, 2,560 ETH | owner `0x34f07381` sent it 2,604 ETH in blocks 17,233,290 to 17,313,514. That owner had held 3,000 ETH since December 2016 | the owner's own |
| `0xf60cc2e0` | owner `0x6c999bac`, 1,376 ETH, from the wallet | `0x23bec86e` paid the wallet 1,344 ETH. It also gave owner `0x32c2b1de` the 0.5 ETH that paid for all seven transactions this owner ever sent, each a run of this wallet | the owners' own |
| `0xa51e042c` | `0x0174e509`, 512 ETH | `0xbd2db078`, 512 ETH within the week. It also gave the only owner, `0x7b138a31`, the 0.1 ETH that paid for all its runs of this wallet | the owner's own |
| `0x1f957b44` | `0xcd60766e`, 2,400 ETH; `0x7bff2ffd`, 800 ETH; neither an owner | owner `0x72613588` sent the first 2,205 ETH just before, out of its own stake that had come back to it. The rest came out of a privacy pool to accounts that aren't owners | both |
| `0xd861f721` | `0xbe093180` 3,200 ETH, `0xd21b3247` 1,600 ETH, `0xd2f35fc3` 1,600 ETH; none an owner | `0x6c26a07c`, an owner then, sent the first 630 ETH at block 17,418,713, 400 of it just borrowed on Liquity. The rest came from Safe `0x651bbd82`, not tied to an owner | both |
| `0x4e71be21` | `0xf30fbf7a`, 2,496 ETH | 2,048 ETH came from Safe `0xb9cae3a1`, which had the same four owners when it paid. Owner `0xf274b459` had put 3,014 ETH into that Safe; services had paid it about 1,300 ETH directly | both |
| `0xdfce3cb1` | `0x25ad2f07` 1,536 ETH, `0x6fcd948b` 480 ETH, `0xc5c787b3` 128 ETH | `0x25ad2f07` gave owner `0x4f10987a` 0.05 ETH at block 20,187,852, nearly all this owner had for its last runs of the wallet, so it counts as an owner's. Nothing ties the other two to an owner | both |
| `0x3a4ba64a` | `0xe0c4c483`, 704 ETH; owner `0x517d6253`, 64 ETH | the owner withdrew 65 ETH from Coinbase's `0xa9d1e08c`. Nothing ties the other to an owner | both |

`0xa4e9f941` stays open. An owner then, `0xab17d066`, paid it 108 ETH, but if the newest ETH is spent first, that was gone before the wallet staked.

## The owners' share of the stake

The helper's shares of 2027-01-01 (#6921, comment 8269283869), by two accountings: every payment drawn in proportion from what the payer held, and the newest ETH spent first. The base is the ETH staked. From 1% to 99% is `mixed`.

| Wallet | Owners' share, proportional / newest first | `whose` |
|---|--:|---|
| `0x88d45cf1` | 99.7% / 99.2% | `operator` |
| `0xa51e042c`, `0xf60cc2e0`, `0x28456995` | all but 0.2% at most, their own stake's returns included | `operator` |
| `0xecb5c1c1` | all but the 88 ETH from Coinbase, 1.4% of the 6,112 ETH the wallet staked itself | `mixed` |
| `0x1f957b44` | 69% / 69% | `mixed` |
| `0xd861f721` | 10% / 10% | `mixed` |
| `0x4e71be21` | 55% / 35% of what the paying Safe sent | `mixed` |
| `0xdfce3cb1` | 72% | `mixed` |
| `0x3a4ba64a` | 8% | `mixed` |
| `0x4c8939e9` | 62% | `mixed` |
| `0xada80b6a` | 25% | `mixed` |
| `0xc1505b18` | the owner staked 704 ETH; 62% to 89% of what the wallet staked itself is Coinbase's | `mixed` |
| `0x2bf395b8` | all but the service's 164 ETH, 7% | `mixed` |
| `0x8318f571` | all but the private account's 8.18 ETH, 1.6% | `mixed` |
| `0xa4e9f941` | 7% / 0% | open |

## What two wallets have at stake today

These follow the ETH that is staked at block 26,740,000, not all that was ever staked. Everything that isn't an owner's payment or the wallet's own stake coming back counts as someone else's.

**`0xbfb74a55`: 99.4% owners' money in proportion, 99.3% with the newest ETH spent first. No owner took ETH out.**

| Block | What happened |
|---|---|
| 19,979,463 and 19,979,771 | owners `0xe1f6b72f` and `0x6f2cbc73` pay in 223 and 542 ETH |
| 20,189,120 | 736 ETH staked: validators 1468084 to 1468106 |
| 20,209,933 | `0xf671284d`, not an owner, pays in 320 ETH |
| 20,223,017 | 352 ETH staked: validators 1472309 to 1472319, which came back at block 20,566,695 and left for Lido |
| 23,745,113 | validators 1468084 to 1468095 come back: 384.1 ETH; the wallet held 2.7 before |
| 25,092,217 | 384 ETH staked: the one validator it has now |

**`0x3fd8462e`: both, by all three accountings.** Nothing it staked has come back.

- Owner `0x338ad53f` staked 2,816 ETH at blocks 16,148,358 and 16,149,142. 1,780 ETH of it had come from the wallet, into which the same owner had put 3,304 ETH before. At least 1,036 ETH, a third of the stake, was the owner's without the wallet.
- The wallet staked 288 of its 319.5 ETH at block 19,927,983. 75.41 ETH of that came from `0xa80d0c69` at block 17,325,707. It isn't an owner, and its ETH came from an exchange in 2019. That is at least 68 ETH of the stake in proportion, and all 75 with the newest spent first: 2.2% to 2.4%.
