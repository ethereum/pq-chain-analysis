# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0xde56f2d0485b3643c91c13e09e37e764ecd93d50

Holds $9,998,949 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x010f9534964929fa82160ea6782da44df961ec7b` |  | $19,996,358 | $9,997,410 | 0 |

Not the owners', by the first count: `0x010f9534964929fa82160ea6782da44df961ec7b` $9,998,949.

## 0x5d0d7b0c688ba21da7c2a37ef284963dfc07debd

Holds $9,990,100 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9b063a42d10a48f528e1591e3750c52219ee2ab8` |  | $4,995,050 | $0 | 0 |
| `0xaaf402fe3e811ac590d1b28130303af9c8cf4e58` |  | $2,997,030 | $0 | 0 |
| `0x1ca974a57c98cc5d15d91aa85594f56670b9ef65` |  | $1,343,963 | $0 | 0 |
| `0x198cb64bbc8103cb81a6defe173e6ec91593e091` |  | $654,057 | $0 | 0 |

Not the owners', by the first count: `0x9b063a42d10a48f528e1591e3750c52219ee2ab8` $4,995,050, `0xaaf402fe3e811ac590d1b28130303af9c8cf4e58` $2,997,030, `0x1ca974a57c98cc5d15d91aa85594f56670b9ef65` $1,343,963, `0x198cb64bbc8103cb81a6defe173e6ec91593e091` $654,057.

## 0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9

Holds $11,992,226 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xd2facf6bdd096f0a23a260eb9cc83c96a722df70.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2` |  | $34,181 | $109,620,151 | 100 |
| `0x78605df79524164911c144801f41e9811b7db73d` |  | $78,410,023 | $0 | 100 |
| `0x34cafa03d9750124102059ee35619a9c5d5af7df` |  | $53,819,759 | $3,078,972 | 100 |
| `0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8` | owner | $16 | $11,753,052 | 0 |
| `0x61ca90679ebf73f592115b5d3ca21532059cb3fc` |  | $9,997,410 | $0 | 0 |
| `0x164cf077d3004bc1f26e7a46ad8fa54df4449e3f` |  | $9,997,410 | $0 | 100 |
| `0x2f44bd2a54ac3fb20cd7783cf94334069641dac9` |  | $637,652 | $5,551,407 | 100 |
| `0x3addba5d30cfb3b36349ed060f1cab138cd0d516` |  | $0 | $4,583,073 | 0 |
| `0xffb94c81d9a283ab4373ab4ba3534dc4fb8d1295` |  | $1,768,759 | $1,793,769 | 4857 |
| `0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1` |  | $0 | $3,501,808 | 100 |
| `0x18c04b30c3bc7f49b9cb7483da349d757b50b54a` |  | $0 | $1,868,322 | 0 |
| `0x61af7a48b0eea8481e5a055a35f829d0e8505fe3` | owner | $366,646 | $549,969 | 0 |
| `0xe3b17c4c5c473a1c7bf0bf5edd810b6283eed9dc` |  | $0 | $256,652 | 0 |
| `0x432abccb04ddd86db9aa91fa3e03fb566270c9ff` |  | $0 | $230,923 | 100 |
| `0x00354d59e829fb79e2ff7d8a022553728520cb6a` |  | $0 | $136,515 | 100 |
| `0x4cf648b83dd6eb315cbdf3d828ce6ee72b3edc8f` |  | $0 | $80,104 | 100 |
| `0xcc401649651a98ad9aede0146b89fa567c98bbb3` | owner side | $0 | $34,917 | 0 |

Gave an owner most of its ETH: `0x4a95a67de2229fa6e4dabd9724497e5ceb1d530b` to `0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4` (5 of its 8 runs); `0xcc401649651a98ad9aede0146b89fa567c98bbb3` to `0x721ab4894c6c869b35276c2be101e660d052c1f4` (80 of its 80 runs); `0xa2af528689e9df84ea482fbb1ab7685a9cf1e9f9` to `0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8` (11 of its 63 runs); `0x78605df79524164911c144801f41e9811b7db73d` to `0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8` (9 of its 63 runs); `0xeb835bab287b92160d700a47f987b1c670aa4a8a` to `0x915dc866e2e5e64f912a5ac1d40e3be4597f172a` (35 of its 35 runs); `0x511e67f5a29f97014d6ef296cb027db69b3695a6` to `0x61af7a48b0eea8481e5a055a35f829d0e8505fe3` (3 of its 30 runs); `0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8` to `0x61af7a48b0eea8481e5a055a35f829d0e8505fe3` (4 of its 30 runs).

Not the owners', by the first count: `0x78605df79524164911c144801f41e9811b7db73d` $78,410,023, `0x34cafa03d9750124102059ee35619a9c5d5af7df` $50,740,787, `0x61ca90679ebf73f592115b5d3ca21532059cb3fc` $9,997,410, `0x164cf077d3004bc1f26e7a46ad8fa54df4449e3f` $9,997,410.

## 0xf719b46c9ca0f5e6eb51f07a980cc67939a1e3bd

Holds $9,889,911 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe7523291bf8d36837f567c557e4a5b6ca08167ae.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa690c0600ce16c72cd0d7821d13a89bd43f70894` |  | $9,290,074 | $9,289,078 | 0 |
| `0xb85edeb83a7762427354d48281b67cac95f87f22` |  | $9,828,847 | $4,999 | 0 |
| minted or burned |  | $3,358,025 | $1,599,447 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $1,600,809 | $2,009,479 | 2400 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $0 | $1,285,734 | 2400 |
| `0x4fd412facae20741fbb62e6ac9c8ba9810c983a2` |  | $799 | $899 | 0 |

