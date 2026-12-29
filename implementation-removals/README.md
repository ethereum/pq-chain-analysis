# Implementations whose card is removed because their proxy has one (#6053)

An implementation that nobody uses on its own isn't affected (AGENTS.md); the proxy that runs it has the card. This table says, for each of the 65 addresses, who ever ran the code and who ever called the address itself. State is read at block 26,734,760 on an archive node.

| Column | How it was read |
|---|---|
| Proxy | Every address that ever stored the implementation in any storage slot (Xatu `canonical_execution_storage_diffs`, `to_value` = the address, from block 5,000,000), and every caller that ever delegated to it (Xatu `canonical_execution_traces`, `action_call_type = 'delegate_call'`, blocks 10,800,000 to 26,739,999; the oldest of these contracts dates from block 10,815,765). **Both searches give the same proxies, and no other** |
| Runs it now | The proxy's implementation slot at the block |
| Last ran | The last block with a delegated call. "never": the proxy stored it and moved on before any transaction ran it |
| Called directly | Transactions whose call reached the address itself (same table, `call_type = 'call'`) |

None of the 65 holds ETH at the block, and each card gave it a value of $0.

| Implementation | Proxy | Runs it now | Last ran | Called directly |
|---|---|---|---|---|
| `0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925` | `0xeebbae1445ad3c1a7d98f51ae12e8d1132553f13` | yes | 23,617,077 | 1: initialize, by an unrelated account |
| `0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d` | `0x9d1a7a3191102e9f900faa10540837ba84dcbae7` | yes | 26,734,613 | set up by its deployer; its supply is 0 |
| `0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131` | `0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f` | yes | 26,723,866 | 6, all by its deployer on one day: set-up, base address and two test mints. Its supply is 1 |
| `0x054fd342bb5578792ce83305fbd2ca4869352cb4` | `0x13dd8034601ae91d1abcef4632083474fb043bb6` | yes | 26,704,439 | none |
| `0x0a180cf0b2feccd7520867128a6f4ce5bed9c487` | `0x8f49ded5493257287b5e3b353b33c6d71a7c09e0` | yes | 26,678,975 | 1: initialize, by an unrelated account |
| `0x0a99b6f01284be43d798c03a8834a6363511ac04` | `0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920` | yes | 26,733,503 | none |
| `0x117eadcd5842cb175ee4ccbdd98256e2dda45162` | `0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da` | yes | 15,344,420 | none |
| `0x127b77df02744930b4bfdc342c6cac289478a75b` | `0x6917037f8944201b2648198a89906edf863b9517` | yes | 26,664,074 | 1: init |
| `0x142c2f340d12b612f36ccd8da78ebc9ea07bce12` | `0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c` | yes | 26,734,434 | 1: its deployer set it up |
| `0x153eff6f64ca509ff051ca6d448eddafa8dd445f` | `0x33b41fe18d3a39046ad672f8a0c8c415454f629c` | no | never | none |
| `0x17d0c34c2a2993a36e5fef0f2382c366bb7682be` | `0x421e747b172e2cc132dd8abd71f6f430cb7d3408` | no | 15,008,223 | none |
| `0x18763f195f35078cc662b2c26b97bb1a015fc778` | `0xb01f8f528702d411d24c9bb8cc0e2fff779ec013` | no | 19,637,480 | none |
| `0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09` | `0x7678dfc2406ac2d60f174813e8a79f2b69861455` | no | 22,889,127 | 1: initialize |
| `0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7` | `0x33b41fe18d3a39046ad672f8a0c8c415454f629c` | no | never | none |
| `0x26dff85900f72c6de3cdca738b4538104e2b4f60` | `0xa5a175e44828fe9d7eb1e4346ab4b75354c74268` | yes | 16,673,777 | none |
| `0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70` | `0xe661493a2f94cca7f0a7c0566290f9c12e69bd52` | yes | 26,541,832 | none |
| `0x287ed35ece368ad559ed6e493167c0d69889361a` | `0xab6af9a773f9cba6b15db625ac51daa2f1a894e7` | yes | 21,863,908 | none |
| `0x288e4789d0bff776bb0c670790f5b801ff0198a8` | `0x32854b045da2d7c23c6d90bea66fa114e13b7c66`, `0xbf79ead7508ad661365e1c003f2ab5fc6adc46bc` | no | 26,552,087 | none |
| `0x2945789507265d2b08319b3e4aa87a1c71d96645` | `0xa596abad907afd1424c83bfb4475e9aa4bce3d24` | yes | 25,482,378 | none |
| `0x2a5eb6515c7c36fd30079ddfaab0a1bdd6e07ef0` | `0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d` | no | 11,435,445 | none |
| `0x2a87f19dc4ff1633691813cca5b04690c3c22862` | `0x653cdb21a83b59374c194002da332d683f5678aa` | no | 22,768,200 | none |
| `0x2b1a49be01de2a0b9d665d8719669ea133a5f121` | `0x6c806eddad78a5505fce27b18c6f859fc9739bec` | yes | 26,342,126 | none |
| `0x2c4a81e257381f87f5a5c4bd525116466d972e50` | `0xec53bf9167f50cdeb3ae105f56099aaab9061f83` | yes | 26,734,646 | 1: approve |
| `0x2fcd5653d00badf7b48f22af404f8b72f9130b76` | `0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555` | no | 26,305,864 | none |
| `0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489` | `0xa8e7092e48de253077f4b0adcff102523551ad3a`, `0x8d18efd4f816ec82a649ceef2ada94d5f45114a9` | yes | 26,604,445 | none |
| `0x320ec0432cbb4f5ddd755e9564c0eadf305f5723` | `0x8a727d058761f021ea100a1c7b92536ac27b762a` | yes | 26,660,449 | none |
| `0x33953d8d61178318ca56e870b3a40d79dc8c9ba2` | `0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3` | yes | 16,418,351 | none |
| `0x38a94debfa939d46d68b154397ad215d941211a3` | `0xe7d2d8d42c9a67e88e3a09b2db39abed2fe3dea0` | yes | 19,109,829 | none |
| `0x3ffd8b918917727c6f226f4eb88e33e452802294` | `0xa106a0e6bdd7aad579c55b7a64956fe274d649db` | yes | 26,734,163 | 2: its set-up, and a read by a contract |
| `0x4274b1536e4374a7ddfbc8a7f30623fdccd27035` | `0x265818b054e8413bab870e0ce0d8ab68400cf0f9` | no | 26,180,369 | none |
| `0x46a2b84901410a81c6421104a12d6555ca286021` | `0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c` | no | 23,239,611 | 1: a read |
| `0x4d8ed5d3b577412ce3e813b711601e7d5a53c279` | `0x9cdf242ef7975d8c68d5c1f5b6905801699b1940` | no | 23,146,151 | 1: an outside account initialized it, and its own supply was minted then. Nothing has called it since |
| `0x564d81b839573761b38ceeb4c0142d1222c588b5` | `0x5beefefe23aecccc77d164ab8e9ff74e056588f1` | yes | 21,443,598 | 1: a price update |
| `0x64aa40d6865079379e41ca7cf9a001c5b962b94f` | `0xe17827609ac34443b3987661f4e037642f6bd9ba` | no | 16,186,036 | 1: initialize |
| `0x683cc9708a58160425a3d5264c34e38aa7b65137` | `0x653cdb21a83b59374c194002da332d683f5678aa` | no | 24,585,089 | none |
| `0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c` | `0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263` | yes | never | none |
| `0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5` | `0x9d106215616d7282a1f65ea615517ddf9ad9a3ed` | yes | 24,262,231 | 1: initialize, by an unrelated account |
| `0x89125b1d64648ac3c77e42dd2d30572859f8af3f` | `0xb01f8f528702d411d24c9bb8cc0e2fff779ec013` | no | 20,941,130 | none |
| `0x89d3c8ca994831d161a12143b90b0e2fe8012af5` | `0x7678dfc2406ac2d60f174813e8a79f2b69861455` | no | 22,924,096 | none |
| `0x8e534962f6151d7991ad5043f54dedf3c6fe4743` | `0x9a2667ec55c769f49906d7ab718d36ae26c23be2` | yes | 26,731,102 | none |
| `0x9354b43cd276c78aae3237f24797a889f0c19b84` | `0x3cd06b0010feba4216b85b4477125cac1e708de0` | no | 14,206,635 | none |
| `0x961e78b26f6984a2ddac42e4ce5b8014a311608e` | `0xda67b4284609d2d48e5d10cfac411572727dc1ed` | no | 26,098,789 | 4: one outside account initialized it and took ownership |
| `0x9706b14828dae737cdcb1231d1ce499598e96701` | `0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee` | no | 17,161,198 | 1: an outside account initialized it in block 26,425,081 |
| `0x99c5e231717899c7db41f5121d9047c29c82e2b7` | `0xef356dc3b8bc8e69b572dc84e4e85754c9545081` | no | 19,417,959 | none |
| `0x9a90445b8e05293368f66cf1f7874e3f24d2a392` | `0x68ba9602b2aee30847412109d2ee89063bf08ec2` | no | 20,469,006 | 3: price updates |
| `0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f` | `0x3f6d1649a1366b0e82173d33e365953f9f1cc84c` | no | 16,390,130 | none |
| `0xa9515623514532b526674b49fc3899024fc71695` | `0xa28d70795a61dc925d4c220762a4344803876bb8` | no | 16,872,167 | none |
| `0xab1231f553206916c3e582de91aee08dd52169b5` | `0xa28d70795a61dc925d4c220762a4344803876bb8` | no | 17,974,968 | none |
| `0xae324909529fc67a4de3d2afd7778222e15e6480` | `0x07adc37c53cc791c502fff9314660999eedd3c20` | no | 15,349,050 | none |
| `0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c` | `0x00550b6b6a1f8f497e5340812812e5f1cdd05500` | no | 26,410,805 | 1: initialize |
| `0xb35fb92f816741af71955ab7ab633171c1f4dfdc` | `0x33b41fe18d3a39046ad672f8a0c8c415454f629c` | no | 21,617,231 | none |
| `0xb4fd48038f0ad22155497f182052c94ab851c596` | `0x7678dfc2406ac2d60f174813e8a79f2b69861455` | yes | 26,296,625 | 1: initialize |
| `0xc27d4d350be3dfb83b13dee076ba158442aaeb71` | `0x147597b1662fbea8f5a4ccea8c538410c26b91cb` | yes | 18,710,180 | none |
| `0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e` | `0x93d070772066c977d605d69b602d316adafc25e3` | no | never | none |
| `0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8` | `0xc3759911c8e7cd877ce6461ab91c1a7b589b2b8f` | no | 21,598,417 | none |
| `0xd3815195b44035dd69e1efc705fe5c6eec757e25` | `0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7` | no | 15,213,413 | none |
| `0xd6ff705dcc6100c6785adb4e93c824be308fb21a` | `0xba2c598e11ed093079cc324fca5bbba99f616e83` | no | 25,925,037 | none |
| `0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727` | `0x33b41fe18d3a39046ad672f8a0c8c415454f629c` | no | never | none |
| `0xde889f5236eb085785d72fdf64507fcdad6ba510` | `0xad87350040158c33c78bdda40dad638ffc63cd61` | yes | 26,576,422 | none |
| `0xe90a3bc5992d30b9909eeb6a8015a7bc402d7f98` | `0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555` | no | 26,304,920 | none |
| `0xe9f1420bf4ff6a1db45baf974c84d81bea781b58` | `0xb01f8f528702d411d24c9bb8cc0e2fff779ec013` | yes | 25,278,909 | none |
| `0xea5edef175880b5c9f55457b5621dfeb1b19a32e` | `0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550` | no | 17,067,684 | 8: holders called delegate() here, which has no effect on the token |
| `0xf00d7dd883ca85cc39f89d077e563fbcafaf3117` | `0xd291e7a03283640fdc51b121ac401383a46cc623` | no | 13,252,931 | 2: approve |
| `0xf255991108a3b58ae06bfee83fc893179212268d` | `0x265818b054e8413bab870e0ce0d8ab68400cf0f9` | no | 25,767,974 | none |
| `0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2` | `0xe1406825186d63980fd6e2ec61888f7b91c4bae4` | no | 11,037,227 | none |

