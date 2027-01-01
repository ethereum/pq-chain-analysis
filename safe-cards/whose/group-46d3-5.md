# Who paid into these Safes, and the owners' share of what they hold today

Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `../beea/who.py` and `../46d3/strict.py`, drivers for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and a plain account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an owner took out and paid in again keeps its outsiders' part. A Safe under the same owners that paid in doesn't count as theirs, because where its money came from isn't read. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x075980f3526845a9c5b58038ca9b4dab11982911

Holds $2,516,728 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0729ff91c188ebc6f290ba4e228cff72ef940044` |  | $1,497,340 | $0 | 100 |
| `0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1` |  | $0 | $1,449,020 | 100 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $646,832 | $0 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $560,004 | $0 | 0 |
| `0x83b9e8871efd189e8db3fb017cfdd57f285c21fd` |  | $499,875 | $0 | 0 |
| `0x0d6fddc8472118226d0f77812e3825df54d2c859` |  | $449,557 | $3 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $136,935 | $0 | 0 |
| `0xff09aad651888cefad81271a79b4ef7dec245f49` |  | $99,974 | $0 | 100 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $93,565 | $0 | 0 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $29,986 | $0 | 0 |
| `0xe619227533bd696f2619b1c617913c0b36e6c3d9` |  | $0 | $28,326 | 0 |
| `0x829344bb0b6859c7ce26da3f42dd922d161bec76` |  | $0 | $19,995 | 0 |

Gave an owner most of its ETH: `0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5` to `0x72e9e8de4cffa62fbec440a3aec60bb05792107f` (2 of its 2 runs).

Not the owners', by the first count: `0x0729ff91c188ebc6f290ba4e228cff72ef940044` $1,497,340, `0x55fe002aeff02f77364de339a1292923a15844b8` $646,832, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $560,004, `0x83b9e8871efd189e8db3fb017cfdd57f285c21fd` $499,875, `0x0d6fddc8472118226d0f77812e3825df54d2c859` $449,554, `0x18e296053cbdf986196903e889b7dca7a73882f6` $136,935, `0xff09aad651888cefad81271a79b4ef7dec245f49` $99,974, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $93,565.

## 0x075a40ed069763a1f7cfaac646b96b2c14f8037a

Holds $2,145,331 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: 0x0a61c71a25dc91b7a576c335d7f4770b97f4275a, 0x4c803e0761d0463ecec9cbe17b900f94beaa456d, 0x2d3d2cd54044cde2850f20d311d4d456a40b5a0f.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x04a2684a46934504a62bdf9947af166f01bf14f8` | owner | $6,308,673 | $3,592,964 | 23 |
| `0x0000000000000000000000000000000000000000` |  | $3,260,257 | $1,218,531 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $1,193,402 | $3,155,595 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $1,193,402 | 2972 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $1,193,322 | $0 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $797,927 | $0 | 209 |
| `0x746401951155863acb8dc165f37df9875e9a8068` | owner side | $0 | $529,863 | 100 |
| `0xa57ede77a67e10d5cd00ac4c92604d41a7da0785` | owner side | $0 | $398,041 | 100 |
| `0x07505a483541b6771683240e20d8f20d7b4c4051` |  | $0 | $249,935 | 45 |
| `0x1aeb01697e21e55e19ee0595d045334ad0f2ef2f` | owner side | $0 | $149,961 | 100 |
| `0x7ff52bf01986077cd819c31140300d0efc23fea5` |  | $0 | $119,969 | 0 |

Gave an owner most of its ETH: `0x22b6eb86dc704e34b4c729cfeab6caa4f57efee7` to `0x8e7c469746c638e3d622202c35f7d982c46ce12a` (1 of its 1 runs); `0x13ca6c23d700779db08d9f428d214ee218fafd37` to `0x3558e39c0f5b570d37dc323080cfa219148baf18` (3 of its 3 runs); `0x764ec81f11bd9e5e034fbf81e3cf7552ce581caa` to `0x04a2684a46934504a62bdf9947af166f01bf14f8` (5 of its 5 runs).

Not the owners', by the first count: `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $797,927.

## 0x0f575355d19f5056415e382ceeecffe0fe8433a9

Holds $5,657,525 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1553650a620ce9640d1f40413d74123eb89d7d82` |  | $8,416,767 | $12,353,087 | 0 |
| `0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7` |  | $2,054,601 | $15,840,641 | 13267 |
| `0x738744237b7fd97af670d9ddf54390c24263cea8` |  | $12,353,087 | $0 | 100 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $5,092,856 | $0 | 209 |
| `0x5f3b301b4967623fdb3ae52bb8ff4db01c460cd3` |  | $3,589,778 | $0 | 13282 |
| `0xb0aad5002141e393b48c146e095ee6cf22538dce` |  | $2,330,951 | $0 | 0 |
| `0x64df894688c5052beadc35371cf69151ebc5d658` |  | $108,342 | $0 | 13267 |
| `0x2344621d5aa6e784e8c6f4c54b0b29dd9c3ad4b6` |  | $102,310 | $0 | 13267 |
| `0x32c7dc5d9b60fdcceb3e1cc027e366b704e91482` |  | $0 | $101,266 | 1142 |
| `0x8255b952a76c4f3bb84cdaa8b4c2823e9b8d7ec3` |  | $0 | $53,539 | 1142 |
| `0x7b3b4109fcc13bd794c681a39f4d7f4321a3edc3` |  | $0 | $51,156 | 1142 |
| `0x052b82b3a096a592f3f28d4736c4796445bb98ef` |  | $16,385 | $0 | 13282 |
| `0x6e0b0a3ebee9776eefbed3d54f569b3ae1553141` |  | $0 | $8,188 | 1142 |

Gave an owner most of its ETH: `0xae173a960084903b1d278ff9e3a81ded82275556` to `0x140d001689979ee77c2fb4c8d4b5f3e209135776` (9 of its 29 runs).

Not the owners', by the first count: `0x738744237b7fd97af670d9ddf54390c24263cea8` $12,353,087, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $5,092,856, `0x5f3b301b4967623fdb3ae52bb8ff4db01c460cd3` $3,488,487, `0xb0aad5002141e393b48c146e095ee6cf22538dce` $2,330,951, `0x64df894688c5052beadc35371cf69151ebc5d658` $53,539, `0x2344621d5aa6e784e8c6f4c54b0b29dd9c3ad4b6` $51,156, `0x052b82b3a096a592f3f28d4736c4796445bb98ef` $8,188.

## 0x1279152f5ef4724191e868d17fe393d8349882c1

Holds $2,363,482 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x7e799c969ea204a8b5f4d938407d9dc64dcc09e5.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $4,048,951 | $0 | 0 |
| `0x6eb0dc4c71f1bb81a232e25843967e93b20949d3` |  | $0 | $2,233,582 | 100 |
| `0x42008c6392f552fcff9abbf310e4421eed22faf9` |  | $0 | $1,824,527 | 0 |
| `0xb48cfe40ab635f6875b570d391dff805cf3acc32` |  | $1,499,611 | $0 | 0 |
| `0x0ffb92e3d2b4709bf978756c8b8bca36e8a0ab4b` |  | $1 | $1,159,701 | 100 |
| `0x2a0a6428c19623ce0e74b69b06425e96ef8349f1` |  | $499,870 | $0 | 0 |
| `0x6aad097bfec6c6bc126be39db431c8dfceed53a2` |  | $399,897 | $1 | 100 |
| `0x30a4ebe6af35241a4f08c96167b259af017395a9` |  | $0 | $379,902 | 0 |
| `0x73315ec7c31e593b56810c2ea5646fe7e56fee27` |  | $249,935 | $0 | 100 |
| `0x540cec54609604306712ed76015e77c0edfe230e` |  | $249,935 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $109,891 | $0 | 0 |
| `0x1cd72c35cc31d024025c3c9cb0ab403608d2f767` |  | $0 | $99,974 | 0 |
| `0x6334caed9e88f8b4348fba8ba104c80243b36cc3` |  | $99,974 | $0 | 0 |
| `0x29fc5aacd613410b68c9c08d4e1656e3c890e482` |  | $99,974 | $0 | 0 |
| `0x94dbf04e273d87e6d9bed68c616f43bf86560c74` |  | $99,974 | $0 | 0 |
| `0xe67e95a8f6897b593f92e633cfca2b53db92e7ac` |  | $99,974 | $0 | 0 |
| `0xea8895824bee2841cf04bd53f7dea48eed8f8ca6` |  | $99,896 | $0 | 0 |
| `0xecf94c8d45eaa941815dc8bb17c4543cdccdd08f` |  | $0 | $97,222 | 0 |
| `0x510a7cd4ba40f7b6643f566a5d45ea55f5cd8d0e` |  | $79,921 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $74,942 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $49,988 | $0 | 100 |
| `0xf13a99222b7e613855cdbc9a667973af7aa202fe` |  | $49,987 | $0 | 23 |
| `0xa202fda5cadcfff27b7e9fc65059b780296cb7a0` |  | $49,987 | $0 | 0 |
| `0x5f65f7b609678448494de4c87521cdf6cef1e932` |  | $49,987 | $0 | 6529 |
| `0xedcdbf20e591e960169709f6f74a93f6e56523e4` |  | $24,975 | $24,994 | 0 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $34,991 | $0 | 0 |
| `0x8b308c0870dd6da8aba82119a924b9a621ed27bb` |  | $24,994 | $0 | 0 |
| `0x8686376cc9ef9bb7e31af62d7caed0143b842f77` |  | $24,994 | $0 | 0 |
| `0x297bf847dcb01f3e870515628b36eabad491e5e8` |  | $24,994 | $0 | 23 |
| `0xbb49444efe86b167d1cc35c79a9eb39110dbd5e3` |  | $24,994 | $0 | 0 |

Not the owners', by the first count: `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $4,048,951, `0xb48cfe40ab635f6875b570d391dff805cf3acc32` $1,499,611, `0x2a0a6428c19623ce0e74b69b06425e96ef8349f1` $499,870, `0x6aad097bfec6c6bc126be39db431c8dfceed53a2` $399,896, `0x73315ec7c31e593b56810c2ea5646fe7e56fee27` $249,935, `0x540cec54609604306712ed76015e77c0edfe230e` $249,935, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $109,891, `0x6334caed9e88f8b4348fba8ba104c80243b36cc3` $99,974.

## 0x1e49616fd3471cb9b961b54e355a93853dc976c9