Not the owners', by the first count: `0xb85edeb83a7762427354d48281b67cac95f87f22` $9,823,848, `0xa690c0600ce16c72cd0d7821d13a89bd43f70894` $62,833.

## 0xcf79f9062371dc53fc0350535d15112476cccdc6

Holds $9,590,594 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xe95a325dbce0a16385b5c4a781167b293b2a41a2` |  | $9,590,594 | $0 | 0 |

Not the owners', by the first count: `0xe95a325dbce0a16385b5c4a781167b293b2a41a2` $9,590,594.

## 0x9c5dde64a139996be792f317de972a43ea6cbcff

Holds $9,501,384 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9094ec2aaf3738feca53257fc0fec7ed48ea5e74` |  | $9,501,384 | $0 | 0 |

Not the owners', by the first count: `0x9094ec2aaf3738feca53257fc0fec7ed48ea5e74` $9,501,384.

## 0x483413cccd796deddee88e4d3e202425d5e891c6

Holds $9,461,390 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x23cd5b6f1a831bbe189f361c6f41e24d997e6eca.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $20,528,840 | $0 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $0 | $9,998,073 | 170 |
| `0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3` |  | $0 | $9,228,941 | 15134 |
| `0xbe8e3e3618f7474f8cb1d074a26affef007e98fb` |  | $8,518,240 | $0 | 1068 |
| `0x180ac0e82447dfe08f2e5f6a0fccbb75316958ee` |  | $0 | $1,414,713 | 100 |
| `0x5055e390b2e9fba6fc7f597610988e9174cce6e8` |  | $1,100,230 | $0 | 45 |
| `0x585d81088d702cfceafe776c6f6a856333b02dcc` |  | $0 | $34,195 | 0 |
| `0x2d082bad5a79460ee7bb860d489d192b9c18d3d0` |  | $0 | $9,998 | 0 |

Gave an owner most of its ETH: `0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a` to `0x1e1dd0a24f190f5d74677903518a9fdcb505ed0e` (1 of its 1 runs); `0x0a297cce576b3d602ef69b57e98041964172386a` to `0x1960a76fd16e631330f3c922246c54deb5b14c7e` (2 of its 3 runs).

Not the owners', by the first count: `mint` $9,998,073, `0xbe8e3e3618f7474f8cb1d074a26affef007e98fb` $8,518,240, `0x5055e390b2e9fba6fc7f597610988e9174cce6e8` $385,460.

## 0xb34ec8ad5cd4c63c5038f786447a60b8b6bf5d1d