Registries that also stored an address but never ran it: `0x000000000000aaeb6d7670e522a718067333cd4e` (142c2f34), `0xf2ae6d52feaaa825bd1848f4a4230ae4fe770ba2` (17d0c34c), `0xc9d5d0dedd124f9351e5880469f25ab41869aeb9` (288e4789), `0x058b58c43315c538645704a85f6d878792ebfe9f` (2c4a81e2), `0x4841eb2b445e1ee2da4d88756f3a08f24f33376f` (de889f52), `0xea5edef17c4fce9c120790f3c54d6e04823de587` (ea5edef1).

## Other addresses with the same code

Searched: the same code hash anywhere on mainnet, and code of the same length from the same deployer (which finds copies that differ only in built-in addresses, and may also list a later version).

| Implementation | Other address | Who runs it | The proxy's card or row |
|---|---|---|---|
| 7ff43e65 (same hash) | `0x1b3f1335a45dcc479224601e64ac43293a618058` | nobody | none needed |
| 6d104cb9 (same hash) | `0x4ce48aa124f8faf2574603bb95a02906bacbe5f4` | nobody | none |
| de889f52 | `0x4165128dbac1df4557d7c24293c15521a6f1e37f` | `0x8f4e53e139beccf3a26b404678f461fd91e21757`, now | **none** |
| 153eff6f | `0x1040adc0e34b63ea837eb0b4ff20ecab3115e936` | `0x9c4dffb4f7e8217a8ac0555d67e125f8769284ba`, since moved | a row |
| dbe8fdf8 | `0x35ea3885bf9cfdd04dd9c6071e7660acd028ab15` | the same | a row |
| b35fb92f | `0x6281db2dbe916ab81de500228a5b84497aee927d` | the same | a row |
| b35fb92f | `0xf95d9dd029709a12c74fbf27b3abf392efd27c79` | `0x33b41fe18d3a39046ad672f8a0c8c415454f629c`, since moved | a card |
| 1d68da02 | `0xf28b44c48c572a512bfa7d2d79f09c30d0cb38be` | nobody | none needed |
| 18763f19 | `0x439130e59b40e0c726a5e18b238dc620f88c86a1` | nobody. One account, `0x5e89f8d81c74e311458277ea1be3d3247c7cd7d1`, called it directly, last in block 18,614,537 | **none** |
| 89d3c8ca | `0xddb5ba3552ecabfc1893cdab9e46e5c5f86723f3` | `0x7678dfc2406ac2d60f174813e8a79f2b69861455`, since moved | a row, settled as removed |
| 26dff859 | `0xe7c658cd45aa3a6660d38024f46ce8df295ed281` | `0x6a211290ef623d93f2e1a17b565c5af05b8e23e0`, since moved | a row |
| 26dff859 | `0x9abcab1b3bac80e4ffa1b82f443dfe4cada0021e` | nobody | none needed |
| 2769ba68 | `0x473a5cc2210c25a4e3998e461453332d9d0313ee` | `0x2d694d7d13322993586d3dd400abe76a2166afd7`, now; no supply | **none** |
| 2769ba68 | `0x975a534001fe665915485d13355029c3057244bc` | `0x333333335a28ae8a579b0f513f7baf1b7881d9d3`, now; no supply | **none** |
| 2769ba68 | `0xf8dc58641216c2c4acfba35ab71a0eaf8dcb79e3` | `0xce5eee9e9f8982d08bf63601ccc845f03b493769`, now; no supply | **none** |
| 2769ba68 | `0xd4b634b8a9a040d5dd3a6ae71002d40e73e4b6ff` | `0x11111111e3760eee6b2b6a20c64f9f8108e1781d` | a row |
| 2769ba68 | `0xfca05061c7aac810b333ba3abe1e01c9f81c9473` | `0x2222222233b849f990780acf11b91affa5825a42` | a card |
| f00d7dd8 | `0xb528e8bb2dcb99cfdea4c28bf44925ef58ab1520` | `0xd291e7a03283640fdc51b121ac401383a46cc623`, now | a card |

**Limits:** contracts and traces missing from Xatu's tables; the same source from another deployer with other built-in addresses. "Same length, same deployer" is not proof of the same code: those rows are leads.

Read by parithosh:01a25a43-beea on 2026-12-29.