Holds $2,183,514 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf70da97812cb96acdf810712aa562db8dfa3dbef` |  | $2,028,327 | $0 | 0 |
| `0x84953c538f9c9cf99bedaf701fa091a3be82aa3b` | Safe under the same owners | $1,748,450 | $0 | 100 |
| `0x451b5d253df4c5c1eb31d075a74dcd0826a503c7` |  | $1,258,645 | $461,354 | 0 |
| `0x790758cc856c063d6b7d21eeb330bcf2a00bfdda` |  | $908,516 | $800,793 | 0 |
| `0xf63c27490378fb7538d415f4d701fc94f6821f56` |  | $644,275 | $752,461 | 0 |
| `0x404ce14333992ba08eab809537ba3f5846d69478` |  | $0 | $1,348,664 | 0 |
| `0xc8dd0a3a62f5604c96ade697a32293b9fa1244b2` |  | $918,385 | $323,336 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $1,181,338 | $0 | 100 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $1,074,427 | $0 | 209 |
| `0x2539744f614ed892a08dbe951b1165232ad44009` |  | $0 | $992,925 | 0 |
| `0x48540970ccb76b7fd3349f8688361e4bdf318dd3` |  | $509,868 | $409,894 | 23 |
| `0x46c8d37ea1cb87c706e38944e33e976c28a59b86` |  | $0 | $836,318 | 0 |
| `0x322f92eac147c8fa82a360f613341740ac6b34b5` |  | $0 | $828,052 | 0 |
| `0x3bc9781cb0dc06773be7bd44b5862cb250d1a7ba` |  | $330,544 | $456,952 | 0 |
| `0xc4bae256f081365651f35fb6b46a43d71181f079` |  | $164,926 | $615,174 | 23 |
| `0x94e65124211e6f8bc46c970bbc42ab75db82b1e6` |  | $407,689 | $363,751 | 0 |
| `0x14840ba7fda8ee816636aa8dc73ad364dc95ab3c` |  | $705,817 | $0 | 0 |
| `0xbe8ddff40237cc1a8aa55b9ec7c88f32b38c646a` |  | $694,758 | $0 | 0 |
| `0xd801e21b04eb18fb5e3b14d84c76a8c361d2b572` |  | $0 | $694,244 | 0 |
| `0x0b12c394dabaddefc684e812c8a13af584012dd9` |  | $301,812 | $324,056 | 0 |
| `0x972516156100faf4621cc0cb94bf16130408e6ae` |  | $0 | $599,552 | 0 |
| `0x29e03536a556e2187157108d8d814d80a8f2ff22` |  | $553,440 | $0 | 0 |
| `0xc6fe7b7fbc7ef114284896a6631251cf54a8c304` |  | $518,057 | $0 | 0 |
| `0x11f54ca4390d8e800001dc201aa7a7305cd00f8c` |  | $0 | $508,517 | 0 |
| `0x315353c0c565fc3ef7e9c85ecc2458602fd179be` |  | $234,884 | $215,323 | 0 |
| `0x26a09beb36ab2c3935408bb37bcaa0638f709ecd` |  | $95,709 | $330,350 | 0 |
| `0x2abf22101d856a7d8ab26339d4ff2ec573050475` |  | $220,379 | $171,367 | 0 |
| `0x1bafc757238bfc62f94d3ba4d4b415dc9ea96591` |  | $0 | $390,887 | 0 |
| `0x0bd0e6faf004adea22c05cf112b2342dd17d9cc2` |  | $381,202 | $0 | 0 |
| `0x54c680a17fd4ff5e10e06bb16fe0c0b571066598` |  | $265,214 | $96,404 | 0 |

Gave an owner most of its ETH: `0xea6b72e21b699eafd337bd9287b5a4fecacc1e85` to `0x1d19dbe1e218f9eefc3953371347b33daa71fb7c` (1 of its 1 runs); `0x84953c538f9c9cf99bedaf701fa091a3be82aa3b` to `0xea6b72e21b699eafd337bd9287b5a4fecacc1e85` (1 of its 1073 runs); `0x4737feec41fa4466d73d5777a060ee52412c8211` to `0xea6b72e21b699eafd337bd9287b5a4fecacc1e85` (118 of its 1073 runs).

Not the owners', by the first count: `0xf70da97812cb96acdf810712aa562db8dfa3dbef` $2,028,327, `0x84953c538f9c9cf99bedaf701fa091a3be82aa3b` $1,748,450, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $1,181,338, `0xce43851485f437005ef3c1821e250c4d3c53b946` $1,074,427, `0x451b5d253df4c5c1eb31d075a74dcd0826a503c7` $797,290, `0xc8dd0a3a62f5604c96ade697a32293b9fa1244b2` $765,785, `0x14840ba7fda8ee816636aa8dc73ad364dc95ab3c` $705,817, `0xbe8ddff40237cc1a8aa55b9ec7c88f32b38c646a` $694,758.

## 0x1fc4a9fe96d79011dff2e5f8f50271c70db994b0

Holds $2,523,214 in priced tokens. Owners' share: 86.6%, 86.6%, 86.6%. Former owners: 0xaa5909d80e7282e92f7e1c2d2b62c3334c3726a5.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $5,105,776 | $6,654,366 | 0 |
| `0xe59b150ab850ce59c3be44aaa963fd5239d658f6` | owner | $4,368,451 | $960,117 | 0 |
| `0x5f1dc84ba060ea3f7429c6a7bbedd9243cf1209b` |  | $4,723,482 | $0 | 16980 |
| `0x018008bfb33d285247a21d44e50697654f754e63` |  | $0 | $4,723,482 | 2400 |
| `0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8` |  | $1,178,668 | $2,357,513 | 2400 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $1,548,284 | $0 | 2400 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $379,417 | $384,047 | 2497 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $377,608 | $377,608 | 6492 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $384,314 | $0 | 24294 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $84 | $379,500 | 3124 |
| `0x4c3ccc98c01103be72bcfd29e1d2454c98d1a6e3` |  | $0 | $379,500 | 21567 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $325,601 | $0 | 0 |
| `0x8f10b468b06c6fd214b65f87778827f7d113f996` |  | $41,949 | $32,136 | 13529 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $0 | $41,566 | 5428 |
| `0x6781b0098e3238caeede00647c9b69dd98a86a83` |  | $12,852 | $0 | 0 |
| `0x6131b5fae19ea4f9d964eac0408e4408b66337b5` |  | $0 | $12,852 | 18652 |

Not the owners', by the first count: `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $325,601, `0x6781b0098e3238caeede00647c9b69dd98a86a83` $12,852.

## 0x26a56f8dde55e62b8d00cb6a74acb7247e88c52a

Holds $2,523,434 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd8d6ffe342210057bf4dcc31da28d006f253cef0` |  | $2,523,333 | $0 | 0 |

Gave an owner most of its ETH: `0xed5b95342a7a4d2735f7d86c3d2c50cb03837446` to `0x9a6eecf99e38e40c724bf378bb8e47554c3af076` (3 of its 3 runs); `0xed0b6ad16c4ac938fb8109fd6263bf7860f4e0e5` to `0x557a4e9850ac45d6e6a4af521b8b41e2ca1ba590` (1 of its 1 runs); `0x19f0dbfba16e9e2414ab70e8cb1179e394a33cf5` to `0x0b8b8dc5ccdc7468493979973a4385eb5d2cc0a4` (1 of its 1 runs).

Not the owners', by the first count: `0xd8d6ffe342210057bf4dcc31da28d006f253cef0` $2,523,333.

## 0x363feac9ba25779d114bb48459ff443d93d3c8b1

Holds $2,304,858 in priced tokens. Owners' share: 7.9%, 11.9%, 7.9%. Former owners: 0xa1d59233c5cda6b1af6a129c7e12c9ffba348eaa.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x488c33af408dab0e9b62b7405777c5bec881f0af` |  | $10,047,821 | $9,157,823 | 0 |
| `0x48c6aaa647ad5197e85797f8eb95d7b9ce1ec5b6` |  | $1,699,985 | $802,259 | 0 |
| `0xa1d59233c5cda6b1af6a129c7e12c9ffba348eaa` | former owner | $277,262 | $0 | 0 |
| `0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9` |  | $107,664 | $38,487 | 100 |
| `0x9749ee8df466aaa08514fd0215d9a7e56bb1ab0a` |  | $91,682 | $154 | 0 |
| `0x62914793eb20dbf48c6fcf88016e2e5e4ed46331` |  | $68,490 | $0 | 0 |
| `0xc4a31ff05f1a23f9c44e50c49a905b8152bcdd83` |  | $29,985 | $29,992 | 23 |
| `0x52be1bd2923e7c3e069a1f704f0d2ae5b77cbeaa` |  | $0 | $21,382 | 0 |
| `0x7dce8f07ae10e61fe6700e3590feb4c66eeae5bc` | owner side | $6,958 | $0 | 23 |
| `0x1032a81849551a666242b0156755a4bde6401cea` |  | $6,803 | $0 | 0 |
| `0xfaf198f303c5d89e6eb586e6ec54eebfdfa56329` |  | $5,542 | $0 | 0 |
| `0x82ef0cbb725852d7cc30adea95415e23b8f433e3` | owner | $4,988 | $0 | 0 |
| `0x6e4d47dad1e97833f4ecb0ef56347ba8e6fd1c0e` | owner | $3,464 | $0 | 0 |
| `0x182429a139490f541a86cbd410e3678a39d34fab` |  | $2,925 | $0 | 0 |
| `0xdd8d6f6f88e0d689b7ad1954ab387b3bb58472c4` |  | $1,386 | $0 | 0 |

Gave an owner most of its ETH: `0xa1d59233c5cda6b1af6a129c7e12c9ffba348eaa` to `0x03eb90d1e10eed08b0b3ca1b3eb85fcfed3d94f4` (12 of its 51 runs); `0x7dce8f07ae10e61fe6700e3590feb4c66eeae5bc` to `0x03eb90d1e10eed08b0b3ca1b3eb85fcfed3d94f4` (39 of its 51 runs).

Not the owners', by the first count: `0x488c33af408dab0e9b62b7405777c5bec881f0af` $2,067,874, `0x48c6aaa647ad5197e85797f8eb95d7b9ce1ec5b6` $1,007,383, `0x9749ee8df466aaa08514fd0215d9a7e56bb1ab0a` $91,528, `0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9` $69,177, `0x62914793eb20dbf48c6fcf88016e2e5e4ed46331` $68,490, `0x1032a81849551a666242b0156755a4bde6401cea` $6,803, `0xfaf198f303c5d89e6eb586e6ec54eebfdfa56329` $5,542, `0x182429a139490f541a86cbd410e3678a39d34fab` $2,925.

## 0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc

Holds $2,581,301 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xdd021e3341a2ae4c4c72d977405a9af6f563d5f2, 0xfec72cf1e9bc9d9fa8bec43af8b723724b8260d7, 0x3ed7bf997b7a91e9e8ab9ee2f7ce983bd37d6392, 0xf71e9c766cdf169edfbe2749490943c1dc6b8a55, 0x945cb44b615812d0061d6621ff0ee5d467f387c6.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x55032650b14df07b85bf18a3a3ec8e0af2e028d5` |  | $2,272,477 | $0 | 1035 |
| `0x0000000000000000000000000000000000000000` |  | $206,063 | $0 | 0 |
| `0x09858d581f8f5ce13c164a83bfe84fd2a6a36ca0` |  | $0 | $142,796 | 100 |
| `0x3e40d73eb977dc6a537af587d48316fee66e9c8c` |  | $78,941 | $0 | 1035 |

Gave an owner most of its ETH: `0x290aa3e7533c873b3326dabfe7579e86ed951428` to `0x64379dee676ab442b48925ed603771f386510ee7` (36 of its 85 runs); `0xc234e41ae2cb00311956aa7109fc801ae8c80941` to `0x64379dee676ab442b48925ed603771f386510ee7` (40 of its 85 runs); `0xa70b638b70154edfcbb8dbbbd04900f328f32c35` to `0xf71e9c766cdf169edfbe2749490943c1dc6b8a55` (47 of its 47 runs).

Not the owners', by the first count: `0x55032650b14df07b85bf18a3a3ec8e0af2e028d5` $2,272,477, `mint` $206,063, `0x3e40d73eb977dc6a537af587d48316fee66e9c8c` $78,941.

## 0x418a0b7c33b0424965ffa0f920945cd4cf7b5670

Holds $2,016,978 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xea674fdde714fd979de3edf0f56aa9716b898ec8` |  | $44,046,386 | $58,965,420 | 0 |
| `0xd4f3d9a16b16cd6ef9d21449715861c346de700a` |  | $16,935,885 | $0 | 3575 |

Not the owners', by the first count: `0xea674fdde714fd979de3edf0f56aa9716b898ec8` $24,802,781, `0xd4f3d9a16b16cd6ef9d21449715861c346de700a` $16,935,885.

## 0x42fd8da207042db96313920831a55cbc657782c7