Holds $9,286,318 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x444934d15f3651c95d9502a517bb6e48846015d9, 0x98bd40598a29e3acb08f337bafa04671e9b3bcf0.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1255aea36509a1f1463310dc2c939e021c5c5a4b` |  | $4,998,239 | $4,995,050 | 0 |
| `0x75b345aaaf2ea21f89a554900e63b4905277bb1a` |  | $9,924,523 | $0 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $3,170,406 | $0 | 0 |
| `0xd4f72de6199fc2c40bdcbede296691441c405ab4` |  | $0 | $2,797,230 | 0 |
| `0x8f638e3181dfce70b19c777ea999388d79b79539` |  | $0 | $2,297,943 | 0 |
| `0x2b07a53fef65ba223e97e798109631f1026213b5` |  | $1,283,360 | $0 | 0 |

Gave an owner most of its ETH: `0x5f7c23bf7d25c7241176130b31afbd37976d878f` to `0x444934d15f3651c95d9502a517bb6e48846015d9` (2 of its 2 runs).

Not the owners', by the first count: `0x75b345aaaf2ea21f89a554900e63b4905277bb1a` $9,924,523, `0x18e296053cbdf986196903e889b7dca7a73882f6` $3,170,406, `0x2b07a53fef65ba223e97e798109631f1026213b5` $1,283,360, `0x1255aea36509a1f1463310dc2c939e021c5c5a4b` $3,189.

## 0xd058cb880a586a705e5d4140581a4d97a870e960

Holds $9,221,861 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $16,244,538 | $13,593,781 | 0 |
| `0x993a41fdc27065801515916d6c42322f6183d5e7` |  | $11,096,030 | $0 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $5,681,108 | $5,396,838 | 2400 |
| `0xf0d4c12a5768d806021f80a262b4d39d26c58b8d` |  | $3,998,509 | $3,999,632 | 14642 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $2,185,201 | $1,998,020 | 2400 |
| `0x018008bfb33d285247a21d44e50697654f754e63` |  | $2,000,522 | $2,000,489 | 2400 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $3,957,584 | $0 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $3,957,584 | 2972 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $3,957,321 | $0 | 0 |
| `0x83f20f44975d03b1b09e64809b757c47f942beea` |  | $0 | $3,700,931 | 10925 |
| `0x0a59649758aa4d66e25f08dd01271e891fe52199` |  | $0 | $1,699,560 | 3420 |
| `0x32694ac5282288429dee60fb01c0afcb39ed1061` |  | $0 | $1,189,692 | 0 |
| `0xadc0a53095a0af87f3aa29fe0715b5c28016364e` |  | $0 | $950,347 | 11318 |
| `0x220b7b0e5f9e8080a2dfc865dd08accef2d69073` | owner | $0 | $912,207 | 0 |
| `0x188d0e7a770b085e2c929d837c732b0bfc9caaef` |  | $100 | $499,970 | 0 |

Gave an owner most of its ETH: `0x2dace5067263888fd7eda8edafb9d9a5f256e2b3` to `0xb3aab0c270a913379bdd9c6a11bc4126e9b30c0c` (37 of its 37 runs).

Not the owners', by the first count: `0x993a41fdc27065801515916d6c42322f6183d5e7` $11,096,030.

## 0x3557bd3d422300198719710cc3f00194e1c20a46

Holds $10,135,331 in priced tokens. Owners' share: 5.1%, 4.5%, 0.0%. Former owners: 0x7cb5e97fbcddf3e4218a59339beee65e5f886c76, 0xb7c7124c1edf51378994f877d2a17ecd6b7901a3, 0x9edaeaa0ccacb4313c8761b8d00750028f9c487d, 0x1826565611d62ac1822ec98d59611d6b8eb7ac70.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x55d31f68975e446a40a2d02ffa4b0e1bfb233c2f` |  | $3,347,981 | $2,688,219 | 9079 |
| `0x00738c1d1ea10b2524e2e974c5f72e8ea06e3a3d` |  | $5,217,878 | $0 | 100 |
| `0x74c3ca9431c009dc35587591dc90780078174f8a` |  | $3,722,415 | $0 | 9375 |
| `0xd3b1617c0fbec30ad3451f113fddc9380815e1a7` | owner side | $0 | $2,422,751 | 0 |
| `0x1826565611d62ac1822ec98d59611d6b8eb7ac70` | former owner | $1,207 | $2,281,090 | 0 |
| `0xa2550dd20ccdc16f24cc60cf89a8e8067ef675a2` |  | $1,692,023 | $0 | 0 |
| `0xcc734cebf6bd685e1d74ac6b09bf2fca867d7791` | owner | $1,356,956 | $0 | 0 |
| `0xbf1c2c17cc77e7dec3466b96f46f93c09f02ab07` |  | $1,252,878 | $0 | 16915 |
| `0x4a14347083b80e5216ca31350a2d21702ac3650d` |  | $1,130,022 | $0 | 19897 |
| `0xf5bce5077908a1b7370b9ae04adc565ebd643966` |  | $511,931 | $511,735 | 22845 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $549,855 | $438,029 | 16165 |
| `0x8d90113a1e286a5ab3e496fbd1853f265e5913c6` |  | $712,079 | $0 | 9355 |
| `0x292a6921efc261070a0d5c96911c102cbf1045e4` |  | $0 | $530,139 | 8649 |
| `0xf88506b0f1d30056b9e5580668d5875b9cd30f23` |  | $0 | $449,751 | 1612 |
| `0xfd6c2d2499b1331101726a8ac68ccc9da3fab54f` |  | $326,995 | $0 | 10734 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $235,744 | $0 | 21203 |
| `0xf2f400c138f9fb900576263af0bc7fcde2b1b8a8` |  | $0 | $229,772 | 16465 |
| `0x8d9934a7bdaca76a734da7bd65659aa2ad794703` |  | $0 | $137,298 | 0 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $113,831 | $0 | 0 |
| `0x6c0b942146f1518de0a461f5be6855c4d52346e8` |  | $0 | $109,838 | 0 |
| `0xf0d2f972c311b34afa51ad249f50797b1abb7d17` |  | $0 | $109,838 | 0 |
| `0xc5b2f3e81c9b4fb643190a060fbc5653542505df` |  | $0 | $99,901 | 0 |
| `0x794d28ac31bcb136294761a556b68d2634094153` |  | $75,246 | $0 | 0 |
| `0x6cc5f688a315f3dc28a7781717a9a798a59fda7b` |  | $66,294 | $0 | 0 |
| `0xbce8c9393f6b93e73402ac55fe4b22dd786386df` |  | $0 | $35,408 | 0 |
| `0xf10ced223a6d86c863bb27f9fd3a40328877d7d1` |  | $0 | $35,408 | 0 |
| `0x118e8ab69833a683e540496e47438d26c508634c` |  | $0 | $34,885 | 0 |
| `0xd6950a9d81b5f6fe51e3e91ac5cdf235555b649d` |  | $0 | $34,654 | 0 |
| `0x0d2237fd78538b7829be568aebf44b07d670b386` |  | $0 | $30,790 | 0 |
| `0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45` |  | $4,796 | $0 | 24497 |

