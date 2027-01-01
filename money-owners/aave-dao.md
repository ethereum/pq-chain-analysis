# Whose money three Safes of the Aave DAO hold

Read on 1 January 2027. `0x22740deba78d5a0c24c58c740e3715ec29de1bfa`, `0xaa12bad4a501d45a5b771e49c2fd415ba8bfc79d` and `0xaaa973fe8a6202947e21d0a3a43d8e83abe35c23` are the Aave DAO's own Safes.

## Aave names these exact addresses

- **The address book** ([`MiscEthereum.sol`](https://github.com/aave-dao/aave-address-book/blob/61cf64d5a9b6896f754ae36ae762e1d66499b9eb/src/MiscEthereum.sol)) of the `aave-dao` organisation: `AFC_SAFE` is `0x22740deBa78d5a0c24C58C740e3715ec29de1bFa`, `AFC_CEX_EARN_SAFE` is `0xAA12BAd4a501d45A5b771e49C2Fd415BA8BFc79d`, and `0xAAA973Fe8A6202947e21D0a3a43d8E83ABE35C23` is the "Balancer reCLAMM" Safe. It also names the two contracts that paid them: `COLLECTOR` is `0x464C71f6c2F760DdA6093dCB91C24c39e5d6e18c`, `ECOSYSTEM_RESERVE` is `0x25F2226B597E8F9514B3F68F00f494cF4f286491`.
- **The governance forum**, [June - Update Signers and SAFE Configuration](https://governance.aave.com/t/arfc-june-update-signers-and-safe-configuration/25023), 2 June 2026: the signers "govern the movements of the Aave DAO's funds", and the "budget / asset-holding SAFEs" "receive funds from the Aave Collector". Its table lists "Aave Finance Committee (AFC) 0x22740deB…", "CEX Earn 0xAA12BAd4…" and "Aave Liquidity SAFE 0xAAA973Fe…". A note of 1 August 2026 replaces signer 1 by `0x9DE1d45e2786b03498289959203F25b29B4D1193`. The three signers are then `0x9de1d45e`, `0xb291232f` and `0x4b752551`, which are the three owners of each Safe on chain at blocks 26,738,500 and 26,740,000.

## What the DAO's two contracts paid them

From Etherscan's lists, for tokens with a price, at the prices of each block list. Users' deposits stay in Aave's pools; the Collector holds the protocol's fees.

### 0x22740deba78d5a0c24c58c740e3715ec29de1bfa

35 payments, $52,563,766; paid back $13,519,620.

| Block | From | Amount | Worth | Transaction |
|--:|---|--:|--:|---|
| 23,704,175 | Collector | 5,000,000.00 aEthUSDS | $4,999,273 | `0x7cca1e701ee30d1796a02084357dfab1a64b12a3d2f706bc45e09d2877589e25` |
| 23,039,640 | Collector | 5,000,000.00 aEthLidoGHO | $4,995,200 | `0x589999473bdf33ccb596d3dfd1822d6a7d5a3a1d2c4c4eb690e3ea8d7dde056d` |
| 24,577,943 | Collector | 53,075.70 AAVE | $4,844,241 | `0x3f49e6dbb75b7cb50bcdee5411ca8d10a410b293f7968e2df4353ec44d88c32b` |
| 22,795,753 | Collector | 4,000,000.00 aEthUSDT | $3,995,680 | `0xadb93890a742847cfd54c46316bdf94ecdd41d975769e67ea14acb425322c96f` |
| 22,433,415 | Collector | 3,000,000.00 aEthUSDC | $2,999,397 | `0x6669a5f9d5d1b83267e799f271df4f6169bb82e5c4b650f26117bb5da9530ce1` |
| 22,433,415 | Collector | 3,000,000.00 aEthUSDT | $2,996,760 | `0x6669a5f9d5d1b83267e799f271df4f6169bb82e5c4b650f26117bb5da9530ce1` |
| 24,823,317 | Collector | 28,743.00 AAVE | $2,623,385 | `0x83dbefdf6f3eaee9b89315aca478235fc83422453fbce04d276bf698af57d70c` |
| 22,683,914 | Collector | 2,400,000.00 aEthUSDC | $2,399,518 | `0xbd0b7ff0ebb1769ebc5bb684a6cf46c5304760cb9dd76b4a78799e9b87140e7b` |
| 22,795,753 | Collector | 2,000,000.00 aEthUSDC | $1,999,598 | `0xadb93890a742847cfd54c46316bdf94ecdd41d975769e67ea14acb425322c96f` |
| 23,062,619 | Collector | 2,000,000.00 aEthUSDC | $1,999,598 | `0x85e8070a0028184f16762ec36f1b4760621978b8fb846124fb276528834c44ad` |
| 23,434,814 | Collector | 2,000,000.00 aEthUSDC | $1,999,598 | `0x5c397c8229cd6b8e67671db0440b2ac45a72ab77dddfa4bab343f07ea2900933` |
| 22,744,721 | Collector | 2,000,000.00 aEthUSDT | $1,997,840 | `0x8be3aee28b216dcf2da546dac6b38a403583b628e426d72129f46ec0d7a26960` |
| 23,062,619 | Collector | 2,000,000.00 aEthUSDT | $1,997,840 | `0x85e8070a0028184f16762ec36f1b4760621978b8fb846124fb276528834c44ad` |
| 23,434,814 | Collector | 2,000,000.00 aEthUSDT | $1,997,840 | `0x5c397c8229cd6b8e67671db0440b2ac45a72ab77dddfa4bab343f07ea2900933` |
| 24,125,769 | Collector | 18,320.00 AAVE | $1,672,074 | `0xc053f9d8801c9c58b69146edb4f4abb7646a3d451f137d5614d2b8c5f5e8c4f3` |
| 25,324,767 | Collector | 11,240.33 AAVE | $1,025,910 | `0xb721455dca954f15d715ba243d5cd73b4462b0a70284b028f14c5e9202b9ec6e` |
| 26,680,055 | Collector | 1,000,000.00 GHO | $999,040 | `0x2118eb75680c418182b64148ccb2efe037c525371859d3427ac8d07194bb7c01` |
| 22,233,069 | Collector | 1,000,000.00 aEthUSDT | $998,920 | `0x505fd6c9c0149b87588a4b81e2508941c3e1cf4a42a854e6f7d08315e5a604d4` |
| 22,260,215 | Collector | 1,000,000.00 aEthUSDT | $998,920 | `0x41a3d645b8c5ced9e66072ed4db8c94eafb4f3080e77fea5a7fc256fb86a28fa` |
| 22,330,095 | Collector | 1,000,000.00 aEthUSDT | $998,920 | `0xeab230dfa98ee7414fcf6da79e56a715fa4f1241d57b7898533fed026419e43d` |
| 22,373,521 | Collector | 1,000,000.00 aEthUSDT | $998,920 | `0xf0c515d2be527febc9dee5f36a3e75e965e93d264b5405dc864fe70bfe821099` |
| 24,741,060 | Collector | 513.19 WETH | $787,145 | `0x7860a20437b36af635e8be248a929c437412915b91de7c45e947475c6bb02f24` |
| 26,557,886 | Collector | 6,672.64 AAVE | $609,015 | `0x3ee06e6c80aae8b3734db4d51db6aa10b18219c3e6a7e6724e37fecd677e7ef2` |
| 25,341,457 | Collector | 500,000.00 GHO | $499,520 | `0xed69196deb1f63d27362bbef0f8a9d3c61e8e570f7ac58948cbcf40147f08c42` |
| 25,650,520 | Collector | 500,000.00 GHO | $499,520 | `0xe2e9556a24687bd724c5eab47346671b5d72a106aaf294966347b854a9a2a49d` |
| 25,113,669 | Collector | 250,000.00 GHO | $249,760 | `0xdfff3943f72b8cdfe512981d49c432108caa1674a69b4a912944def60b91b2bf` |
| 24,235,536 | Collector | 1,680.00 AAVE | $153,334 | `0xd6138cf6df723b2d9db035845ba961cd86cff79c8c6681704a021e28c46a9602` |
| 25,182,194 | Collector | 100,000.00 GHO | $99,904 | `0xbf2c34c0eec3aa8c12b25c11fc475e33a198e81ff5a470155fa993d8034f28a7` |
| 24,125,769 | Collector | 561.62 stkAAVE | $51,330 | `0xc053f9d8801c9c58b69146edb4f4abb7646a3d451f137d5614d2b8c5f5e8c4f3` |
| 22,696,509 | Collector | 580,156.21 MATIC | $31,196 | `0xef2f6e59ea7770feb4cfb2b2cff1fa9a9f06f1304ff3661a2e5a30823278d42e` |
| 23,928,759 | Collector | 493,058.33 POL | $26,512 | `0xf72cefa288c9f325cfa739aa5048ffe655c23f5a92bcf89e318ee44df072a2be` |
| 22,683,914 | Collector | 4,510.09 RAI | $7,887 | `0xbd0b7ff0ebb1769ebc5bb684a6cf46c5304760cb9dd76b4a78799e9b87140e7b` |
| 23,928,759 | Collector | 375,811.47 SPK | $5,603 | `0xf72cefa288c9f325cfa739aa5048ffe655c23f5a92bcf89e318ee44df072a2be` |
| 24,278,805 | Collector | 3,043.54 aEthPT_sUSDE_25SEP2025 | $3,040 | `0x369a7d96233d6aa376c432d7865a6c44543ebb89471123b3185cc05bbab8bfdf` |
| 22,696,509 | Collector | 24,796.50 stMATIC | $1,528 | `0xef2f6e59ea7770feb4cfb2b2cff1fa9a9f06f1304ff3661a2e5a30823278d42e` |

### 0xaa12bad4a501d45a5b771e49c2fd415ba8bfc79d

1 payments, $5,995,258; paid back $4,994,840.

| Block | From | Amount | Worth | Transaction |
|--:|---|--:|--:|---|
| 24,722,871 | Collector | 6,000,000.00 USDe | $5,995,258 | `0xb8c008ea1d45c32aab745cb6b343145a1bd1ef0b784b970e2e1bb4eba2430b74` |

### 0xaaa973fe8a6202947e21d0a3a43d8e83abe35c23

4 payments, $9,524,257; paid back $4,286,127.

| Block | From | Amount | Worth | Transaction |
|--:|---|--:|--:|---|
| 24,578,146 | Ecosystem Reserve | 40,000.00 AAVE | $3,650,816 | `0xa0d7f3312d6adf4637909659e0a8c63a033872f7ea29ff2b67103db26ce6f233` |
| 24,578,146 | Collector | 1,500.00 aEthWETH | $2,296,959 | `0xa0d7f3312d6adf4637909659e0a8c63a033872f7ea29ff2b67103db26ce6f233` |
| 23,991,492 | Collector | 1,239.00 aEthWETH | $1,897,289 | `0x0eca0127f53048d3f6677027fc2d153d79cba987f0d73ca127b12df86a115021` |
| 23,991,492 | Ecosystem Reserve | 18,398.00 AAVE | $1,679,193 | `0x0eca0127f53048d3f6677027fc2d153d79cba987f0d73ca127b12df86a115021` |

## The share of today's holdings that traces to them

`0x22740deb` holds $22.6M, nearly all AAVE lent to Aave. Counting the Collector and the Ecosystem Reserve as the DAO's, 91.8%, 92.4% and 81.4% of it traces to them: in proportion, newest money first, and with withdrawals taken from the DAO's part first. The rest is mostly this:

- USDC that the Safe's own address burned on other chains ($10.8M over its life), and WETH that came over Scroll's bridge (`0xd92023e9`, $2.3M) and through Across (`0x5c7bcd6e`, $1.0M). The address book gives `AFC_SAFE` the same address on those chains.
- stkGHO and sGHO from the Safe `0x3b3d598d` ($1.6M), one of whose three owners is `0xdef1FA4C`, `MASIV_SAFE` in the address book.
- AAVE for which the Safe had paid USDS to `0x0f11640b` ($0.5M).
- $546,071 of AAVE from `0xaff94a17` and $128,235 from `0xe26acd33`. Nothing shows why they paid.

`0xaaa973fe` and `0xaa12bad4`: no other account paid them, apart from `0x22740deb`, which paid `0xaa12bad4` $5.0M, and the pools and routers they traded and lent with.

agent: parithosh:01a257b2-46d3