Holds $2,161,090 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x245c4e020911941f377508845ac9bea471e34dcb` |  | $7,185,636 | $0 | 0 |
| `0x334b0b8f776fa64b4146c4be1703dffbbd20f5dc` |  | $0 | $6,014,862 | 23 |
| `0x2d610e4eceac64e46226b70613b6d7f81e719bc2` |  | $698,819 | $0 | 23 |
| `0xd0167814ea30343454e1b26b4f07eb09dbef5a78` |  | $573,099 | $0 | 23 |
| `0x2f0f3e8d07c7d2f831335b3dd33f1577b190851d` |  | $0 | $126,012 | 0 |
| `0xae6c3d90a891f3faf9b4564d3244df1bb21e5314` |  | $0 | $125,983 | 0 |
| `0x2fb5cf3cef7e746fa78401efb7b798741ac981d9` |  | $0 | $82,636 | 0 |
| `0x58b704065b7aff3ed351052f8560019e05925023` |  | $82,623 | $0 | 0 |
| `0x7c1dd5afd5b0db1977e8c29190e63c3fd61e3ffd` |  | $0 | $29,494 | 0 |

Gave an owner most of its ETH: `0xde1dde3388a06f3e9ce5bf16b0a7c26ae22cc93b` to `0x6b8dc021c83a3c53d654923017b8930f5b27b670` (1 of its 1 runs); `0x847583867a0f423d5b051feddfe6aeddd28ca796` to `0x329d43218de0b595f26187fa1a057b39d62091b7` (2 of its 2 runs); `0xd0625424b44a99ba3804296cdecaaf686b436f82` to `0x360cf3cec8fe191dd34ad942c3063fa25c50f543` (27 of its 28 runs).

Not the owners', by the first count: `0x245c4e020911941f377508845ac9bea471e34dcb` $7,185,636, `0x2d610e4eceac64e46226b70613b6d7f81e719bc2` $698,819, `0xd0167814ea30343454e1b26b4f07eb09dbef5a78` $573,099, `0x58b704065b7aff3ed351052f8560019e05925023` $82,623.

## 0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e

Holds $2,202,311 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xca764ff72285daf2c41a7694979a07d11db95e85.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x5762face92f9fc11c2190ec06a2e31038b21092d` |  | $4,212,474 | $0 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $747,888 | $408,533 | 16165 |
| `0x090c9d2b6da60d623650c2b579a189227b3f2af1` |  | $0 | $1,007,682 | 100 |
| `0x7ce7b7fa948148b21ffb6becb7f10294175a22a9` |  | $0 | $559,135 | 23 |
| `0xa764224922a26784a24fb4afc1653bff5f971629` |  | $0 | $421,050 | 0 |
| `0xef82425af6f8a8ab9e3f470c9bc5c19b9c57b344` | owner side | $0 | $300,072 | 23 |
| `0xdb836782bb933405a8a917e3ddc0b797dcb3a135` |  | $0 | $61,579 | 23 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $61,579 | $0 | 3124 |

Gave an owner most of its ETH: `0xef82425af6f8a8ab9e3f470c9bc5c19b9c57b344` to `0x9b1d69e2a7692af3c3bac7cc896b62ddcd3c6bb9` (15 of its 15 runs); `0xd491983b44e40700ad6014daa81e3d2e61aa6680` to `0x061ce8d6e49ae0965c932e698af433b01945a028` (1 of its 1 runs).

Not the owners', by the first count: `0x5762face92f9fc11c2190ec06a2e31038b21092d` $4,212,474.

## 0x4749caf704a65ea15ab49e08e1f84d2d1038602e

Holds $2,261,568 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xdca6aca71f2ed52f6d36c0be33da33eb500fcc60` | owner | $2,261,568 | $0 | 0 |

Not the owners', by the first count: none.

## 0x4afe1df6cc422b2da695a69da888c685704a975d

Holds $2,140,296 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2b1dd853ffd79d40224d7a05246349557946f0b9` | owner | $1,789,855 | $0 | 0 |
| `0xec0d32aa89b9c0ca476ed1220747d4acb42dbdfe` |  | $0 | $325,069 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` | Safe under the same owners | $317,164 | $0 | 100 |
| `0x220bda5c8994804ac96ebe4df184d25e5c2196d4` |  | $0 | $10,725 | 21465 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $7,905 | $0 | 16165 |

Gave an owner most of its ETH: `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` to `0x15a43f791163f3f9dec3cba2e74262b63459ad3a` (1 of its 10 runs).

Not the owners', by the first count: `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $317,164.

## 0x5e0253a966ea335c28ef508db0c0794afb8c0cb2

Holds $2,362,678 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x540a31beb64f63c1c5a6ea0c82aa08a3a13b7400, 0xd9c62d7eef6cb24ad5223729543eb5234c1432a9, 0xa44c3e87f8a3716bf0dbdebcb10affaff9028e29, 0xbed3da3076afffc90bb81ce8b6121a594bb6fe28.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd1669ac6044269b59fa12c5822439f609ca54f41` |  | $29,239,748 | $0 | 3575 |
| `0xbed3c5e1d1486b61405548311f83e53636901a1c` |  | $0 | $16,534,529 | 45 |
| `0x0ef23a39cdfcb9a6bd840882f89cd754bb30f88b` |  | $0 | $7,994,631 | 45 |
| `0x44b8d728c6627fd94f0bbe445465420a5580252a` |  | $0 | $3,339,773 | 0 |
| `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` |  | $3,292,398 | $0 | 0 |
| `0xaa8ba7d4611437141192e7ceced531bc0a133efb` |  | $2,818,407 | $0 | 0 |
| `0x2d9d4f05d777f48549ea2009c484432967b22649` |  | $1,503,857 | $0 | 0 |
| `0x0df12c1add97ecf04258cc0954ec160893d161ec` |  | $196,391 | $1,149,629 | 0 |
| `0x89a49efd60f41f11c2a7c68e7dbd14c9c3801289` |  | $0 | $999,741 | 0 |
| `0x0f12c55673974974f32dfd94cdd50f74b3ba257c` |  | $926,436 | $9,990 | 0 |
| `0x44016b090631cbdbc16dc1c9251eb64215962f61` |  | $253,834 | $546,678 | 0 |
| `0x58d442370b8677ca9002321cf495319f9a6d2e58` |  | $799,793 | $0 | 0 |
| `0x98cafd670a0704cfa5c4cd8661b0d237782900d6` |  | $0 | $769,355 | 0 |
| `0xeb5f34d4287026ce04d263bd9a99bdfe94d5c73b` |  | $0 | $560,670 | 0 |
| `0x4bd74fcfec6178ae26962740992ae981ee484c43` | owner | $6,029 | $527,629 | 23 |
| `0xe59a76c7d6a3a5d41ba33bed2501e32ecd5c81c5` |  | $277,088 | $251,398 | 0 |
| `0x3c3a66aaf16e96b67cfa580b1ba59e5a8f01af05` |  | $213,977 | $299,922 | 0 |
| `0x3d5fa98d9ceea696f989374fa8c1eae6179fe5e2` |  | $244,580 | $199,948 | 100 |
| `0xa2dc93674300e9170db2cb53e58dca6f858c38c8` |  | $164,062 | $261,713 | 0 |
| `0x804b68f60765f4559b7096b158c912ed33aa0c26` |  | $328,638 | $0 | 0 |
| `0xfaa7cdb05e9fa6054a9b53d0a2f579a18b5637d1` |  | $0 | $293,150 | 0 |
| `0x034de8458c9229ebf8cc72864f51aafda1e175b3` |  | $0 | $248,269 | 0 |
| `0xf97deb1c0bb4536ff16617d29e5f4b340fe231df` |  | $239,853 | $0 | 0 |
| `0x85be2e47b81d1bea92053ce2acc7594777f134ce` |  | $0 | $210,212 | 0 |
| `0xdaf38ad7f8f7431978d6bfffa78a23e4c5f010c6` |  | $99,901 | $109,694 | 0 |
| `0x8df9efbf73043d8d95af095fea98f2c45e91521a` |  | $0 | $202,954 | 0 |
| `0x9ca33da9d11ccb2e2b0870f83c0f963573b74a43` |  | $0 | $199,948 | 45 |
| `0x0a1a7babe6f7defd5d8c7bf6625db3e1500d71eb` |  | $0 | $199,802 | 0 |
| `0xdbf5e9c5206d0db70a90108bf936da60221dc080` |  | $194,185 | $0 | 0 |
| `0x84e4999a3d11aae356677928526ae5bce734a109` |  | $0 | $189,815 | 0 |

Gave an owner most of its ETH: `0x2f988a4f26280a108a5761a889e63bd7f91d517e` to `0x6d4977ce31b639c7bc4a3758ed1dabdbca832fdd` (56 of its 56 runs); `0x540a31beb64f63c1c5a6ea0c82aa08a3a13b7400` to `0x4f397f118a9c44acdb29183d814ac0837505e38e` (2 of its 32 runs); `0xe9ce62322540a62571f695a2214b7c6a7f11e17d` to `0x4bd74fcfec6178ae26962740992ae981ee484c43` (2 of its 388 runs); `0x323339bc28028da8cd11b584747ee8ec873616b4` to `0x4bd74fcfec6178ae26962740992ae981ee484c43` (180 of its 388 runs); `0xd9c62d7eef6cb24ad5223729543eb5234c1432a9` to `0x4bd74fcfec6178ae26962740992ae981ee484c43` (10 of its 388 runs).

Not the owners', by the first count: `0xd1669ac6044269b59fa12c5822439f609ca54f41` $29,224,467, `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` $3,292,398, `0xaa8ba7d4611437141192e7ceced531bc0a133efb` $2,818,407, `0x2d9d4f05d777f48549ea2009c484432967b22649` $1,503,857, `0x0f12c55673974974f32dfd94cdd50f74b3ba257c` $926,436, `0x58d442370b8677ca9002321cf495319f9a6d2e58` $799,793, `0x804b68f60765f4559b7096b158c912ed33aa0c26` $328,638, `0xf97deb1c0bb4536ff16617d29e5f4b340fe231df` $239,853.

## 0x6d35315c8ed7d5220cadc58e8caf7681343bcde4

Holds $2,050,644 in priced tokens. Owners' share: 98.2%, 98.2%, 98.2%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $4,095,032 | $2,057,621 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $2,050,781 | $2,037,411 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $4,088,056 | 2972 |
| `0xbf8daf10de2fab83a9365bf03cd30bb24860710d` |  | $2,037,149 | $1,999,482 | 283 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $2,050,644 | $0 | 0 |
| `0x268c7ee08c8ead5981b27cbbb64486c843ac5d9c` | owner | $1,000,867 | $0 | 0 |
| `0x650b27c1c331bd40c436d29e85839d4051857998` | owner | $998,844 | $100 | 0 |
| `0xee9864abd8a0870b3812daf354014662c7c271aa` |  | $1,000 | $1,000 | 283 |

Gave an owner most of its ETH: `0x55c2530ef6515bae9a2436a8739818937535792c` to `0x650b27c1c331bd40c436d29e85839d4051857998` (4 of its 4 runs); `0x1455adc177d20e8ba6603b1bf73b3023f0f79a80` to `0x268c7ee08c8ead5981b27cbbb64486c843ac5d9c` (9 of its 9 runs).

Not the owners', by the first count: `0xbf8daf10de2fab83a9365bf03cd30bb24860710d` $37,667.

## 0x6e0a1ddad894e6466d405bb73377f0a257278d74

Holds $5,854,740 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xb92bbc34f642476038f47c3ace1228e9c41f0531, 0x363e29d78b620405a36086b3bd50f8a286eb0fda, 0xaa39971b5995ed5e1009f719adf941cb613ae199, 0x655fb3e8276ba32f4c05ebea31fdb97369a43a65, 0x1e34ae8257f648cdee1c54a6c271fb0518da37a6.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $16,758,684 | $13,667,152 | 0 |
| `0xdbf5e9c5206d0db70a90108bf936da60221dc080` |  | $21,867,947 | $113,689 | 0 |
| `0x4da27a545c0c5b758a6ba100e3a049001de870f5` |  | $6,476,374 | $9,760,140 | 2309 |
| `0xdbefb887662ca19cd485381f3386fe5f8537b910` |  | $0 | $12,684,697 | 0 |
| `0x54b8c65f0635fd91c8729dd3269c630d9aed54e5` |  | $9,827,314 | $0 | 45 |
| `0xaa9f8b6c6d1ca0d5abd96357a7871864173edb3c` |  | $0 | $5,899,322 | 0 |
| `0x93c4b944d05dfe6df7645a86cd2206016c51564d` |  | $2,471,965 | $2,298,869 | 2151 |
| `0x1111111254eeb25477b68fb85ed929f73a960582` |  | $2,459,196 | $2,309,229 | 22484 |
| `0x4655b6a10c83d6beff1dc7116436cfd8b4f8d48a` |  | $4,409,150 | $0 | 522 |
| `0x8707f238936c12c309bfc2b9959c35828acfc512` |  | $2,125,767 | $2,125,767 | 7247 |
| `0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9` |  | $0 | $4,217,802 | 2876 |
| `0x4f3a120e72c76c22ae802d129f599bfdbc31cb81` |  | $4,118,689 | $1,969 | 100 |
| `0x1e1357db875454accefd4e13b0aadf2864341601` |  | $1,999,482 | $1,999,482 | 248 |
| `0xce84449a8ebec019ac110a4b6662e55d0fd9f228` |  | $6 | $3,036,677 | 0 |
| `0xf8191d98ae98d2f7abdfb63a9b0b812b93c873aa` |  | $2,536,610 | $0 | 0 |
| `0x02950460e2b9529d0e00284a5fa2d7bdf3fa4d72` |  | $1,032,891 | $999,741 | 23509 |
| `0x0f889a071a49ae931b8a3341a4ca0dfe858557e7` |  | $0 | $1,910,895 | 0 |
| `0xf1a6d3273ab0ba8c18cb887bf2e215e458d1cb91` |  | $31 | $1,901,504 | 0 |
| `0x7fc7c91d556b400afa565013e3f32055a0713425` |  | $1,595,010 | $0 | 534 |
| `0x21dc7a1c0569acfeffff9e13e8df65b414fca1b3` |  | $0 | $1,522,503 | 0 |
| `0x9d39a5de30e57443bff2a8307a4256c8797a3497` |  | $0 | $1,505,081 | 17299 |
| `0xbfcc8a623d65de70a0641040241249ffb62bf6c7` |  | $700,530 | $700,530 | 3947 |
| `0xb7c576bbe6cdf3606db5aa7c7f24297f29a6ee14` |  | $0 | $1,097,017 | 0 |
| `0x30d3bbae8623d0e9c0db5c27b82dcda39de40997` |  | $0 | $999,741 | 100 |
| `0x7e4c08cadf397d6f7b364a1fe6cf338beae83275` |  | $0 | $999,741 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $654,829 | $221,049 | 16165 |
| `0xc9c5d3da313f293108c21e8a36d2f4e879d4fc6d` |  | $847,264 | $0 | 0 |
| `0x2099e7e820de886231c61970da4862bc44244b45` |  | $0 | $749,806 | 100 |
| `0x25f2226b597e8f9514b3f68f00f494cf4f286491` |  | $612,023 | $0 | 100 |
| `0xceb69f6342ece283b2f5c9088ff249b5d0ae66ea` |  | $559,467 | $0 | 0 |

Gave an owner most of its ETH: `0x81d2b644b64296725a7de123b965b699a165aa79` to `0x7300b36d2e7bf097b8dc1c394c306d6d0dead549` (3 of its 3 runs); `0x4b3f1048c55faa0c0873e249e541139360501f2a` to `0x2466a85341e3a7f24bde0d7e1e055b15617fef91` (1 of its 19 runs); `0x6795bccec7a9a3fdf2b358095829ed4da835f36a` to `0x2466a85341e3a7f24bde0d7e1e055b15617fef91` (1 of its 19 runs); `0x196a2a9a22c2fd8f5107e97df9ad14a23e81982b` to `0x81d2b644b64296725a7de123b965b699a165aa79` (13 of its 115 runs); `0x3bdcb84d6fa54d455fc4531e1c6506ee61ac048a` to `0x81d2b644b64296725a7de123b965b699a165aa79` (8 of its 115 runs); `0x716d639136844953b6f3b829ecc9929d6f7a017f` to `0x4b3f1048c55faa0c0873e249e541139360501f2a` (13 of its 52 runs).

Not the owners', by the first count: `0xdbf5e9c5206d0db70a90108bf936da60221dc080` $21,754,258, `0x54b8c65f0635fd91c8729dd3269c630d9aed54e5` $9,827,314, `0x4f3a120e72c76c22ae802d129f599bfdbc31cb81` $4,118,098, `0xf8191d98ae98d2f7abdfb63a9b0b812b93c873aa` $2,536,610, `0xc9c5d3da313f293108c21e8a36d2f4e879d4fc6d` $847,264, `0x25f2226b597e8f9514b3f68f00f494cf4f286491` $566,768, `0xceb69f6342ece283b2f5c9088ff249b5d0ae66ea` $559,467, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $213,945.

## 0x6e6f7a17bef1bc85b3dc702b385dd2aeece4e399

Holds $2,336,128 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x74c344ca69ab6b9e18ded665d5a4ccac9e9055f6` |  | $2,014,371 | $0 | 0 |
| `0xef1421de2700548fdc004f859ae2094c42e84adf` |  | $321,753 | $0 | 0 |