Gave an owner most of its ETH: `0xd3b1617c0fbec30ad3451f113fddc9380815e1a7` to `0xbdd9171211b3eb8b45158fd76d909cf79e0f121b` (9 of its 52 runs); `0xc6c5dc218e535e0d6783aadb83dffeb232c17058` to `0xbdd9171211b3eb8b45158fd76d909cf79e0f121b` (1 of its 52 runs); `0xe6c085016c3c7eb4600daf4b4bf32df0a5b8cc4b` to `0xbdd9171211b3eb8b45158fd76d909cf79e0f121b` (38 of its 52 runs); `0xcc734cebf6bd685e1d74ac6b09bf2fca867d7791` to `0x1826565611d62ac1822ec98d59611d6b8eb7ac70` (6 of its 6 runs).

Not the owners', by the first count: `0x00738c1d1ea10b2524e2e974c5f72e8ea06e3a3d` $5,217,878, `0x74c3ca9431c009dc35587591dc90780078174f8a` $3,722,415, `0xa2550dd20ccdc16f24cc60cf89a8e8067ef675a2` $1,692,023, `0xbf1c2c17cc77e7dec3466b96f46f93c09f02ab07` $1,195,435, `0x4a14347083b80e5216ca31350a2d21702ac3650d` $1,130,022, `0x8d90113a1e286a5ab3e496fbd1853f265e5913c6` $609,243, `0xfd6c2d2499b1331101726a8ac68ccc9da3fab54f` $326,995, `0x5041ed759dd4afc3a72b8192c143f72f4724081a` $113,831.

## 0xc613aa485900ad69a2b53a6f24ee76ee64644976

Holds $8,620,798 in priced tokens. Owners' share: 99.7%, 99.7%, 99.7%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $11,806,320 | $10,046,927 | 0 |
| `0x9093d3194d887891994e79f35cd5c6872b085dab` | owner | $8,744,811 | $0 | 0 |
| `0xc0dfdb9e7a392c3dbbe7c6fbe8fbc1789c9fe05e` |  | $7,829,463 | $0 | 5567 |
| `0x78f897f0fe2d3b5690ebae7f19862deacedf10a7` |  | $4,799,674 | $0 | 2400 |
| `0x38fc1ba73b7ed289955a07d9f11a85b6e388064a` |  | $0 | $3,578,520 | 10778 |
| `0x92b10e02825986bac2375bdacafa3e89e3f612aa` |  | $3,558,516 | $0 | 8281 |
| `0xaa700e1ea7dadb5d426fab0b70f88013c2cd13bc` |  | $0 | $3,238,920 | 19748 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $3,210,701 | 1035 |
| `0x08c6f91e2b681faf5e17227f2a44c307b3c1364c` |  | $0 | $3,107,127 | 7487 |
| `0x2c25f6c25770ffec5959d34b94bf898865e5d6b1` |  | $3,106,810 | $0 | 19340 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $2,999,422 | $0 | 170 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $0 | $1,999,687 | 5686 |
| `0x9b1303ebf09bc51b7fac376c9e421e8daae63b82` |  | $0 | $1,999,615 | 19577 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $1,697,272 | $0 | 3124 |
| `0x4095f064b8d3c3548a3bebfd0bbfd04750e30077` |  | $8 | $979,735 | 15783 |
| `0x0d2df071207e18ca8638b4f04e98c53155ec2ce0` |  | $0 | $634,976 | 10778 |
| `0x23aff90ed3b3effcf78fb41ab001c525a6c32a01` |  | $633,851 | $0 | 8281 |
| `0x613dcf6a0af194705c165528472efc8570a975f9` |  | $0 | $504,447 | 19748 |
| `0x0c258a011da68c2be7d48316a9ba06a28a2af6c3` |  | $0 | $497,380 | 130 |
| `0xcac67b81cfb1c3f9afe27f1bd7300f459eca93f8` |  | $0 | $256,807 | 19755 |
| `0x67f269ef9348b0cd140bf6aafcab6f5d89680e5d` |  | $0 | $81,919 | 23 |
| `0x9d03bb2092270648d7480049d0e58d2fcf0e5123` |  | $36,335 | $0 | 1352 |
| `0x5659a5dfcfd0a041677227cef96bc2365870b70e` |  | $16,000 | $0 | 0 |
| `0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5` |  | $2,304 | $0 | 680 |
| `0x6db24ee656843e3fe03eb8762a54d86186ba6b64` |  | $2,269 | $0 | 141 |
| `0x8c3d05e1d52bc60064268970e22b4e5030703bc5` |  | $1,424 | $0 | 100 |

