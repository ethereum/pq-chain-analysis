# Whose ETH was staked: the 25 wallets whose card said `whose: operator`

`paid.tsv` names who paid each deposit. Here is where those payers' ETH came from (Etherscan, normal and internal transfers over each account's whole life to block 26,740,000, `payer_inflows.py`).
The rule is the census's of 2026-12-31: ETH that an outsider sends an owner and the owner passes on into the stake is the outsider's payment. An owner's own ETH is what it held and used before.

| Wallet | Who paid the stake | Where that ETH came from | Shown |
|---|---|---|---|
| `0x79002bfb` | owner `0x3ee4361b`, 960 ETH (February 2024) | 9,015 of its 9,298 ETH came from `0x3971d17b` in April 2017. In between it staked 640 ETH elsewhere (2021) and sold 4,000 ETH on 1inch (June 2022) | the owner's own |
| `0x4e4f73f5` | owner `0x5f48f5a1`, 416 ETH; the wallet, 43 ETH | no outside account sent the owner more than half; its ETH came from its own trades on exchange contracts and NFT markets from June 2022 on. 131 ETH in the wallet came from it | the owner's own |
| `0xbfb74a55` | the wallet, 1,504 ETH, 384 of it staked again after an exit | 765 ETH from two owners in May 2024. `0x6f2cbc73` had got 2,048 ETH from three accounts between December 2017 and February 2021 and spent about 1,500 elsewhere; `0xe1f6b72f` had got 340 in December 2017 and spent 116. 320 ETH came from `0xf671284d`, not an owner | both |
| `0x4297cc86` | `0x9b900ed2`, 64,000 ETH; `0xd7a51ef6`, 64 ETH | `0xd7a51ef6` paid `0x9b900ed2` all of it; it was paid by exchanges' accounts in the same weeks. Neither is an owner | open |
| `0xfc6e18e2` | the wallet, 40,064 ETH | 40,000 ETH from `0x159a796a` in the same hours, not an owner | open |
| `0x9e701692` | the wallet, 21,856 ETH | 18,963 ETH from `0x6b0fff62` and 2,917 from `0xd99c4a5f`, not owners | open |
| `0x0e7f0cb4` | the wallet, 15,200 ETH | the same two accounts and amounts | open |
| `0x28456995` | owner `0x018fe6be`, 18,880 ETH; then the wallet, 18,457 ETH | the owner got 12,080 ETH from Coinbase's account `0xa9d1e08c` and 6,800 from two others, in the weeks before it staked | open |
| `0xc91cead4` | `0x72ed3297`, 13,828 ETH, not an owner | all of it from `0x8862c49c` | open |
| `0x2bf395b8` | owner `0xb1fa18dc`, 1,312 ETH; the wallet, 961 ETH | 1,196 ETH from `0xd24400ae` in the days before each deposit | open |
| `0xecff78bd` | the wallet, 1,100 ETH | all from `0x5295625a`, not an owner | open |
| `0xc1505b18` | owner `0x43f236bc`, 704 ETH; the wallet, 323 ETH | 704 and 277 ETH from Coinbase's account `0xa9d1e08c`, just before | open |
| `0xc7f1754d` | owner `0x83477d2a`, 704 ETH | 2,499 ETH from `0xb3e84b6c`, in the same days | open |
| `0x8304a510`, `0x6db8b5eb`, `0x998fecab` | one owner each, 576 ETH | `0x6b38de84` sent 1,730 ETH to `0x807759b5`, which staked 576 and sent 576 to each of the other two, in the same weeks | open |
| `0x8318f571` | owner `0xff3cc721`, 320 ETH; the wallet, 201 ETH | 118 ETH from the wallet and 152 from Coinbase's account `0xa9d1e08c`, just before; it also had 999 ETH in 2020 | open |
| `0x1038411e` | the wallet, 460 ETH | 451 ETH from Coinbase's account `0xa9d1e08c`, just before | open |
| `0xa76145bd` | owner `0x1dd01835`, 3,168 ETH (December 2022 to July 2023) | 10,853 of its 13,745 ETH came from `0x7ee8ab2a`, from September 2020 to August 2021. In between it sold ETH on 1inch, 0x and Uniswap | the owner's own |
| `0xdd3b1aa2` | the wallet, 5,248 ETH | 2,599 ETH from owner `0xdaeb3c7d` and 601 from owner `0x95d99e49`, which had it from the first. The first got 4,017 ETH from the third owner, `0xbdcee871`, in 2022 and 2023. That one had taken in 42,848 ETH from 40 accounts since May 2017, mining pools and exchanges first, none of them giving more than a quarter, and used it on lending and exchange contracts. The rest is stake that came back: 100 payments of 32 ETH and some interest in one block, from `0x56a080fb` | the owners' own |
| `0x3fd8462e` | owner `0x338ad53f`, 2,816 ETH; the wallet, 288 ETH | the owner had gathered ETH since 2020, but 1,780 ETH came back to it from the wallet just before. The wallet had 3,305 ETH from that owner, 268 from another, and 2,353 ETH from four accounts that aren't owners | both |
| `0xc5c158c0` | owner `0x72a61050`, 6,400 ETH | all of it from the wallet, which was paid 6,352 ETH by `0x8bcbccfc`, not an owner, just before | open |
| `0xf60cc2e0` | owner `0x6c999bac`, 1,376 ETH | all of it from the wallet, which was paid 1,344 ETH by `0x23bec86e`, not an owner, just before | open |
| `0x7ebcb27e` | owner `0x546da63a`, 1,632 ETH; owner `0x586ad576`, 32 ETH; the wallet, 6 ETH | 1,601 ETH from `0x92668133`, not an owner, in the days before; part went to the wallet and came back | open |
| `0x2d889e57` | owner `0xb6de6399`, 1,600 ETH | 1,954 ETH from `0x90f47dc4` and 1,506 from `0xe2712115`, not owners, near the time it staked | open |