Gave an owner most of its ETH: `0xd1cec8ea67b3c943aadbb25889a2187edd6a003d` to `0xc12b859a93171f1e803553cc971e602944c7cad9` (1 of its 1 runs).

Not the owners', by the first count: `0x74c344ca69ab6b9e18ded665d5a4ccac9e9055f6` $2,014,371, `0xef1421de2700548fdc004f859ae2094c42e84adf` $321,753.

## 0x77d33e112ba5f8c31db37b79460ac58bb4058197

Holds $2,588,433 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x96e6bd358be970895a2e04db44e852b9ee60c792` |  | $0 | $1,446,207 | 0 |
| `0xaea97b739dcd6f5b586586cb7a538d60ba96a757` |  | $749,806 | $0 | 51 |
| `0x1af6becf1bb1305139570d8d9d8aadd86a201b3b` |  | $749,258 | $0 | 0 |
| `0x7faf0127a94a93c9aea659d8ea1a5d4da96ef28c` |  | $520,142 | $0 | 0 |
| `0x4b7198865ebc1ff7dc40c0e6debe1043f254309f` |  | $0 | $499,505 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $349,554 | $0 | 0 |
| `0x33ddd548fe3a082d753e5fe721a26e1ab43e3598` |  | $299,703 | $0 | 0 |
| `0xfba68b7d4f94df4870b1e66dfc1299061eedd98b` |  | $299,703 | $0 | 0 |
| `0xa90587377185c35c55d99e7c83d03f6894a66fc6` |  | $0 | $269,930 | 0 |
| `0xa8d36aab199f876801ccce93f154ed0575323868` |  | $0 | $263,176 | 0 |
| `0x067209cb236bdd53c5d6599d38576271889d991b` |  | $249,935 | $0 | 0 |
| `0xe1d3baa26d94f53897efbeb550d95cc2ab72d5f7` |  | $249,935 | $0 | 0 |
| `0x0349923ae2b35ff4f0099869aeea99d1f3fd12a9` |  | $249,835 | $0 | 0 |
| `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` |  | $249,794 | $0 | 0 |
| `0x9f25696544d34055265e6aba69c0830cbf6cf931` |  | $199,948 | $0 | 0 |
| `0xbbb6e8eabfbf4d1a6ebf16801b62cf7bdf70ce57` |  | $199,948 | $0 | 0 |
| `0xfdb16996831753d5331ff813c29a93c76834a0ad` |  | $199,802 | $0 | 0 |
| `0xc2ade8cfaff769e297634b5fda4ac745e021f86f` |  | $0 | $174,827 | 0 |
| `0xfc9f7928d38ace625007e8d9301432d52112b365` |  | $149,852 | $0 | 0 |
| `0xf3a65d7f3457e0a51c098108421a7acc2936911c` |  | $0 | $149,852 | 0 |
| `0x6d16749cefb3892a101631279a8fe7369a281d0e` |  | $124,876 | $0 | 23 |
| `0xd266d61ac22c2a2ac2dd832e79c14ea152c998d6` |  | $124,876 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $100,001 | $0 | 0 |
| `0xe84638119acd8b7c4c1de08d03027c7a46bd4ae1` |  | $99,974 | $0 | 0 |
| `0x6e824728fe9bcd148241538f2a24e160c163093f` |  | $99,901 | $0 | 0 |
| `0xf306a521c9efeaf9cc97e013de88b0e1eea7cb89` |  | $99,901 | $0 | 23 |
| `0xf008da535839044bee9e5900007ad1a3e1608760` |  | $0 | $49,987 | 906 |
| `0x1814af0769fb828096ec0037b7167748786b6144` |  | $49,950 | $0 | 0 |
| `0x9998487d5aedd5050e22d6d83bfe751547b4c0e0` |  | $24,975 | $0 | 0 |

Not the owners', by the first count: `0xaea97b739dcd6f5b586586cb7a538d60ba96a757` $749,806, `0x1af6becf1bb1305139570d8d9d8aadd86a201b3b` $749,258, `0x7faf0127a94a93c9aea659d8ea1a5d4da96ef28c` $520,142, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $349,554, `0x33ddd548fe3a082d753e5fe721a26e1ab43e3598` $299,703, `0xfba68b7d4f94df4870b1e66dfc1299061eedd98b` $299,703, `0x067209cb236bdd53c5d6599d38576271889d991b` $249,935, `0xe1d3baa26d94f53897efbeb550d95cc2ab72d5f7` $249,935.

## 0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3

Holds $2,320,153 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2e1b01adabb8d4981863394bea23a1263cbaedfc` | Safe under the same owners | $7,791,533 | $3,501,440 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $3,501,440 | $5,471,380 | 16165 |

Gave an owner most of its ETH: `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` to `0x3126c94c032a1d9be9294cf5be2da99255b00cc8` (11 of its 11 runs); `0x3126c94c032a1d9be9294cf5be2da99255b00cc8` to `0xacd204885e9ea069c1cd3e4b12a75ce478de6f1d` (9 of its 9 runs); `0x8a3c66b30e2bbe5c2b1cff1054d869171fb87766` to `0x52a8305f29f85bec5fa6ee78b87ddd2218d8e12e` (3 of its 4 runs).

Not the owners', by the first count: `0x2e1b01adabb8d4981863394bea23a1263cbaedfc` $4,290,093.

## 0x7a8b1266e4ef5cdac8a97fb26064181c33280c0c

Holds $2,043,240 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xbb0623bda2849058a9b645236efa72a15c5c3fc7, 0x4bae0397cfb08aabb97e0bc7827ea6cf74e5acbb.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $664,735 | $0 | 0 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $413,212 | $0 | 0 |
| `0xe67e55cb752a3432c96a3c8eb1bf03eb8f39e35b` |  | $399,896 | $0 | 0 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $299,957 | $0 | 0 |
| `0x6598abfe66d2e9fbce8bfc9bc7627680de80a9cf` |  | $277,105 | $0 | 0 |
| `0x21020b512cb35b607aaaa27be54b44af85b72142` |  | $0 | $249,917 | 0 |
| `0x6efcbade7bb829f7e3d8687fe94674dfd56f2fd3` |  | $0 | $249,752 | 0 |
| `0xc4ab3bf5dcbda168692a97432c8285902c0d8260` |  | $199,812 | $0 | 0 |
| `0x3d9122951357c89394d6b698a2e6adfceffd74b7` |  | $189,951 | $0 | 0 |
| `0x8bca350c2750b0bdf8e915b8128f9cf31f5e4a76` |  | $0 | $169,832 | 0 |
| `0x989e5dfc8e380f9b830272699fd1739871db61d9` |  | $0 | $149,852 | 0 |
| `0xdd86942515147ef1c8caba95f19bf426f3d6911c` |  | $109,671 | $0 | 0 |
| `0x91d1409042e491f49a458aca5d6c550b5e078159` |  | $101,825 | $0 | 0 |
| `0xf9b19b1bd9eec93aa066d126769a2b6a4b28748a` |  | $0 | $99,901 | 100 |
| `0x6ede3587a3e6f9bcbb0df606fabcfc39a07fda6a` |  | $99,901 | $0 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $86,341 | $0 | 0 |
| `0x065ac3d33fec104fba9f2f4d674afaa7c4ebcf43` |  | $83,521 | $0 | 0 |
| `0x7707c316c184b97ac35e1e42e60c53d11c7d22ac` |  | $0 | $49,960 | 0 |
| `0xa3fa03282a8b796d0e00ecf5b1656b7e5cbbef01` |  | $36,291 | $0 | 0 |
| `0x73e6cebca996e8802b0e5e4282a2d9f90c152d9a` |  | $25,225 | $0 | 0 |
| `0xf445ba6d2bad53faa50ea4cb88fd7c134f2ac423` |  | $24,978 | $0 | 0 |
| `0xc5c1edb9fb3e4438feba613dc8fb309d6a9a594e` |  | $0 | $24,975 | 0 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $24,875 | $0 | 0 |