Not the owners', by the first count: `0x5659a5dfcfd0a041677227cef96bc2365870b70e` $16,000, `0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5` $2,304, `0x6db24ee656843e3fe03eb8762a54d86186ba6b64` $2,269, `0x8c3d05e1d52bc60064268970e22b4e5030703bc5` $1,424.

## 0x6a4a68dd6dd82b892513ca6410119cd94a9f1267

Holds $8,493,000 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1dfc6bec8499fcb5e3151c7c6d27feb9d7eae1d4` |  | $7,494,323 | $0 | 209 |
| `0x3b98b9e9cb75c1cb1729aab8f09ced2936505e4f` |  | $7,180,986 | $0 | 0 |
| `0xa8f28fdd2dee7247d0199641f09a7ab0b99116cb` |  | $0 | $4,398,759 | 0 |
| `0x6cd3e2acc5196b4f0ab77c4bfbeba8141c6a66ba` | owner side | $0 | $3,997,602 | 100 |
| `0xde1c31ef18a36e44125c641063544ed5d44bfe78` |  | $2,823,190 | $0 | 0 |
| `0xa988b4df7072cb6a832a4e175dad426ff270c141` |  | $0 | $499,505 | 0 |
| `0xe3297cdeff6d2884e4777d4736d789ed954c1e86` |  | $0 | $199,802 | 0 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $153,322 | $0 | 209 |
| `0xb772fd70ea293335e5095597083e7da79e22ada7` |  | $121,610 | $0 | 0 |
| `0x13d0af275fbfc207799d0495c3d7851c3097cb98` |  | $0 | $99,901 | 0 |
| `0x1cd3c53f64f15c20d8751343e81133f9cc4a1153` |  | $0 | $99,901 | 0 |
| `0x6781b0098e3238caeede00647c9b69dd98a86a83` |  | $15,000 | $0 | 0 |

Gave an owner most of its ETH: `0x2e68ef7f054569e8d4e36cd4d855361eb483417d` to `0x8c5d73675d952d85cf70179533155373c254dbac` (2 of its 2 runs).

Not the owners', by the first count: `0x1dfc6bec8499fcb5e3151c7c6d27feb9d7eae1d4` $7,494,323, `0x3b98b9e9cb75c1cb1729aab8f09ced2936505e4f` $7,180,986, `0xde1c31ef18a36e44125c641063544ed5d44bfe78` $2,823,190, `0xce43851485f437005ef3c1821e250c4d3c53b946` $153,322, `0xb772fd70ea293335e5095597083e7da79e22ada7` $121,610, `0x6781b0098e3238caeede00647c9b69dd98a86a83` $15,000.

## 0x2b29552efae7a23c12d5d2b41044701a2297a9a4

Holds $8,155,197 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x5bac1322488442668c55fa03861b6e67b87e5553` |  | $8,162,895 | $0 | 0 |
| `0xdcdeda016e2b4d3b866652ed8af6f3a52c362ad8` | owner | $0 | $7,697 | 0 |

Gave an owner most of its ETH: `0xdcdeda016e2b4d3b866652ed8af6f3a52c362ad8` to `0x6ec148cd960651984dd74e2dc7c30de53fa3a380` (2 of its 2 runs).

Not the owners', by the first count: `0x5bac1322488442668c55fa03861b6e67b87e5553` $8,162,895.

## 0x45dba95c809e2a1fde5c44f5ae6f81593459a621