Gave an owner most of its ETH: `0xf1f2f4594b5fd24a52cf85f4e009c89903a014c0` to `0x4a90cb94921cf2f552be3ca3a3fdfd648c9719d8` (1 of its 1 runs); `0x69c648dc3dc1dcb6524b23a693a5537f1615d26e` to `0x397d88eb9cb80c01b46822e2f508cf29202b847a` (7 of its 7 runs).

Not the owners', by the first count: `0x18e296053cbdf986196903e889b7dca7a73882f6` $664,735, `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $413,212, `0xe67e55cb752a3432c96a3c8eb1bf03eb8f39e35b` $399,896, `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $299,957, `0x6598abfe66d2e9fbce8bfc9bc7627680de80a9cf` $277,105, `0xc4ab3bf5dcbda168692a97432c8285902c0d8260` $199,812, `0x3d9122951357c89394d6b698a2e6adfceffd74b7` $189,951, `0xdd86942515147ef1c8caba95f19bf426f3d6911c` $109,671.

## 0x86b66a4a474c15d3e80d1bef6ff9a332a2bbf2de

Holds $2,260,875 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x46f09669bab445ab2d3979d0fb446e7c25c606d8` | owner | $1,934,691 | $0 | 0 |
| `0xbeef02961503351625926ea9a11ae13b29f5c555` |  | $0 | $1,037,600 | 23 |
| `0x2ad5004c60e16e54d5007c80ce329adde5b51ef5` |  | $1,036,044 | $0 | 7769 |
| `0x597df19f33fe0df57a5523fc3b396515085ae0cc` | owner | $326,294 | $160,729 | 0 |
| `0xde1ba1d057129e73185827a110711ac2257f18e7` | owner | $124,047 | $31 | 0 |
| `0x069804a78cb268e11a157a64e13be6f45272c48b` | owner | $42,846 | $0 | 0 |
| `0x6d253fe2e1701426c56c375a237be69fae8141cb` |  | $0 | $4,995 | 23 |

Of $2,428,185 that the owners' side paid in, $21,325 had reached the payer from other accounts within 50,400 blocks before: `0xbd107261f4c158a0f4c656ba8ab25f897dbe547a` $21,325. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x597df19f33fe0df57a5523fc3b396515085ae0cc` to `0x46f09669bab445ab2d3979d0fb446e7c25c606d8` (1 of its 1 runs); `0x069804a78cb268e11a157a64e13be6f45272c48b` to `0x7ac8839b7fb10407248db99315ad9561c18d5d5b` (1 of its 1 runs); `0xbd107261f4c158a0f4c656ba8ab25f897dbe547a` to `0x069804a78cb268e11a157a64e13be6f45272c48b` (1 of its 1 runs).

Not the owners', by the first count: none.

## 0x86c024da9d79593e666ec685437315c35bd5cdc8

Holds $2,078,797 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x25ba6894d2ec3853424ecc86ae71ad293b3147d0` | owner | $2,078,800 | $3 | 0 |

Gave an owner most of its ETH: `0x25ba6894d2ec3853424ecc86ae71ad293b3147d0` to `0xe506d54d0f3e720619a97c4fdf801221e694d52e` (2 of its 2 runs).

Not the owners', by the first count: none.

## 0x89fe8bea12d13e8a1f0f2e0fddb94af1321be317

Holds $2,400,634 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x8bda577897ffdba5f042ab07787462876250547f` | owner | $1,499,611 | $0 | 0 |
| `0xd11a46ade220156d1c65991dec6bd7c0cef71530` |  | $901,023 | $0 | 0 |

Of $1,499,611 that the owners' side paid in, $1,499,611 had reached the payer from other accounts within 50,400 blocks before: `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $1,499,611. That part counts as theirs in the shares above.

Not the owners', by the first count: `0xd11a46ade220156d1c65991dec6bd7c0cef71530` $901,023.

## 0x91d65caf4b9562779e39a30ea492bd4b02a9acbb

Holds $2,161,344 in priced tokens. Owners' share: 60.7%, 61.9%, 60.7%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x70668bd4a6b3c0a0ee621fa24f2cfe5d570f1ffc` |  | $0 | $2,327,703 | 0 |
| `0x7639ea01c246538bc631cab449901b65f475de0f` |  | $2,144,139 | $0 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $1,622,006 | $0 | 0 |
| `0xad1d64a4e6a93b79581a8a0aa5816b6e4552b8bd` |  | $0 | $1,539,486 | 5354 |
| `0xaa96614e4adc6d12146dc168d85b4588fd599ec8` | owner | $1,303,044 | $0 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $769,743 | 1035 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $766,074 | 6492 |
| `0xeb2629a2734e272bcc07bda959863f316f4bd4cf` |  | $296,425 | $0 | 0 |
| `0x5ae18d84f25f911c4e8e50130d258b7239b9b0c1` |  | $249,905 | $0 | 0 |
| `0xb5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511` |  | $198,594 | $0 | 0 |
| `0xf60c2ea62edbfe808163751dd0d8693dcb30019c` |  | $132,454 | $0 | 0 |
| `0x4e452623763c5856c900e9aec19f1f5f2b3543cb` | owner | $41,694 | $6,482 | 0 |
| `0x6a630c290ee68010aea4ecd463563be21a6a26df` |  | $0 | $13,052 | 0 |
| `0x620c742d310d6095e5ab5a09d572e7a4777a9bcd` |  | $13,047 | $0 | 0 |
| `0xcad621da75a66c7a8f4ff86d30a2bf981bfc8fdd` |  | $11,760 | $0 | 0 |
| `0x6a36e1b06501a6862211ddbe2d199d3a49a825f5` |  | $6,158 | $0 | 0 |
| `0x0e58b285118ebcd7eecc013e8a630af594e4b80c` |  | $1,682 | $0 | 0 |
| `0xf91dcb2a7bd7bce3721edef24e05520621a98917` |  | $0 | $1,565 | 0 |
| `0xddfabcdc4d8ffc6d5beaf154f18b778f892a0740` |  | $1,539 | $0 | 0 |
| `0x3cd751e6b0078be393132286c442345e5dc49699` |  | $1,539 | $0 | 0 |
| `0x7e7cf285109097d5165fcb652ba626a6aba8eb31` |  | $1,534 | $0 | 0 |

Of $1,344,728 that the owners' side paid in, $4,989 had reached the payer from other accounts within 50,400 blocks before: `0x13e532208408d6678d1e9d0a8786a8bac2440b3e` $4,989. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x4e452623763c5856c900e9aec19f1f5f2b3543cb` to `0x3350a6bc68d84f47789f7bf3d330da4c0d3eda48` (1 of its 1 runs); `0x922aff0eaef1f60dea55536cfadfa87267cadac3` to `0xaa96614e4adc6d12146dc168d85b4588fd599ec8` (2 of its 17 runs).

Not the owners', by the first count: `0x7639ea01c246538bc631cab449901b65f475de0f` $2,144,139, `0xeb2629a2734e272bcc07bda959863f316f4bd4cf` $296,425, `0x5ae18d84f25f911c4e8e50130d258b7239b9b0c1` $249,905, `0xb5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511` $198,594, `0xf60c2ea62edbfe808163751dd0d8693dcb30019c` $132,454, `0x620c742d310d6095e5ab5a09d572e7a4777a9bcd` $13,047, `0xcad621da75a66c7a8f4ff86d30a2bf981bfc8fdd` $11,760, `0x6a36e1b06501a6862211ddbe2d199d3a49a825f5` $6,158.

## 0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d

Holds $2,056,542 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xc025c7318d830b2f0a9a4549c16e78f47b8d3b58.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2f410732e855d185ebea9d7d6aef932068648281` |  | $0 | $15,271,444 | 100 |
| `0x2cff890f0378a11913b6129b2e97417a2c302680` |  | $13,888,078 | $0 | 0 |
| `0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146` |  | $3,632,348 | $0 | 5141 |
| `0x2d4f72825c5908b6fca5a624f1b412b6e1d79bb4` | owner side | $0 | $1,930,674 | 0 |
| `0x45312ea0eff7e09c83cbe249fa1d7598c4c8cd4e` |  | $835,799 | $836,202 | 15254 |
| `0x3e269e7a96f876c81ca096b24d9419c2d73e99f8` |  | $0 | $1,568,375 | 0 |
| `0x1f21d09c65bc8af92634dcd5a100b6d04f0c81c3` |  | $966,329 | $0 | 5615 |
| `0x097e73989e077eadfcc623a3ddbec62a6348effb` |  | $837,837 | $0 | 0 |
| `0x067cb62f4dcc0a45edcb6b7c018d4077abd10c67` |  | $470,870 | $0 | 11503 |
| `0xf5e10380213880111522dd0efd3dbb45b9f62bcc` |  | $405,240 | $0 | 19788 |
| `0xf70da97812cb96acdf810712aa562db8dfa3dbef` |  | $228,993 | $0 | 0 |
| `0x8443e89848ef39017184c42171388674c551ff9a` |  | $159,188 | $0 | 4308 |
| `0x0000000000000000000000000000000000000000` |  | $65,403 | $0 | 0 |
| `0xe3985e6b61b814f7cdb188766562ba71b446b46d` |  | $56,513 | $0 | 8466 |
| `0x9025b8ff35ca44f7018c3a37fe0f69e63dbb0743` |  | $44,038 | $0 | 5748 |
| `0x4600b8b077ac7d374c4768e328768e9575e8f198` |  | $27,301 | $0 | 0 |
| `0xc0dfdb9e7a392c3dbbe7c6fbe8fbc1789c9fe05e` |  | $23,033 | $0 | 5567 |
| `0x440a8697af83881878f141e98e84877608266fe8` |  | $10,101 | $0 | 7440 |
| `0x394311a6aaa0d8e3411d8b62de4578d41322d1bd` |  | $4,891 | $0 | 23 |
| `0xfd03abcadaf3f930fa4e37eb2f6ea3a44a41b7f0` |  | $3,391 | $0 | 18817 |
| `0x07ae8551be970cb1cca11dd7a11f47ae82e70e67` |  | $1,948 | $0 | 0 |

Gave an owner most of its ETH: `0x2d4f72825c5908b6fca5a624f1b412b6e1d79bb4` to `0x03f0f2196b77881e4e3e48cf140e348b6ddd0d81` (11 of its 11 runs); `0xfdd9782bb9f55e007ccd8531f8f48f1d88ff6eba` to `0xbe9ea0e5d4114770238797c89436bd9ccb7aafb1` (8 of its 8 runs).

Not the owners', by the first count: `0x2cff890f0378a11913b6129b2e97417a2c302680` $13,888,078, `0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146` $3,632,348, `0x1f21d09c65bc8af92634dcd5a100b6d04f0c81c3` $966,329, `0x097e73989e077eadfcc623a3ddbec62a6348effb` $837,837, `0x067cb62f4dcc0a45edcb6b7c018d4077abd10c67` $470,870, `0xf5e10380213880111522dd0efd3dbb45b9f62bcc` $405,240, `0xf70da97812cb96acdf810712aa562db8dfa3dbef` $228,993, `0x8443e89848ef39017184c42171388674c551ff9a` $159,188.

## 0xaaa5039925f7e567bde2fc187e60cf559577db72

Holds $2,487,847 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xfb480d337ae858ea8a383db0c5667566df5d035e` | owner | $2,487,847 | $0 | 0 |

Not the owners', by the first count: none.

## 0xb6588f7d74a615abd74b40d15a5c81521ca0d857