Holds $12,145,932 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x8baccca3e83843555867b3865d7689d099406567` |  | $13,410,314 | $0 | 100 |
| `0x45f1165d1941fba5c7be56834dbe80c0e5debc87` |  | $0 | $999,751 | 0 |
| `0x06229cada77fda43cfcf40825a59b03151037e75` |  | $0 | $126,967 | 0 |
| `0x7851790bdee1abd30e6ca9f7fd489eaa64070e9c` |  | $0 | $120,168 | 0 |
| `0x3c340f404bb8dad12db9a1bd0869153693076e00` |  | $0 | $17,495 | 0 |

Not the owners', by the first count: `0x8baccca3e83843555867b3865d7689d099406567` $13,410,314.

## 0xfb155533c76c877c6acc2c4b6d2341744f61b5f6

Holds $7,922,765 in priced tokens. Owners' share: 25.0%, 25.0%, 24.3%. Former owners: 0xf76f0cb00e978ed25c45c0aea2578899e755f848, 0x1452f1016291d0d6ade7a41e9644d79999939194, 0xf4bb1f9ae57cc08ccf534e3783f3114e2a8c5db5.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $25,615,837 | $17,603,125 | 0 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $4,764,068 | $4,741,361 | 2497 |
| `0x4095f064b8d3c3548a3bebfd0bbfd04750e30077` |  | $3,123,161 | $5,712,864 | 15783 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $7,451,112 | 3124 |
| `0x5e362eb2c0706bd1d134689ec75176018385430b` |  | $4,781,773 | $1,539,486 | 1159 |
| `0x93c4b944d05dfe6df7645a86cd2206016c51564d` |  | $3,204,805 | $3,108,274 | 2151 |
| `0xfd4a4922d1afe70000ce0ec6806454e78256504e` |  | $3,194,999 | $3,078,972 | 4904 |
| `0x9600a48ed0f931d0c422d574e3275a90d8b22745` |  | $3,123,119 | $3,074,295 | 45 |
| `0xbbfc8683c8fe8cf73777fede7ab9574935fea0a4` |  | $0 | $4,847,325 | 1107 |
| `0x095bfaca9f1c6f2b063cd67c6d6bfcd0c3aab7b4` |  | $4,798,405 | $0 | 1107 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $1,057,609 | $3,054,624 | 2400 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $3,962,699 | $0 | 0 |
| `0x268ea1cc674cdae200c4609e7b09d03dc618e663` |  | $0 | $3,280,728 | 1107 |
| `0x614cb9e9d13712781dfd15adc9f3dade60e4efab` |  | $0 | $3,145,342 | 1107 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $3,119,923 | $0 | 2400 |
| `0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8` |  | $0 | $3,078,972 | 2400 |
| `0x3face0004bc1003b9d0672e7b23134cb80115fb6` |  | $1,494,690 | $1,501,698 | 12868 |
| `0xd63070114470f685b75b74d60eec7c1113d33a3d` |  | $2,067,224 | $0 | 19340 |
| `0x98ccb155e86bb478d514a827d16f58c6912f9bdc` |  | $0 | $2,040,231 | 11964 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $1,011,432 | $999,010 | 2400 |
| `0x223d456e7e13da361c5794581593621d88fcb7d5` |  | $0 | $1,999,482 | 0 |
| `0xe39eed9a454c4918f8d0682062777cb251cd513f` |  | $0 | $1,636,431 | 1107 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $1,616,457 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $1,579,665 | $0 | 0 |
| `0x78fc2c2ed1a4cdb5402365934ae5648adad094d0` |  | $1,545,644 | $0 | 19340 |
| `0xc271d0115ee39a1841d54611c357eb2d1289a112` |  | $0 | $1,542,765 | 0 |
| `0xdf2ca7fcc8e4d8d2c70d4e2abd45a59569aaa9f7` |  | $1,532,148 | $0 | 0 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $692,769 | $692,769 | 24294 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $1,115,297 | $0 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $1,074,653 | $0 | 170 |

Gave an owner most of its ETH: `0xe8a1ba15a177ab23d11a708e031e05ab9e192e14` to `0x1452f1016291d0d6ade7a41e9644d79999939194` (5 of its 5 runs); `0x1452f1016291d0d6ade7a41e9644d79999939194` to `0xf4bb1f9ae57cc08ccf534e3783f3114e2a8c5db5` (3 of its 3 runs).

Not the owners', by the first count: `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $3,962,699, `0x28c6c06298d514db089934071355e5743bf21d60` $1,616,457, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $1,579,665, `0xdf2ca7fcc8e4d8d2c70d4e2abd45a59569aaa9f7` $1,532,148, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $1,115,297, `0x2ec7089e6e31250bff9811a1729c5c84d6792e2c` $1,007,268, `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` $694,304.

## 0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3

Holds $10,950,199 in priced tokens. Owners' share: 36.4%, 39.3%, 5.8%. Former owners: 0x78aeb53af53c019cd2c47f904cdc908256168804, 0x58b5daf5662425c1b8ab4be8b3a53e8a2374dbf1, 0x2bb718a3986c36c6e02d8d15cda4370820d08169, 0xb1a308e7f02798377b7acf685e997e3d774c5863.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3416cf6c708da44db2624d63ea0aaef7113527c6` |  | $273,798,860 | $273,394,862 | 22142 |
| `0xc36442b4a4522e871399cd717abdd847ab11fe88` |  | $227,164,819 | $192,328,525 | 24384 |
| `0xa21ed0af81d7cdaebd06d1150c166821cfcd64ff` |  | $153,156,553 | $180,751,586 | 22142 |
| `0x7858e59e0c01ea06df3af3d20ac7b0003275d4bf` |  | $118,861,202 | $118,008,348 | 22142 |
| `0x9febc984504356225405e26833608b17719c82ae` |  | $105,855,003 | $128,426,244 | 22142 |
| `0x92b3842c822810774ac077703a96e194ac9ddcd1` |  | $50,874,125 | $40,381,258 | 12875 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $83,324,822 | $2,349 | 21203 |
| `0x220bda5c8994804ac96ebe4df184d25e5c2196d4` |  | $0 | $81,399,060 | 21465 |
| `0x000000000004444c5dc75cb358380d2e3de08a90` |  | $16,478,476 | $25,191,582 | 24009 |
| `0x1111111254eeb25477b68fb85ed929f73a960582` |  | $15,321,483 | $15,454,915 | 22484 |
| `0x86b8eeb45b384219819b0c394b051148b021a875` |  | $30,229,229 | $0 | 100 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $7,903,037 | $15,758,602 | 5428 |
| `0xfb5edaeb742fc0fa8481abcd28afc9b269448cff` |  | $11,041,609 | $11,029,159 | 22772 |
| `0xc5af84701f98fa483ece78af83f11b6c38aca71d` |  | $0 | $19,511,120 | 22142 |
| `0x58e1566053b7d3e2d0da64d615614d765f913f1a` |  | $13,161,934 | $3,291,226 | 24331 |
| `0x9a0c8ff858d273f57072d714bca7411d717501d7` |  | $6,133,007 | $7,357,257 | 17883 |
| `0x27239549dd40e1d60f5b80b0c4196923745b1fd2` |  | $6,229,039 | $7,019,383 | 21416 |
| `0xe37e799d5077682fa0a244d46e5649f71457bd09` |  | $1,990,244 | $10,770,063 | 19638 |
| `0x6c6bc977e13df9b0de53b251522280bb72383700` |  | $5,282,576 | $5,195,165 | 22142 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $6,548,704 | $3,888,955 | 5686 |
| `0x564286362092d8e7936f0549571a803b203aaced` |  | $10,056,365 | $0 | 0 |
| `0x8d08a4cc146aafb7b9eb0f15761e6295d458e614` |  | $0 | $9,990,100 | 100 |
| `0xbeef02961503351625926ea9a11ae13b29f5c555` |  | $1,832,517 | $7,636,262 | 23 |
| `0x399740157391a9f1bf4e9921a8834f9bc8f2678e` |  | $9,425,021 | $0 | 7648 |
| `0x7bea39867e4169dbe237d55c8242a8f2fcdcc387` |  | $0 | $9,326,309 | 22142 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $4,495,545 | $4,504,049 | 2400 |
| minted or burned |  | $8,201,600 | $328,175 | 0 |
| `0x5e8c8a7243651db1384c0ddfdbe39761e8e7e51a` |  | $4,075,499 | $4,076,071 | 2400 |
| `0x708396f17127c42383e3b9014072679b2f60b82f` |  | $7,589,140 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $6,460,185 | $0 | 0 |