Holds $2,083,383 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe4da83a0fe10b14e51554e4a743260115b1fdd69, 0xd6fecfa669856a3d1a492f1b05963760c34ad8fe.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0e6f10f70dce59601511a9d88744cba487b212b5` |  | $0 | $2,098,656 | 0 |
| `0x26a7edb85a86ade21a714064e5aed39d26beb8c2` |  | $1,999,482 | $2 | 0 |
| `0x57f78a020dfe5facd57ae14e1fb4ae5f24d5af75` |  | $0 | $1,999,482 | 0 |
| `0x9d98487f5eae15e8f9d2ee2b8485dad1d7024198` |  | $1,599,512 | $0 | 0 |
| `0x23ee4041bc4f14935fe6d8b25e05bdec7d6f00a1` |  | $1,093,299 | $0 | 23 |
| `0x1b70102408fed3fe60eb87b881c2c3806883e3a2` |  | $900,185 | $0 | 23 |
| `0x98676e2833658882295e28ab3af260ddf71e21f4` |  | $861,545 | $0 | 0 |
| `0x33071af7721da351a7ee6832f2a131a54fbb27b0` |  | $714,539 | $0 | 0 |
| `0x4ae66dffaf3bcaea7d560e62e4e59952c9174273` |  | $0 | $649,832 | 100 |
| `0xd2470446167d1166c93fdd5236225c94d0fd01ef` |  | $574,009 | $0 | 0 |
| `0xbe9ceb3d743ef2f85bc0c9dd442def9e91d72973` |  | $0 | $499,870 | 100 |
| `0x6aeeeda2be903dc17b598d336c14df74dac8c44b` |  | $0 | $452,603 | 0 |
| `0x44a7a2521bd8ad33bf52a2977f904c4eff94dfb8` |  | $399,604 | $0 | 0 |
| `0xbff7b2893a8f5e58633d1bad94c29abb09aba1a4` |  | $355,124 | $0 | 0 |
| `0x8de1e172613d5c67e688905f695673532321cf91` |  | $0 | $299,813 | 100 |
| `0x29609bd06cf805c3f4e92eaa0d2bdc69c7662f2e` |  | $207,980 | $0 | 0 |
| `0x0e533b4eedd5bb6049b9c2203a4eeaa3d9e39079` |  | $0 | $174,955 | 23 |
| `0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26` |  | $0 | $149,961 | 100 |
| `0xd6c869121021de9a8dea0771e1f79ae8099e4cd9` |  | $0 | $99,974 | 0 |
| `0x4c436a644d8b9b45486a136aaae74e6fb08fcca0` |  | $0 | $89,977 | 0 |
| `0x8290eaf0765e3a02d245f265be1a5268e503c68f` |  | $0 | $64,893 | 0 |
| `0xd18f014245e8911a69bf4289473814c1c305f950` |  | $27,993 | $27,993 | 0 |
| `0x389380ae7e2c1b47849fedd4498873e82d77abab` |  | $54,326 | $0 | 0 |
| `0xc22f3dddb08086c63e702b65e2a883410cb3b160` |  | $0 | $31,605 | 0 |
| `0xe636e237eb330876fd850885d9fab209446418d4` |  | $0 | $24,994 | 0 |
| `0xe73758246b700bffd2e54271029a30e9593f2ede` |  | $0 | $24,994 | 0 |
| `0xaf86716c5fc18890e09d0df2617d4c083050ff52` |  | $0 | $19,980 | 0 |
| `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` |  | $19,980 | $0 | 0 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $10,018 | 5176 |
| `0xa75cfbd171d01b270755391e565fefb9f6248282` |  | $0 | $4,699 | 0 |

Gave an owner most of its ETH: `0xc8f869a1cd16c4448e544f466a0b08c62c0e82d2` to `0x1c774bf6be207b18855082bf8d64a729a78b60bd` (9 of its 9 runs); `0xd6fecfa669856a3d1a492f1b05963760c34ad8fe` to `0x72a17221c061d5e291c9fdd964f7611d56b0c25b` (3 of its 5 runs); `0x630258c73928157a7e232e669ae1e282bcb1ac9a` to `0x42e964ff365ec71728f07c24a344e8715d73d4da` (2 of its 2 runs); `0xdcf2f5bda501ca23633f79c6806d12bb418011a2` to `0xe4da83a0fe10b14e51554e4a743260115b1fdd69` (4 of its 15 runs); `0x67161a2a30c2c3f0ee6454cff77ff85729786663` to `0xd6fecfa669856a3d1a492f1b05963760c34ad8fe` (18 of its 18 runs).

Not the owners', by the first count: `0x26a7edb85a86ade21a714064e5aed39d26beb8c2` $1,999,480, `0x9d98487f5eae15e8f9d2ee2b8485dad1d7024198` $1,599,512, `0x23ee4041bc4f14935fe6d8b25e05bdec7d6f00a1` $1,093,299, `0x1b70102408fed3fe60eb87b881c2c3806883e3a2` $900,185, `0x98676e2833658882295e28ab3af260ddf71e21f4` $861,545, `0x33071af7721da351a7ee6832f2a131a54fbb27b0` $714,539, `0xd2470446167d1166c93fdd5236225c94d0fd01ef` $574,009, `0x44a7a2521bd8ad33bf52a2977f904c4eff94dfb8` $399,604.

## 0xbdcc8546d6fb1c0d28ddcd20c880f17188973a65

Holds $3,180,461 in priced tokens. Owners' share: 36.3%, 36.3%, 36.3%. Former owners: 0x638c0353192caa792e2d679f144da80ca1512682.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $999,250 | $562,814 | 0 |
| `0xba12222222228d8ba445958a75a0704d566bf2c8` |  | $1,467,063 | $0 | 24512 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $547,104 | $497,618 | 21203 |
| `0x1367d4854424847a240ce666c576be2294dae099` |  | $902,063 | $0 | 0 |
| `0x6a000f20005980200259b80c5102003040001068` |  | $414,586 | $412,582 | 24562 |
| `0x0fe4f44bee93503346a3ac9ee5a26b130a5796d6` |  | $412,266 | $412,266 | 2151 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $412,582 | $411,036 | 5428 |
| `0x48c11b86807627af70a34662d4865cf854251663` |  | $395,086 | $412,266 | 2112 |
| `0xb157ba30e3467ddbc844f14f02b4ba741f1d549f` | owner | $427,998 | $0 | 0 |
| `0xfa1fdbbd71b0aa16162d76914d69cd8cb3ef92da` |  | $411,178 | $0 | 1909 |
| `0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8` |  | $0 | $411,178 | 2400 |
| `0x0b8c700917a6991fea7198ddfc80bc8962b5055d` |  | $0 | $400,266 | 5763 |
| `0x718fdf375e1930ba386852e35f5bafc31df3ae66` | owner | $182,516 | $0 | 0 |
| `0xea1a6307d9b18f8d1cbf1c3dd6aad8416c06a221` |  | $63,247 | $61,043 | 24458 |
| `0xf0d4c12a5768d806021f80a262b4d39d26c58b8d` |  | $61,043 | $56,571 | 14642 |
| `0xdd3f50f8a6cafbe9b31a427582963f465e745af8` |  | $0 | $115,952 | 12350 |
| `0x61f96ca5c79c9753c93244c73f1d4b4a90c1ac8c` |  | $91,511 | $0 | 45 |
| `0x397ff1542f962076d0bfe58ea045ffa2d347aca0` |  | $0 | $91,511 | 9079 |
| `0x013cca36de0cf05c8954f30cedf5ba53d2839300` |  | $87,884 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $37,580 | $43,013 | 16165 |
| `0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f` |  | $77,332 | $0 | 17762 |
| `0x74f9644cee51d112588119de149bba2e90318b06` |  | $0 | $67,541 | 0 |
| `0x24ae2da0f361aa4be46b48eb19c91e02c5e4f27e` |  | $56,571 | $0 | 13654 |
| `0xb3857de7a40b5843f454de1a00a835587b915bf9` |  | $45,955 | $0 | 0 |
| `0xdf08c8d0513188248d181354abec6288d8b8208d` |  | $39,948 | $0 | 0 |
| `0x2dbe391949ae51f9c48455de29f361d0a4ceaa0e` |  | $0 | $20,350 | 0 |
| `0xc2239d2c340954cffde26641d6e1c2466b286072` |  | $14,927 | $0 | 0 |
| `0xdef1c0ded9bec7f1a1670819833240f027b25eff` |  | $4,842 | $0 | 1229 |
| `0xe77076518a813616315eaaba6ca8e595e845eee9` |  | $999 | $952 | 7514 |

Of $610,514 that the owners' side paid in, $69,534 had reached the payer from other accounts within 50,400 blocks before: `0x0650d780292142835f6ac58dd8e2a336e87b4393` $68,610, `0x4f3a36c91c392781536348c03dfb8f6e265c277d` $924. That part counts as theirs in the shares above.

Not the owners', by the first count: `0x1367d4854424847a240ce666c576be2294dae099` $902,063, `0x013cca36de0cf05c8954f30cedf5ba53d2839300` $87,884, `0xb3857de7a40b5843f454de1a00a835587b915bf9` $45,955, `0xdf08c8d0513188248d181354abec6288d8b8208d` $39,948, `0xc2239d2c340954cffde26641d6e1c2466b286072` $14,927, `mint` $1,665.

## 0xbea386a75d217bb0238247d33a05a912e6891d47

Holds $2,739,050 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x09a77443ac147fdb8ee757af851fa01c67def29b.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $3,515,215 | $1,124,021 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $2,309,229 | 1035 |
| `0x09868b412f04caf5e9640b4f19776d777056f712` |  | $532,594 | $1,416,327 | 0 |
| `0x88f9bf241cbca29bc09826419af3a0a1d2fc6db1` |  | $1,800,009 | $0 | 0 |
| `0x5bb7ab5e186efaaba77fbbf2e22e1152b7e7e5e0` |  | $1,364,754 | $0 | 0 |
| `0xe7df13b8e3d6740fe17cbe928c7334243d86c92f` |  | $542,414 | $532,472 | 2400 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $531,284 | $530,474 | 2400 |
| `0x8fa23a035549b64193c979e697a7a0961027faab` |  | $0 | $601,362 | 0 |
| `0x367b865b893a91474290d7c1f7564c4db4c30266` |  | $461,847 | $0 | 0 |
| `0x952e24bdd0602133cdb10dfb1ed8636dd230ecaa` |  | $307,897 | $0 | 0 |
| `0x7fd0049a65dbe412fb8b24bc592d313ac1bee481` |  | $222,108 | $0 | 0 |
| `0xe2e7a17dff93280dec073c995595155283e3c372` |  | $59,941 | $149,852 | 163 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $149,852 | $0 | 0 |
| `0xaee21ec9ecb38ceb6bff31aaf1f9faf63a9bf1ef` |  | $0 | $115,461 | 0 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $770 | $766 | 2497 |

Gave an owner most of its ETH: `0xa35b3c55626188015ac79f396d0b593947231976` to `0x8021cc1a86e56a1876975f71c635ca2631416ed9` (19 of its 19 runs); `0xb658a2e03ffd8e19285d1dee45c648214426c684` to `0xabf7386b657ebf5f738b1560eaef34182fa017af` (1 of its 1 runs).

Not the owners', by the first count: `0x88f9bf241cbca29bc09826419af3a0a1d2fc6db1` $1,800,009, `0x5bb7ab5e186efaaba77fbbf2e22e1152b7e7e5e0` $1,364,754, `0x367b865b893a91474290d7c1f7564c4db4c30266` $461,847, `0x952e24bdd0602133cdb10dfb1ed8636dd230ecaa` $307,897, `0x7fd0049a65dbe412fb8b24bc592d313ac1bee481` $222,108, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $149,852, `0x09868b412f04caf5e9640b4f19776d777056f712` $39,959.

## 0xbec9fd267d4f6461b4403cdd83f1ea1e08bc4dd6

Holds $2,116,504 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x5ad4ac94bc8e4e1b80ae74db25727900fe68e87d` | owner side | $2,116,505 | $0 | 0 |

Gave an owner most of its ETH: `0x5ad4ac94bc8e4e1b80ae74db25727900fe68e87d` to `0x583aa8f5ca67b14e605ba239d468a8d2ce375a6a` (1 of its 1 runs).

Not the owners', by the first count: none.

## 0xc0f19dd26c2d00cf9113f5d0dba8d08c5972ef08

Holds $2,528,512 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1324d9ca99b5afff6e8ceb4083ef744b3b6f4161` |  | $2,888,419 | $0 | 44 |
| `0xff035dd39b5716d163c641ce153a80f296b0be08` |  | $0 | $399,896 | 100 |
| `0xfa14e39bb68894e768baa1597408a759d9908b35` |  | $14,996 | $0 | 100 |
| `0xcd0b67a61e5e8f4616c19e421e929813b6d947df` |  | $12,997 | $0 | 0 |
| `0x1c5857b5e0b7f54c2ed2c4006e9e58cfd198c6f7` |  | $10,997 | $0 | 0 |

Not the owners', by the first count: `0x1324d9ca99b5afff6e8ceb4083ef744b3b6f4161` $2,888,419, `0xfa14e39bb68894e768baa1597408a759d9908b35` $14,996, `0xcd0b67a61e5e8f4616c19e421e929813b6d947df` $12,997, `0x1c5857b5e0b7f54c2ed2c4006e9e58cfd198c6f7` $10,997.

## 0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2

Holds $3,605,217 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe263d510e99a1777a803bbafa9c9a9ab04ce1045, 0x0dcc41bcc9b201f579b792f91ac9b6cbe2ab095d, 0xc5ad97cf6c54331befaed9da74b05a0223dace50, 0x9fc96fdbe6d753f0da07f7c2e3c8b807e1460d18, 0x65b4b2728b010c14f08c0047a96ebb9e143a1dc2, 0xbaa80e00fe979660be08f5b18c8d18879238f162.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9` |  | $109,577,626 | $34,181 | 100 |
| `0x4a95a67de2229fa6e4dabd9724497e5ceb1d530b` | owner side | $2 | $57,952,738 | 100 |
| `0x98f06d16ecc6bd56aa6b06929bb5cf94c0d0cff2` |  | $0 | $30,497,863 | 0 |
| `0xc88a741b63ee39f765b8fc586c6f219e2496080e` | owner side | $0 | $15,311,488 | 100 |
| `0x61b9d3646140c74fb6d85002d48b019aa7174c5c` |  | $6,210,322 | $0 | 0 |
| `0x18c04b30c3bc7f49b9cb7483da349d757b50b54a` |  | $0 | $3,199,171 | 0 |
| `0x3416cf6c708da44db2624d63ea0aaef7113527c6` |  | $1,324,692 | $1,573,441 | 22142 |
| `0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5` | owner | $2,697,619 | $0 | 0 |
| `0x9fae64355879fe290a2a35430fdc42322f36c2db` |  | $1,966,111 | $0 | 0 |
| `0xc25b6a64124dfbe7ab003bdb58f75019aa8380e9` | owner side | $0 | $1,450,730 | 100 |
| `0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1` |  | $0 | $999,741 | 100 |
| `0xb5338fb24eb98d6df5553ec18b3f648985cb4950` |  | $0 | $849,780 | 0 |
| `0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4` | owner | $0 | $819,788 | 0 |
| `0x47b34bc8776406d2919b9d15bd0dfa2e700106d6` |  | $0 | $791,645 | 0 |
| `0x922c7f45447883a27f0b5b59f87dc0aca70f68bc` |  | $0 | $765,177 | 1345 |
| `0x518bc2278eb01da73be15afca682713a894b4b35` |  | $0 | $737,934 | 127 |
| `0x18a636b150951bb857e2fc8c962addd518af7b18` |  | $0 | $631,297 | 0 |
| `0x31963a66956bc373a7c3ae02562a0199588ba05f` |  | $0 | $499,870 | 0 |
| `0x8a89e0fe8bab1cb1c72e420d0610f566e3f22b36` |  | $0 | $449,883 | 45 |
| `0x95fc37a27a2f68e3a647cdc081f0a89bb47c3012` |  | $0 | $365,641 | 1909 |
| `0x27239549dd40e1d60f5b80b0c4196923745b1fd2` |  | $27,433 | $149,852 | 21416 |
| `0x599279b1fbd8195359bf428470a0bf012e88f485` |  | $0 | $149,961 | 0 |
| `0x001708c89f19d2d4f40b0ad1726f38e9f4f4c0f8` |  | $0 | $134,965 | 0 |
| `0x342e1367e3f3b312be92a499cc5a7c8e1db9bb71` |  | $0 | $116,625 | 0 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $90,233 | $12,008 | 21203 |
| `0x40bbde0ec6f177c4a67360d0f0969cfc464b0bb4` |  | $74,973 | $0 | 9787 |
| `0x58103938fe35a0c55985e73cd50831466551cd4d` |  | $0 | $70,681 | 0 |
| `0xd48918ed61986056a8677de96b57c6222fd7a32a` |  | $0 | $68,025 | 0 |
| `0x471dc83068fb3f3053f1dbf9e4fdb7211a56f3c7` |  | $0 | $62,938 | 0 |
| `0xf10b659d126d304cfc27961269d14c3fbc8d55f4` |  | $0 | $62,938 | 0 |

Of $2,698,365 that the owners' side paid in, $2,297,723 had reached the payer from other accounts within 50,400 blocks before: `0xa2af528689e9df84ea482fbb1ab7685a9cf1e9f9` $1,695,318, `0xf43266f8a5cca54fdf645c1e5c9da46aa7740e66` $499,505, `0x18c04b30c3bc7f49b9cb7483da349d757b50b54a` $99,901, `0x61b9d3646140c74fb6d85002d48b019aa7174c5c` $2,999. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4` to `0x0038474270eb625be89ab5896b3b3f61f88a0248` (12 of its 12 runs); `0xc88a741b63ee39f765b8fc586c6f219e2496080e` to `0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4` (1 of its 39 runs); `0x4a95a67de2229fa6e4dabd9724497e5ceb1d530b` to `0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4` (28 of its 39 runs); `0x7b7785abbfed1f47315b77d11b37159294c7c8d0` to `0xe287737059ea5487329ee77f50ed4d75dfbe1edc` (4 of its 4 runs); `0x025323474743070067f594e673870e23cbdd9f8b` to `0xe263d510e99a1777a803bbafa9c9a9ab04ce1045` (5 of its 5 runs); `0x6e9d3182020dd459d04828b32e327ed186944838` to `0x9fc96fdbe6d753f0da07f7c2e3c8b807e1460d18` (2 of its 24 runs).

Not the owners', by the first count: `0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9` $109,543,445, `0x61b9d3646140c74fb6d85002d48b019aa7174c5c` $6,210,322, `0x9fae64355879fe290a2a35430fdc42322f36c2db` $1,966,111.

## 0xc3b19c96a97261dab64755f002580cd184789fd3

Holds $2,382,222 in priced tokens. Owners' share: 42.8%, 42.8%, 42.8%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb33d14bae7396cc9f6a0f54a9df9b86b4b2b95ea` | owner side | $1,019,155 | $15 | 0 |
| `0x3fce5dc21af8a1f4f0ce032745769e0d6f8848d4` |  | $1,009,000 | $0 | 0 |
| `0x038d7e9f43bab9ecc4942fdf9736be9fa1f13407` |  | $354,082 | $0 | 0 |

Gave an owner most of its ETH: `0xb33d14bae7396cc9f6a0f54a9df9b86b4b2b95ea` to `0x041dd46bb6afe438d034cd1e5c0a557cc8e703d2` (2 of its 2 runs).

Not the owners', by the first count: `0x3fce5dc21af8a1f4f0ce032745769e0d6f8848d4` $1,009,000, `0x038d7e9f43bab9ecc4942fdf9736be9fa1f13407` $354,082.

## 0xd2930c5e03543b4a7dc06c48acb12245eb2edeac

Holds $4,156,599 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe72a0b45bbc48d9e10e9921ea1c6bd5cfa509f13.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf8191d98ae98d2f7abdfb63a9b0b812b93c873aa` |  | $257,396,291 | $0 | 0 |
| `0xac665a44d46194eb9826d6f93fb5cc93bc2654b4` |  | $489,560 | $104,316,595 | 100 |
| `0x9cc10439a3abb5e6cd0dabff4c6e0997211b2f3a` |  | $0 | $97,888,980 | 100 |
| `0x7c697d6cff279f3f9c2401d0ea2ac7e7ede0e2c3` |  | $6,097,199 | $90,416,795 | 100 |
| `0x65c4b6feda69f8f846c7fb1f5eaaacdeeabecea9` |  | $96,144,989 | $0 | 0 |
| `0x7c0db2791af5f7f71a125531b0902917ea0c2bc9` |  | $999,741 | $75,296,405 | 100 |
| `0xdbefb887662ca19cd485381f3386fe5f8537b910` |  | $0 | $42,812,542 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $19,836,259 | $375,982 | 0 |
| `0xdbf5e9c5206d0db70a90108bf936da60221dc080` |  | $19,047,160 | $0 | 0 |
| `0xce84449a8ebec019ac110a4b6662e55d0fd9f228` |  | $4,508,832 | $12,046,878 | 0 |
| `0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b` |  | $12,491,792 | $0 | 0 |
| `0xb53f105a3289946740748401b7c30725206300c6` |  | $11,091,824 | $0 | 100 |
| `0xa32c68d367690aa1e2d18a1e43a5f1a491ac604b` |  | $3,499,093 | $0 | 0 |
| `0xd6af7a68beb488d7781ccd721c355eeeb19fbec3` |  | $0 | $2,924,304 | 0 |
| `0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c` |  | $0 | $1,499,611 | 100 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $374,071 | $0 | 6492 |
| `0x27a955f97672fdbaffc0c0ebda1e724d033e4bde` |  | $0 | $249,935 | 23 |
| `0x119c3e043faa997140802827f7b33903f5070bd4` | owner | $119,177 | $94,569 | 0 |
| `0x55897893c19e4b0c52731a3b7c689ec417005ad6` |  | $40,931 | $0 | 100 |
| `0x03cd6fea7caca26618391ca9bf4236a27aabb522` | owner side | $0 | $39,990 | 100 |
| `0xb56b6a7c9f0ac07479dba9c4462c077cd4b362ee` |  | $0 | $9,434 | 0 |
| `0x78b510541b2ada66ddeca6a6040165f8e1c7de0a` |  | $0 | $3,860 | 0 |
| `0xf9ef386c1824438be5f7e0514c48d1ebe924d26b` |  | $0 | $3,552 | 0 |

Gave an owner most of its ETH: `0x03cd6fea7caca26618391ca9bf4236a27aabb522` to `0xc6b8888454be7e59649331a073e8a6fb4efb9c67` (3 of its 139 runs); `0x7fc6518e07cff5d91bebecb2a95f08dab0b436d9` to `0xc6b8888454be7e59649331a073e8a6fb4efb9c67` (136 of its 139 runs); `0xf825f87546424656444506bdde3ae5554e4be933` to `0x119c3e043faa997140802827f7b33903f5070bd4` (1 of its 5 runs); `0xa84fc46916a56378c132515473707e80cb48a0f2` to `0xe72a0b45bbc48d9e10e9921ea1c6bd5cfa509f13` (1 of its 4 runs).

Not the owners', by the first count: `0xf8191d98ae98d2f7abdfb63a9b0b812b93c873aa` $257,396,291, `0x65c4b6feda69f8f846c7fb1f5eaaacdeeabecea9` $96,144,989, `mint` $19,836,259, `0xdbf5e9c5206d0db70a90108bf936da60221dc080` $19,047,160, `0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b` $12,491,792, `0xb53f105a3289946740748401b7c30725206300c6` $11,091,824, `0xa32c68d367690aa1e2d18a1e43a5f1a491ac604b` $3,499,093, `0xac665a44d46194eb9826d6f93fb5cc93bc2654b4` $489,560.

## 0xd6d4bcde6c816f17889f1dd3000af0261b03a196

Holds $4,573,822 in priced tokens. Owners' share: 0.0%, 1.1%, 0.0%. Former owners: 0x160834291e67aa55f830062ca8a47186b5e319a9, 0xbe4d1979ff3531a15d86b3f1987bf0d4957f0890, 0x8d12f70cd7b700c4ca0c270f2d393db51a59d065, 0x3b08aa814bea604917418a9f0907e7fc430e742c, 0x784fb8e868f3279625474f7460a5b80259dc0707, 0x5c7842417fe6cee08070d0f180c873d1cd6dd631, 0x2adce547e92a49671acdee271407bfbe606b9784, 0xfdf1d42b810eb324348d237932c9fba46a3e5ac0, 0x690a5aca4e6c2f0c9880e582c2aa9913586e12bf, 0xd9c66fc2b01bb6d72e8884d2aa1e2dda2995ecd6, 0x04ebb8201bc767bd96932d33b12bd2eaa661e918.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa9466eabd096449d650d5aeb0dd3da6f52fd0b19` |  | $45,331,869 | $0 | 5321 |
| `0x94f98416ca0dc0310bcaeda0e16903e19307539f` |  | $0 | $29,611,384 | 100 |
| `0x6a01c16eb312b80535f4799e4bf7522b715aacff` |  | $0 | $19,994,460 | 0 |
| `0x7371da5ac817c05547da65a84eacd72d653027af` |  | $10,625,630 | $1,652,072 | 0 |
| `0x9e786e5e2ffe875cdeb3bdd34f932b9baed69423` |  | $157,934 | $6,575,046 | 0 |
| `0x58be00490d6a5d298d61f24226d2397983ee39a1` |  | $0 | $4,879,158 | 100 |
| `0x4c3b453652cc3dd5d004d594e216f44d7541ea61` |  | $805,183 | $3,973,818 | 100 |
| `0x3fcdcc5bc5178c81738c176613818d9d2c7f7e1a` |  | $35,252 | $2,595,809 | 0 |
| `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` |  | $2,419,373 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $1,749,550 | $0 | 100 |
| `0xf31437d664a387a16afff3678e90ed76fb68d741` |  | $1,441,251 | $0 | 0 |
| `0x5cc0289e417b61bdee8bad646699df85522fe7a9` |  | $1,249,676 | $0 | 100 |
| `0xa7cc8d3e64ea81670181b005a476d0ca46e4c1fc` |  | $1,058,021 | $0 | 0 |
| `0x256df8a0fa81e8ac14b4636f474a7a98ff08fe60` |  | $0 | $999,741 | 0 |
| `0xc7e8b36e0766d9b04c93de68a9d47dd11f260b45` |  | $0 | $937,927 | 9790 |
| `0x20017a30d3156d4005bda08c40acda0a6ae209b1` |  | $799,793 | $0 | 0 |
| `0x30e62744df9f5525e6dbdc475326f4500bb56682` |  | $749,806 | $0 | 0 |
| `0xa5ac2dbe15340ff2e12baf278d156f7aa2617e2c` |  | $0 | $749,258 | 0 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $699,819 | $0 | 0 |
| `0x71e33f70157eb5c2006cc3b09b5a98ccc4113b2b` |  | $656,940 | $0 | 0 |
| `0xfa453aec042a837e4aebbadab9d4e25b15fad69d` |  | $599,845 | $0 | 0 |
| `0xbcd5000f5c522856e710c5d274bb672b2f2eefbf` |  | $535,061 | $0 | 0 |
| `0x3971c3701c1c009c015433a33eda21b363ae069c` |  | $530,439 | $0 | 0 |
| `0x00ef5239e8d0625fbc965123dd795a5159180c3a` |  | $511,922 | $0 | 100 |
| `0x634aa9c188d169a2775c39c98b63bf3c273aa57b` |  | $499,870 | $0 | 0 |
| `0x0dc874fb5260bd8749e6e98fd95d161b7605774d` |  | $499,870 | $0 | 0 |
| `0xbf0b0299a16bcaae0e73648b9703376382f65d41` |  | $499,870 | $0 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $499,868 | $0 | 0 |
| `0x2d251ce51132e01f900f9af1feaf238cc25b2552` |  | $449,883 | $0 | 0 |
| `0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc` |  | $74,651 | $333,251 | 11293 |