Gave an owner most of its ETH: `0xc7a9fcf277e52ab0dc1ce2a35ed6c6de508dfb35` to `0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e` (55 of its 55 runs); `0x68a17b587caf4f9329f0e372e3a78d23a46de6b5` to `0x58b5daf5662425c1b8ab4be8b3a53e8a2374dbf1` (7 of its 13 runs); `0x1a68aff0de80a9536b57d23d275b21d3b02238c2` to `0x2bb718a3986c36c6e02d8d15cda4370820d08169` (1 of its 280 runs); `0x9e73855f1690ae66b8f90c32b3e5f57e92383d2d` to `0xb1a308e7f02798377b7acf685e997e3d774c5863` (2 of its 7 runs).

Not the owners', by the first count: `0x86b8eeb45b384219819b0c394b051148b021a875` $30,229,229, `0xc36442b4a4522e871399cd717abdd847ab11fe88` $15,005,949, `0x564286362092d8e7936f0549571a803b203aaced` $10,056,365, `0x708396f17127c42383e3b9014072679b2f60b82f` $7,589,140, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $6,460,185, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $5,994,060, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $5,714,725, `0x28c6c06298d514db089934071355e5743bf21d60` $5,188,153.

## 0x044b48e46b0b7b8b639364cc90875a0f7d4537ec

Holds $7,812,640 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcb1bce1158b4e2fcc4d1fcbeecee97e257a58f4a` |  | $13,290,531 | $14,576,893 | 0 |
| minted or burned |  | $8,003,698 | $1,680,149 | 0 |
| `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` |  | $6,369,553 | $0 | 0 |
| `0xd37ee7e4f452c6638c96536e68090de8cbcdb583` |  | $0 | $6,368,550 | 1779 |
| `0xbcca60bb61934080951369a648fb03df4f96263c` |  | $1,679,488 | $1,625,242 | 1779 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $1,625,242 | $0 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $129,126 | $0 | 0 |

Gave an owner most of its ETH: `0x5187da47b3a6bbd5f7b8fa39cd681e3247f1ba5b` to `0x1682fee7f92c239fab966b57d7f8c423713477cf` (6 of its 6 runs).

Not the owners', by the first count: `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` $6,369,553, `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $1,625,242, `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $129,126.

## 0xd40f4bab07a1789c71157306bfa1aeed10f5e937

Holds $7,701,290 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x8211790fab369fed85fac1943c8244010cc3410a.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $7,697,430 | 1035 |
| minted or burned |  | $7,660,742 | $0 | 0 |
| `0xc56c476889e2d04a7277f059ce1ca4b4e4031908` |  | $6,157,953 | $0 | 0 |
| `0xfbd3e14bb4034b0544b64dfbd7499951b71ef660` |  | $1,539,486 | $0 | 0 |

Not the owners', by the first count: `0xc56c476889e2d04a7277f059ce1ca4b4e4031908` $6,157,953, `0xfbd3e14bb4034b0544b64dfbd7499951b71ef660` $1,539,486.

## 0x9d9820615298380d2f51b3f8c9abefb676da3263

Holds $7,670,394 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $42,431,366 | $14,640,419 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $7,661,365 | $15,311,038 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $22,971,387 | 2972 |
| `0xa991356d261fbaf194463af6df8f0464f8f1c742` |  | $10,394,407 | $9,997,410 | 1688 |
| `0xc83a0610523c4f8c964e23da02788ec754f95976` |  | $0 | $7,997,928 | 0 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $7,660,856 | $0 | 0 |
| `0xdd50c053c096cb04a3e3362e2b622529ec5f2e8a` |  | $2,570,563 | $2,749,199 | 680 |
| `0x8ee03eea321b87d7ee8e9e25220ab056afe3cd6a` |  | $5,198,783 | $0 | 100 |
| `0x57fe3697e87782ec82ef872f0d266cdf479ada66` |  | $4,998,705 | $0 | 100 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $4,998,705 | $0 | 209 |
| `0x95f00391cb5eebcd190eb58728b4ce23dbfa6ac1` |  | $2,460,751 | $2,460,751 | 45 |
| `0x4dece678ceceb27446b35c672dc7d61f30bad69e` |  | $2,405,495 | $2,396,479 | 45 |
| `0x7e3e117d5ec7cb84f4d0669b232c81a70af1fd3f` |  | $0 | $4,527,107 | 0 |
| `0x86f4d92b25bd0838f36ee1168296def9b904e1f9` |  | $4,234,344 | $0 | 100 |
| `0x90455bd11ce8a67c57d467e634dc142b8e4105aa` |  | $1,959,290 | $1,995,678 | 23635 |
| `0x00000688768803bbd44095770895ad27ad6b0d95` |  | $1,858,716 | $1,861,325 | 519 |
| `0xded5f427562bc5d0b77fb820179b5cc6fd76141a` |  | $2,650,461 | $0 | 100 |
| `0xdf596281875feb7837351c70d11f2338c7e45435` |  | $0 | $2,498,103 | 0 |
| `0x989aeb4d175e16225e39e87d0d97a3360524ad80` |  | $0 | $2,460,751 | 13397 |
| `0xf403c135812408bfbe8713b5a23a04b3d48aae31` |  | $2,460,751 | $0 | 14398 |
| `0x28ef7f3b0c1a434245ea6177b6beca5fabc1aec0` |  | $0 | $2,423,326 | 0 |
| `0x5eaff7af80488033bc845709806d5fae5291eb88` |  | $0 | $999,741 | 0 |
| `0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0` |  | $0 | $997,022 | 708 |
| `0x5141b82f5ffda4c6fe1e372978f1c5427640a190` |  | $0 | $97,964 | 17346 |
| `0x2d5805a423d6ce771f06972ad4499f120902631a` |  | $97,827 | $0 | 8491 |
| `0x44d8fab7cd8b7877d5f79974c2f501af6e65abba` |  | $14,880 | $0 | 6875 |
| `0x006df4233934f6d757481300a8ecc4b27b0d04ce` |  | $0 | $12,316 | 0 |
| `0x434d2b9dba6401ae9b344d1b4ad46d659c4efca4` |  | $4,893 | $0 | 170 |
| `0x69c37539dacd497dd42b1d43a4d5d479e8f63aa6` |  | $4,091 | $0 | 170 |
| `0x5341202eec8b1183d2fbb798811d89670d7666a9` |  | $3,332 | $0 | 170 |

Gave an owner most of its ETH: `0x9de6de21007312eeb6cd90500ffecafec297b70d` to `0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5` (28 of its 29 runs); `0x8ee03eea321b87d7ee8e9e25220ab056afe3cd6a` to `0x9de6de21007312eeb6cd90500ffecafec297b70d` (3 of its 4 runs).

Not the owners', by the first count: `0x8ee03eea321b87d7ee8e9e25220ab056afe3cd6a` $5,198,783, `0x57fe3697e87782ec82ef872f0d266cdf479ada66` $4,998,705, `0xce43851485f437005ef3c1821e250c4d3c53b946` $4,998,705, `0x86f4d92b25bd0838f36ee1168296def9b904e1f9` $4,234,344, `0xded5f427562bc5d0b77fb820179b5cc6fd76141a` $2,650,461, `0x434d2b9dba6401ae9b344d1b4ad46d659c4efca4` $4,893, `0x69c37539dacd497dd42b1d43a4d5d479e8f63aa6` $4,091, `0x5341202eec8b1183d2fbb798811d89670d7666a9` $3,332.

## 0xc6c49b04310f2178f4e8db6095e28b1fee8ca0aa

Holds $7,524,601 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa9205ca792b6a854b8261b9f03bb07fb5b50cadd` |  | $4,527,461 | $0 | 0 |
| `0xc324782967473ee1caad8a4b1d570d6adf994bf4` |  | $2,997,140 | $0 | 100 |

Not the owners', by the first count: `0xa9205ca792b6a854b8261b9f03bb07fb5b50cadd` $4,527,461, `0xc324782967473ee1caad8a4b1d570d6adf994bf4` $2,997,140.