Of $41,259 that the owners' side paid in, $14,996 had reached the payer from other accounts within 50,400 blocks before: `0x1d12d09793daf5eb834c8d29eb6a039c32b73813` $14,996. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x7ff9d98cf5f4456e31f1126e994f1fe09684c260` to `0x96481cb0fcd7673254ebccc42dce9b92da10ea04` (1 of its 7 runs); `0x005d64b3fedd6d53edf19142087d51c7ac6ba595` to `0x96481cb0fcd7673254ebccc42dce9b92da10ea04` (4 of its 7 runs); `0x24e8bb6a37774d8a0187e196beb29601ed5920bf` to `0x588c6eb6e68f3cb03243835c1c67864c84df85bd` (129 of its 370 runs); `0x2fb8f60abcf4c13010880dda29a65e8389700e3b` to `0x588c6eb6e68f3cb03243835c1c67864c84df85bd` (70 of its 370 runs); `0x914c52992c9dc247fda2bed5d4cf181c28325913` to `0x588c6eb6e68f3cb03243835c1c67864c84df85bd` (9 of its 370 runs); `0xfb2d3fe1c68734f78a8715ccd2bbd473d305bcca` to `0x588c6eb6e68f3cb03243835c1c67864c84df85bd` (11 of its 370 runs); `0xd425333dd22b049f143522e519a06462c633f37a` to `0x5c7842417fe6cee08070d0f180c873d1cd6dd631` (1 of its 1 runs); `0x063087cfa971cc237d7bf5810d7ce64adf894ff8` to `0x04ebb8201bc767bd96932d33b12bd2eaa661e918` (13 of its 51 runs); `0x577130ff269e2779e1f7932245665ef025d39752` to `0x04ebb8201bc767bd96932d33b12bd2eaa661e918` (11 of its 51 runs).

Not the owners', by the first count: `0x7371da5ac817c05547da65a84eacd72d653027af` $9,744,188, `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` $2,419,373, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $1,749,550, `0xf31437d664a387a16afff3678e90ed76fb68d741` $1,441,251, `0x5cc0289e417b61bdee8bad646699df85522fe7a9` $1,249,676, `0xa7cc8d3e64ea81670181b005a476d0ca46e4c1fc` $1,058,021, `0x20017a30d3156d4005bda08c40acda0a6ae209b1` $799,793, `0x30e62744df9f5525e6dbdc475326f4500bb56682` $749,806.

## 0xdcdcafe88b124f0129f80303526e1fae3411f639

Holds $2,567,371 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x8fca4ade3a517133ff23ca55cdaea29c78c990b8` |  | $6,956,779 | $0 | 0 |
| `0x83d33634f1cdebbb685e74de7816159337721cbc` |  | $0 | $1,758,962 | 0 |
| `0x35b8cd7ad73d1e61bd10e7feab14afccc79b798f` |  | $0 | $684,322 | 0 |
| `0x621cc553fd8c44bec688cdaeae614134c346efb6` |  | $31,328 | $549,465 | 100 |
| `0x9099c9b610d19405133547f2c84525d4c8dd2bc9` |  | $0 | $404,397 | 0 |
| `0x8eff8ff863c1a54ec6697b7ad98fe30aa344bd5e` |  | $0 | $299,703 | 0 |
| `0xaab8a3a4380922962543c3d8d6edcf701c14d15b` |  | $0 | $230,661 | 0 |
| `0x840f87242c0eeb3fc885be6b0d978dedad130c03` |  | $0 | $228,158 | 0 |
| `0x1e9ff6aa0ccb8b3b32e5803138bb1254aa324a48` |  | $0 | $141,359 | 0 |
| `0x1bcc356d9d00486e7beb863c6b58d319dd45c6ee` |  | $10 | $109,901 | 100 |
| `0x821a47ff20019926774cfb7553841fbc73e9c9f1` |  | $0 | $7,523 | 0 |
| `0xebf1db1e10932a0f44cfd484f4f389478d6eb6d9` |  | $0 | $6,295 | 0 |

Not the owners', by the first count: `0x8fca4ade3a517133ff23ca55cdaea29c78c990b8` $6,956,779.

## 0xe457e79f8b9050d8ad346d79fac7ef502d54fa98

Holds $2,410,377 in priced tokens. Owners' share: 43.9%, 43.6%, 43.3%. Former owners: 0x0b7b588c7cd436771aa9547951b8cf9befca101b.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xfefea9427bef554cc572bc4e887a0b9642fd8f4e` |  | $2,142,482 | $1,456,920 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $1,363,871 | $1,363,871 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $1,345,408 | $1,338,947 | 2400 |
| `0x7c5370624ec28eaaf6683eea975c0995c774c92e` |  | $1,388,276 | $1,120,551 | 0 |
| `0x0b7b588c7cd436771aa9547951b8cf9befca101b` | former owner | $1,791,577 | $0 | 0 |
| `0x91493996b3df5b8876d8dc9fee46a7bfb5436ac3` |  | $464,447 | $231,283 | 0 |
| `0xad5ed62d2d597235653984260cdcbb6821340a95` | owner | $386,975 | $153,949 | 0 |
| `0x406bd9a279a349c0ef13b8427a65f6cf63e47d85` |  | $29 | $301,324 | 0 |
| `0xb02d145f158e9a40b649b8d80033368c538281c9` |  | $15 | $298,394 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $99,618 | $187,194 | 16165 |
| `0x919c65eec2e820fa45f2fad5cd5b98ac007b14f5` |  | $30,459 | $140,624 | 0 |
| `0x6db609e8670af9abdd0fe18ba7b9a81424dbd066` |  | $88,373 | $0 | 0 |
| `0xb4b5bd6a972ac27f306df2f0a20d7010308b8085` |  | $65 | $81,593 | 0 |
| `0xf86fd8a091ab51c70807efff8e86631d6d73f274` | owner | $0 | $76,990 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $25,079 | $24,949 | 2400 |
| `0x707357b2a4562df5c7a10f4eb588348eb2f34a0e` | owner | $11,878 | $23,519 | 0 |
| `0x1f755e5fcf93ad7cb3f5a02b90de51046e93cc3c` |  | $0 | $29,992 | 0 |
| `0xbb40d4088cbad8454f984aed1c0e5703102fe593` |  | $22,749 | $0 | 0 |
| `0x3e03268b71a1836e5fe317bb1123e143fb941608` |  | $14,163 | $0 | 0 |
| `0x7f6f99000b6af617da29d0d18b952dacb5374adf` |  | $13,393 | $0 | 0 |
| `0xf7d588d3c55b4f1ffeb659c77b4c70e3e1795378` |  | $12,628 | $0 | 0 |
| `0x1598f79994343cd3168f0038de6a70185d06a3ff` |  | $12,451 | $0 | 100 |
| `0x22e657074d21b727021572fe3c9e507dfca755e6` |  | $6,733 | $0 | 0 |
| `0x78286bbad6b412ff4404d929b9abcaa7bc52efff` |  | $4,318 | $0 | 0 |
| `0x32e202b5212f0b3df501da682e8c163ed67c1e70` |  | $3,966 | $0 | 0 |
| `0x45ec2e6741a6790d7f5b3a8e69fcb16128d99113` |  | $3,747 | $0 | 0 |
| `0x5de20ff655c68cedd2e6ee0a8269cd1d45338037` |  | $1,985 | $0 | 0 |
| `0x4827b42264efc1686f6e87bb8c63c5a7e0673a20` |  | $1,330 | $0 | 0 |
| `0x0832871f097e4bac12326c268114004aeb055969` |  | $1,315 | $0 | 0 |
| `0x86cfe5b9d71a61eb489fb323d8b839d89983fb37` |  | $1,091 | $0 | 0 |

Of $2,190,383 that the owners' side paid in, $220,947 had reached the payer from other accounts within 50,400 blocks before: `0x919c65eec2e820fa45f2fad5cd5b98ac007b14f5` $217,298, `0x0832871f097e4bac12326c268114004aeb055969` $3,649. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x4ff25ae1b4bf1cee786d5458b43f116d3203d374` to `0xf86fd8a091ab51c70807efff8e86631d6d73f274` (3 of its 13 runs).

Not the owners', by the first count: `0x7c5370624ec28eaaf6683eea975c0995c774c92e` $1,109,442, `0xfefea9427bef554cc572bc4e887a0b9642fd8f4e` $685,562, `0x91493996b3df5b8876d8dc9fee46a7bfb5436ac3` $287,586, `0x6db609e8670af9abdd0fe18ba7b9a81424dbd066` $88,373, `0xbb40d4088cbad8454f984aed1c0e5703102fe593` $22,749, `0x919c65eec2e820fa45f2fad5cd5b98ac007b14f5` $15,318, `0x3e03268b71a1836e5fe317bb1123e143fb941608` $14,163, `0x7f6f99000b6af617da29d0d18b952dacb5374adf` $13,393.

