# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x0fcf5c34a94a76e465b54dc87740cbea555d860d

Holds $3,760,921 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xe3719b6b582becf4fa785e70198778572b5ae753` |  | $0 | $439,273,306 | 0 |
| `0x308c2b8b945ddd85c4e50691e32c9fd042f28b3c` |  | $414,403,599 | $0 | 0 |
| `0xe58a2673d31531d3ebe539b756734e2472442d0f` |  | $13,833,556 | $0 | 0 |
| `0x061d670bc7feeda42c79f124d3faad758558a5a6` |  | $7,897,964 | $3,647,143 | 0 |
| `0x7ee29373f075ee1d83b1b93b4fe94ae242df5178` |  | $9,997,410 | $0 | 100 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $499,871 | $0 | 6889 |
| `0x755bc7104b98ea061197be76d1e49fa84e3e702f` |  | $54,986 | $0 | 23 |
| `0x32f9e91217fb6836a8591e11edc71d73aa6c78e7` |  | $0 | $6,027 | 0 |

Gave an owner most of its ETH: `0x6d338cd83d2e9513a5ca5801292e8fe6220ae8f9` to `0x3ec01edb671fe9bfe4ad15cb641305469b2e4ae4` (19 of its 19 runs); `0x3c2fb1cdeeff429674e25629406b41767b5dfc08` to `0xaa7d7b191ede864d6ce0109914d62145555d35ef` (70 of its 70 runs); `0x3ec01edb671fe9bfe4ad15cb641305469b2e4ae4` to `0xe78ac88ac44a78aae830c49ea51f15e5923de8be` (100 of its 100 runs).

Not the owners', by the first count: `0x308c2b8b945ddd85c4e50691e32c9fd042f28b3c` $414,403,599, `0xe58a2673d31531d3ebe539b756734e2472442d0f` $13,833,556, `0x7ee29373f075ee1d83b1b93b4fe94ae242df5178` $9,997,410, `0x061d670bc7feeda42c79f124d3faad758558a5a6` $4,890,776, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $499,871, `0x755bc7104b98ea061197be76d1e49fa84e3e702f` $54,986.

## 0xe30ed74c6633a1b0d34a71c50889f9f0fdb7d68a

Holds $3,892,704 in priced tokens. Owners' share: 0.1%, 0.4%, 0.0%. Former owners: 0xa560afe174eb7020d54facf23a789b5911da35fd, 0x392676fcc25ea9764ccb0b812d2f36e34f98bc46.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $7,977,649 | $12,531,812 | 16165 |
| `0x21653e2f0472afaf64ec85f585f0db4ab83a83f0` |  | $9 | $18,434,827 | 100 |
| `0x85ce294f0e32b707e3dff96b6d7fe93e031c79f4` |  | $12,492,863 | $0 | 45 |
| `0x16b281438c5984a46d94acc6c4b31e252a03dfcf` |  | $2,856,214 | $5,512,301 | 0 |
| `0xf0103243f4d22b5696588646b21313d85916a16a` | owner side | $4,785,202 | $3,488,643 | 0 |
| `0x2c82071a1797a0287c70cfe8b791bb114108e740` |  | $8,103,900 | $0 | 0 |
| `0x31d3d5c39938ab2b82dd9e2ede9cf35a8af7fc51` |  | $0 | $7,481,231 | 2344 |
| `0xd4b69e8d62c880e9dd55d419d5e07435c3538342` |  | $5,497,113 | $458,277 | 0 |
| `0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2` |  | $0 | $4,434,774 | 1760 |
| `0x503828976d22510aad0201ac7ec88293211d23da` |  | $3,850,245 | $0 | 0 |
| `0xcafeacdadd29f55ce935492e20f1f982df3fb51d` |  | $3,170,855 | $299,469 | 0 |
| `0x8e8d8015a7ffa49c83ee7a8773b0f69380cc6552` |  | $3,264,885 | $0 | 100 |
| `0x212ea08aade1bad779057fb37aaa4377fc61c071` |  | $0 | $2,946,607 | 4368 |
| `0xdd50c053c096cb04a3e3362e2b622529ec5f2e8a` |  | $1,305,795 | $1,324,718 | 680 |
| minted or burned |  | $1,946,461 | $621,743 | 0 |
| `0x3cf63891928b8ceebb81c95426600a18cd59c03f` |  | $1,684 | $2,517,390 | 21438 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $2,467,466 | $0 | 3124 |
| `0x3d67fde4b4f5077f79d3bb8aaa903bf5e7642751` |  | $2,422,599 | $0 | 0 |
| `0x4f3d7d7f0f6c655ac0be8b7ea4d1c6598627188c` |  | $1,824,162 | $25,441 | 0 |
| `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` |  | $1,808,788 | $0 | 0 |
| `0x7e9e4c0876b2102f33a1d82117cc73b7fddd0032` |  | $1,749,547 | $0 | 100 |
| `0x755c62ca4d1a5a8da128dd629cfa810679fc2fd2` |  | $1,676,987 | $0 | 100 |
| `0x4b18cebeb9797ea594b5977109cc07b21c37e8c3` |  | $1,541,102 | $0 | 0 |
| `0x4844e3f96d9bf400a92e251ea59df0e0a7cbf69b` |  | $0 | $1,401,546 | 0 |
| `0x96014fb0ed24de067276241d80fb4cc0a7e90389` |  | $1,388,624 | $0 | 100 |
| `0xbd02c51150a4ab6ce97b9de2025644594f3e75b8` |  | $1,349,650 | $0 | 3575 |
| `0xdf596281875feb7837351c70d11f2338c7e45435` |  | $0 | $1,239,059 | 0 |
| `0xa24cd333de70b629ba61c777ddd1e33240185d17` |  | $0 | $1,146,440 | 0 |
| `0xcc6660ca5ffa1d7f20c6613188a46e3398f44ca2` | owner | $208,562 | $891,462 | 0 |
| `0xb7526d89a17ba3a55084e323ae865d63345badd2` |  | $1,075,721 | $0 | 0 |

Gave an owner most of its ETH: `0x964b42ab626b8e81e357b3046346139ec1386fd5` to `0xe16a3f905832c2de903dbce120e4ef87e8e9cff2` (2 of its 2 runs); `0xf0103243f4d22b5696588646b21313d85916a16a` to `0xcc6660ca5ffa1d7f20c6613188a46e3398f44ca2` (10 of its 86 runs); `0xb796bcd42a57b4b20e7a4edd4045021e86130ca0` to `0x392676fcc25ea9764ccb0b812d2f36e34f98bc46` (4 of its 44 runs).

Not the owners', by the first count: `0x85ce294f0e32b707e3dff96b6d7fe93e031c79f4` $12,492,863, `0x2c82071a1797a0287c70cfe8b791bb114108e740` $8,103,900, `0xd4b69e8d62c880e9dd55d419d5e07435c3538342` $5,213,733, `0x503828976d22510aad0201ac7ec88293211d23da` $3,850,245, `0x8e8d8015a7ffa49c83ee7a8773b0f69380cc6552` $3,264,885, `0xcafeacdadd29f55ce935492e20f1f982df3fb51d` $2,871,386, `0x3d67fde4b4f5077f79d3bb8aaa903bf5e7642751` $2,422,599, `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` $1,808,788.

## 0xed6ead600ea61efb5189fe120016bece2a5ab9d1

Holds $3,649,055 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1597e4b7cf6d2877a1d690b6088668afdb045763` | owner | $3,649,055 | $0 | 0 |

Not the owners', by the first count: none.

## 0x1e777315d46c02fe6bf142895184b1035075aa40

Holds $3,599,079 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x32a9a006bb77579133536a73b312a7396fa444e8, 0xa602aaa09dff5736dcac4228996bb411c5defb35.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2657500f0f8741facba55fcf8fe8c6c34769b8ed` |  | $3,599,067 | $0 | 0 |

Gave an owner most of its ETH: `0xa602aaa09dff5736dcac4228996bb411c5defb35` to `0x9fb0361278c7f8d3085de91d7c5a517cef9566f7` (12 of its 12 runs); `0x15a83bcacf4b9b7065bf554b0778c65a4d0ae136` to `0xa602aaa09dff5736dcac4228996bb411c5defb35` (9 of its 9 runs).

Not the owners', by the first count: `0x2657500f0f8741facba55fcf8fe8c6c34769b8ed` $3,599,067.

## 0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a

Holds $3,539,604 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xb949be24b5f45c5bb75eb24c16dd0deba3ead2e8, 0xdd54fc6d37acce7047b2bf3ca4262e0de53f7ba3.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xca5183fb9997046fbd9ba8113139bf5a5af122a0` |  | $94,214,252 | $3,554,755 | 100 |
| `0x7e09e1c3459b2ade356b250055c99e9e17a4278f` |  | $5,365,233 | $45,618,058 | 100 |
| minted or burned |  | $0 | $20,598,977 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $20,066,868 | $0 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $20,065,133 | 2972 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $20,063,801 | $0 | 0 |
| `0x0b9b04b6c32890cb92ba9b30d62b21a7ddfcffc0` |  | $0 | $11,885,930 | 0 |
| `0x767e06d0c870fec6c38e101dbe5dbb226c5fd091` |  | $4,656,494 | $0 | 0 |
| `0x38653f585f2fd87bc518d8c012dfbddae6d12fb2` |  | $623,323 | $3,073,271 | 61 |
| `0xeaef8fb615a7d5ab6a356dec0549fd749460e970` |  | $1 | $3,496,379 | 100 |
| `0xe5d27fb3108912d5d6ecea201e7f64c8d2505195` |  | $20 | $3,169,394 | 0 |
| `0xdf9f94b4eb219048f86a9da37de8552410458951` |  | $1 | $2,869,448 | 100 |
| `0x02cea06a5e4a4a07fe6322ea28864c761cdd47a2` |  | $1 | $2,869,448 | 100 |
| `0x4c6fa4de604c25ab195e561e8457a94abd5be9ea` |  | $649,049 | $2,099,596 | 0 |
| `0xbbed4a3dbac797b0e27f33c645533621d8da39d2` |  | $0 | $2,027,652 | 100 |
| `0x419e379f2c059c9cc1ca936f5016930188ee8ac9` |  | $0 | $1,920,532 | 0 |
| `0x22c1dda5e5be4c213fe8f7b9905409a05a1bfc52` |  | $0 | $1,853,170 | 100 |
| `0x3dcb7cfbb431a11cabb6f7f2296e2354f488efc2` |  | $1 | $1,849,552 | 100 |
| `0xf130f741d4e3185b29412c65397363f8c23a0460` |  | $0 | $1,697,581 | 100 |
| `0x23a9d071db857ec0ceb7b4867cf1e66e7f577dc2` |  | $0 | $1,654,572 | 242 |
| `0xf737c76d2b358619f7ef696cf3f94548fecec379` |  | $0 | $1,537,314 | 100 |
| `0x957079ca6749b91ad4a43080fb55cfdacd4949af` |  | $1 | $1,379,371 | 100 |
| `0xd2a6e8831180e05fbf19d4c9282f3ddfa79f285c` |  | $1 | $1,094,790 | 100 |
| `0xd8507ef0a59f37d15b5d7b630fa6eea40ce4afdd` |  | $522,379 | $520,165 | 100 |
| `0x0b12402b51150a9256cb7e0db2549416e0ef8521` |  | $1 | $1,006,624 | 0 |
| `0xb60534750137acbb0a17942c8093e3bcaf0c8465` |  | $10 | $999,817 | 100 |
| `0x478a5b025d38e2fedf93451a33f3ff702b3614be` |  | $10 | $794,054 | 0 |
| `0x5f390e736231ff967b9fb6c57aceee4a7e2a6634` |  | $221,155 | $527,866 | 100 |
| `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` |  | $746,641 | $0 | 100 |
| `0xc7e0e9ace622da72d6ca7ea4d71ccd865c7b8f36` |  | $1 | $731,119 | 0 |

Gave an owner most of its ETH: `0xb949be24b5f45c5bb75eb24c16dd0deba3ead2e8` to `0x0a297cce576b3d602ef69b57e98041964172386a` (8 of its 8 runs); `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` to `0xe7c5d3b0417d0208c16bd172ef2f5d2ad59c776e` (2 of its 2 runs).

Not the owners', by the first count: `0xca5183fb9997046fbd9ba8113139bf5a5af122a0` $90,659,497, `0x767e06d0c870fec6c38e101dbe5dbb226c5fd091` $4,656,494, `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` $746,641, `0xd8507ef0a59f37d15b5d7b630fa6eea40ce4afdd` $2,214.

## 0xd87b63c24055cb645d5dba9a140806ea840666d9

Holds $3,522,585 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x113ae1025804c925d83e45e2818a2ff8337b4180` |  | $3,522,585 | $0 | 100 |

Not the owners', by the first count: `0x113ae1025804c925d83e45e2818a2ff8337b4180` $3,522,585.

## 0x6b3b1b532b3d41795d8e7b71a454dde263d939c5

Holds $3,503,630 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x52d1c38f0b0416787395662467f3fbe811aee907` |  | $7,993,569 | $4,489,939 | 23 |

Gave an owner most of its ETH: `0x953174d9fb115357beb7ad666a5b8324d1edbe1f` to `0xf2e37a76f570d052aa24276cef02a743a8e2dc25` (1 of its 1 runs).

Not the owners', by the first count: `0x52d1c38f0b0416787395662467f3fbe811aee907` $4,049,165.

## 0xedf9e7dd50eac44000d0768de934b5c14962402a

Holds $5,229,420 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb5f138862e2d93396b14689fd0696f4540dbd76a` | owner side | $3,314,913 | $0 | 0 |
| `0x8c301c2c07d83f091ca1c5938d438697f0fed66a` | owner | $1,555,797 | $843 | 0 |

Gave an owner most of its ETH: `0xb5f138862e2d93396b14689fd0696f4540dbd76a` to `0x9005653ebcf4f3e6cf61389e1c937254d1e19ae8` (1 of its 1 runs).

Not the owners', by the first count: none.

## 0xf5c27c6fe782cbb5c85989ea3e75754748153459

Holds $4,453,557 in priced tokens. Owners' share: 3.1%, 3.3%, 0.7%. Former owners: 0xf90f16bba10756675e2e970330038b3350f3bb23, 0x90e5aa59a9df2add394df81521dbbed5f3c4a1a3, 0x067b9bbbbc42d2ab9b9ab6bb62646daf7f344a76, 0x9e64b47bbdb9c1f7b599f11987b84c416c0c4110, 0x4a7c6899cdcb379e284fbfd045462e751da4c7ce, 0x09f48f5bb0513e677752b3be16c7b9b3bb70cbe3, 0x00029d35cb7ae09d38037355a046791d7b5e1645.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcda72070e455bb31c7690a170224ce43623d0b6f` |  | $10,723,166 | $14,972,763 | 2261 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $13,789,662 | $6,682,752 | 3124 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $12,319,572 | $6,096,208 | 16165 |
| `0x5e29c9bf97c45e55f1c2257d0ecf6909726745f3` |  | $18,385,028 | $0 | 45 |
| minted or burned |  | $11,530,082 | $3,412,342 | 0 |
| `0xe468ce99444174bd3bbbed09209577d25d1ad673` |  | $5,952,702 | $8,565,055 | 19990 |
| `0x775c07e8c978510cae230fcb372badaeca1fd81b` |  | $5,229,375 | $6,397,641 | 0 |
| `0xc96f20099d96b37d7ede66ff9e4de59b9b1065b1` |  | $1,425,505 | $8,900,321 | 9079 |
| `0x1e507461bf8fe20765a307bc1d45cb42ab9212d6` |  | $0 | $8,387,827 | 0 |
| `0xcb20a54c4ed357bf7e28d1966e3f0f5215e25b37` |  | $5,248,382 | $2,742,238 | 0 |
| `0x76eb2fe28b36b3ee97f3adae0c69606eedb2a37c` |  | $3,399,119 | $3,484,265 | 4682 |
| `0xc3d688b66703497daa19211eedff47f25384cdc3` |  | $3,412,143 | $2,899,249 | 1878 |
| `0xcfc50541c3deaf725ce738ef87ace2ad778ba0c5` |  | $4,618,458 | $1,539,486 | 0 |
| `0xf894fea045eccb2927e2e0cb15c12debee9f2be8` |  | $0 | $3,853,401 | 100 |
| `0x4ddc2d193948926d02f9b1fe9e1daa0718270ed5` |  | $0 | $3,144,868 | 19629 |
| `0x7731ca4d00800b6a681d031f565deb355c5b77da` |  | $1,476,275 | $1,584,502 | 22142 |
| `0xc4f44f33529211ec9639f0f8ba70daa30ce13d97` |  | $0 | $2,541,989 | 0 |
| `0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f` |  | $2,035,681 | $0 | 17762 |
| `0xc36442b4a4522e871399cd717abdd847ab11fe88` |  | $0 | $1,815,931 | 24384 |
| `0xeb4bd5231274aa4c2b97a4fa06bad9ecfcdad5e0` |  | $1,194,641 | $0 | 0 |
| `0x90e5aa59a9df2add394df81521dbbed5f3c4a1a3` | former owner | $0 | $1,156,154 | 0 |
| `0x434f9a71874e4708e42b7c0065cee90433cb9480` |  | $0 | $1,128,837 | 100 |
| `0x3d318d2d8f56c6c88be925ebf180004c2a2262f3` |  | $0 | $1,073,862 | 0 |
| `0x9d6c60d26b8f776b85d5731ad56b88973c3d370b` |  | $0 | $947,471 | 8336 |
| `0x020ca66c30bec2c4fe3861a94e4db4a498a35872` |  | $852,259 | $0 | 23 |
| `0xd152f549545093347a162dce210e7293f1452150` |  | $0 | $813,941 | 1780 |
| `0xc098b2a3aa256d2140208c3de6543aaef5cd3a94` |  | $769,743 | $0 | 0 |
| `0x9e64b47bbdb9c1f7b599f11987b84c416c0c4110` | former owner | $360,732 | $387,796 | 0 |
| `0xc102d2544a7029f7ba04beb133deadaa57fdf6b4` |  | $0 | $738,953 | 100 |
| `0xf90f16bba10756675e2e970330038b3350f3bb23` | former owner | $321,152 | $384,871 | 0 |

Gave an owner most of its ETH: `0xd7dbf2d550400c60c92b7cb1ae0e7cab42931bdc` to `0xa2bb2d9f371aa8b369ae3c35a36acb26be960be0` (26 of its 27 runs); `0x633b7218644b83d57d90e7299039ebab19698e9c` to `0xfd4f24676ed4588928213f37b126b53c07186f45` (1 of its 18 runs); `0x00029d35cb7ae09d38037355a046791d7b5e1645` to `0xf90f16bba10756675e2e970330038b3350f3bb23` (1 of its 2 runs); `0x3b0d63ec6d8ad1d1011a351ae943f3f1150cc76a` to `0x90e5aa59a9df2add394df81521dbbed5f3c4a1a3` (1 of its 6 runs); `0x113ba8e3412412747d6bf75a8a54f580ff305d11` to `0x067b9bbbbc42d2ab9b9ab6bb62646daf7f344a76` (1 of its 18 runs); `0xba39bf5db0cc53337ffbf4ab2bd2c014f12d0ae2` to `0x00029d35cb7ae09d38037355a046791d7b5e1645` (4 of its 24 runs).

Not the owners', by the first count: `0x5e29c9bf97c45e55f1c2257d0ecf6909726745f3` $16,144,607, `0xcfc50541c3deaf725ce738ef87ace2ad778ba0c5` $3,078,972, `0xcb20a54c4ed357bf7e28d1966e3f0f5215e25b37` $2,566,104, `0xeb4bd5231274aa4c2b97a4fa06bad9ecfcdad5e0` $1,194,641, `0x020ca66c30bec2c4fe3861a94e4db4a498a35872` $852,259, `0xc098b2a3aa256d2140208c3de6543aaef5cd3a94` $769,743, `0xb5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511` $513,520, `0x50664ede715e131f584d3e7eaabd7818bb20a068` $330,989.

## 0x3773518b6a45a20e8a0c8970edab28a6ccac2d23

Holds $3,417,290 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa6593c4dbb6ed8a8ebcecffe1ab9b3d0acaf0b81` |  | $3,417,290 | $0 | 100 |

Not the owners', by the first count: `0xa6593c4dbb6ed8a8ebcecffe1ab9b3d0acaf0b81` $3,417,290.

## 0x344b2392c0bfcf76acd4acebe630008e2f9d1d32

Holds $3,414,795 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x198cabca04036da4c949b38b48294d11f55f7da5` |  | $0 | $3,748,910 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $2,023,711 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $1,905,005 | $0 | 0 |
| `0x0f7211930c69f220cc87239dfd12a2a4cbe4e910` |  | $1,247,654 | $0 | 0 |
| `0x690c3eebf6ee237f00fc96f9766282f096c191cc` |  | $665,007 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $599,406 | $0 | 0 |
| `0x6781b0098e3238caeede00647c9b69dd98a86a83` |  | $446,452 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $245,756 | $0 | 0 |
| `0xb89cdf808da6cfb39f3c2e167ffb5ddfc811c33e` |  | $16,416 | $0 | 0 |
| `0xde1c31ef18a36e44125c641063544ed5d44bfe78` |  | $15,396 | $0 | 0 |

Gave an owner most of its ETH: `0x6d4ee35d70ad6331000e370f079ad7df52e75005` to `0xadcbe16b94276482f8ca3bb1f2d9102e87d4270a` (2 of its 2 runs).

Not the owners', by the first count: `0x28c6c06298d514db089934071355e5743bf21d60` $2,023,711, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $1,905,005, `0x0f7211930c69f220cc87239dfd12a2a4cbe4e910` $1,247,654, `0x690c3eebf6ee237f00fc96f9766282f096c191cc` $665,007, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $599,406, `0x6781b0098e3238caeede00647c9b69dd98a86a83` $446,452, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $245,756, `0xb89cdf808da6cfb39f3c2e167ffb5ddfc811c33e` $16,416.

## 0x2eee0babf7af64a21d77b8752c79329c6593d31c

Holds $3,371,452 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe8866c04a9d612bc6e9d2a4758332abe245a4eae.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xc62cba8e7080e376345f72d5b8ed414d8e0546c4` |  | $3,062,721 | $0 | 0 |
| `0xf2fe9a7ca923b85d44f14ea2e153e939ea32b6ba` |  | $1,308,560 | $0 | 0 |
| `0xcb19d9d932b810ca554ab0b2bcc3ac5c7e60a50e` |  | $0 | $1,185,404 | 100 |
| `0x009ed0c659c2ff16fecded4234379070ff1e575b` |  | $0 | $555,288 | 100 |
| `0x7b8df0e08bb10c5b039c2687b13369fa0589290a` |  | $230,414 | $0 | 0 |
| `0x69901d0e7a7af4b7ba169b6211a7c69b01d2e006` |  | $155,988 | $0 | 0 |
| `0x7ee370ea56e541c5a04bef3c917595aa2f4d9153` |  | $152,235 | $0 | 0 |
| `0xebf20a3851e73b32c259d57f6b7d76c706021fdd` |  | $66,504 | $0 | 0 |
| `0x49f98183e7d32e8f02fda9795834fd3cce6ac7b4` |  | $55,252 | $0 | 0 |
| `0xd06425f9436f38f4364f8ca0ce2c30e048f17af7` |  | $53,569 | $0 | 0 |
| `0x13178ae9a60045db13e34a0a87b21b5bbe0d3012` |  | $7,347 | $0 | 0 |
| `0x3cd6b0cd7475a1f1f51ac795293284405f228808` |  | $6,802 | $0 | 0 |
| `0x1d77e2b57d457e022fde39ced96495efdb268128` |  | $5,741 | $0 | 0 |
| `0x78d601f5b00d47eb7aa42c00e3f87d6d0bde9a5e` |  | $2,909 | $0 | 0 |
| `0x64fca18d4752a6393ed5f138145508205660c41b` |  | $2,391 | $0 | 0 |
| `0xc498383217cd0550b6297e5aa70f3c92121979c3` |  | $1,279 | $0 | 0 |

Not the owners', by the first count: `0xc62cba8e7080e376345f72d5b8ed414d8e0546c4` $3,062,721, `0xf2fe9a7ca923b85d44f14ea2e153e939ea32b6ba` $1,308,560, `0x7b8df0e08bb10c5b039c2687b13369fa0589290a` $230,414, `0x69901d0e7a7af4b7ba169b6211a7c69b01d2e006` $155,988, `0x7ee370ea56e541c5a04bef3c917595aa2f4d9153` $152,235, `0xebf20a3851e73b32c259d57f6b7d76c706021fdd` $66,504, `0x49f98183e7d32e8f02fda9795834fd3cce6ac7b4` $55,252, `0xd06425f9436f38f4364f8ca0ce2c30e048f17af7` $53,569.

## 0x6a133549074361fb6ff777124ea50282d539d410

Holds $3,373,118 in priced tokens. Owners' share: 74.9%, 74.9%, 74.9%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x92c4f12bcdf5a50367b8b3dfad83e143b20ed98d` |  | $3,372,378 | $3,648,823 | 0 |
| `0x3521fc4c3e6a442b954426f181e73f37b441bd54` | owner side | $2,072,763 | $0 | 0 |
| `0xc54be7f462407a058dc74c4e782c0e6ab2b1029d` | owner side | $1,482,780 | $0 | 0 |
| `0xda0e9b6a7c9022e0a0851fe611ac7d9df28b6943` | owner side | $100,018 | $0 | 0 |
| `0x565e89fe955f0a74244cae5ce0ec093c94a2eb12` | owner | $0 | $4,999 | 0 |

Gave an owner most of its ETH: `0xda0e9b6a7c9022e0a0851fe611ac7d9df28b6943` to `0x565e89fe955f0a74244cae5ce0ec093c94a2eb12` (1 of its 1 runs); `0xc54be7f462407a058dc74c4e782c0e6ab2b1029d` to `0x82bbc806c9f3dec82c98489821bd3678e6397c8d` (1 of its 1 runs); `0x3521fc4c3e6a442b954426f181e73f37b441bd54` to `0x1adb8afbe03685a0b101579f028a7168c3066e0f` (1 of its 1 runs).

Not the owners', by the first count: `0x92c4f12bcdf5a50367b8b3dfad83e143b20ed98d` $845,460.

## 0x818c20aaf413690d1569e01f2e4b4e5647b86366

Holds $3,328,292 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x03192b0a990f55e5a852f1745d520a88827b9727.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x264bd8291fae1d75db2c5f573b07faa6715997b5` |  | $3,328,300 | $0 | 0 |

Not the owners', by the first count: `0x264bd8291fae1d75db2c5f573b07faa6715997b5` $3,328,300.

## 0xca41a5f66d9895605608f55d4b071a8e172d481b

Holds $3,268,880 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $5,992,658 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $999,835 | $999,010 | 16165 |
| `0xa8ce33317718afdb403c93c9b583d1a5ba3edee0` |  | $999,741 | $999,010 | 100 |
| `0x773aab7ea08f8083117a92f3a3092e34b959511b` |  | $0 | $1,423,626 | 0 |
| `0x92df556cca2a943f0f57534e5a53040b67b40ba9` |  | $0 | $632,404 | 0 |
| `0xfe1cf6c458840f9386f43a33c3fb7e62596d7c14` |  | $0 | $249,752 | 0 |
| `0xa6bbb4618693d38ab852b4288196a2b5736d9407` |  | $0 | $131,893 | 0 |
| `0x59ef57ecf321b6f4d05c441d1747882347d875d2` |  | $0 | $99,901 | 0 |
| `0x739adb02e29026f7b51bd439b4b8bc4aae23a438` |  | $0 | $44,988 | 0 |
| `0x857b9fd2dc6da3a337b0781a89af61e7a7df6b58` |  | $0 | $39,990 | 0 |
| `0x5e656688cb8c871922e0f208d5d811e3e8a700b9` |  | $0 | $30,395 | 0 |
| `0xce00fc6b328592b453662349d4293ea2ad5413ea` |  | $0 | $19,980 | 23 |
| `0xd604274a7e23ecd314de6ac072bc421f552f1c6e` |  | $0 | $14,985 | 0 |
| `0x90064b4b12a39e8d1f9f5488dfeb22ba26dab7f1` |  | $0 | $11,997 | 0 |
| `0xa686057e33166d84308dc36a23aae216f7d937d6` |  | $0 | $9,541 | 0 |
| `0x86f26f5b6f8ca4845a53e60d5da7d3ae15fb149b` |  | $0 | $9,341 | 0 |
| `0x680a0402568743fbad2b4f9d9af21766306ec989` |  | $0 | $5,342 | 0 |

Gave an owner most of its ETH: `0xabb8188b9ea5769d4dafcf5e8509f51ef32b3b8d` to `0x86559542869a59b727207453d4ed99682ca437cf` (6 of its 28 runs).

Not the owners', by the first count: `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $5,992,658, `0xa8ce33317718afdb403c93c9b583d1a5ba3edee0` $500,236.

## 0x99112e0a20f799f7ec7d70c8bbcecb1fbe642a93

Holds $3,259,795 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x62ea2232cf5f279d27c6bb4b1e43824af8216c42` |  | $0 | $3,998,974 | 0 |
| `0x4bbf3e613a8cc51fc6ac11e238d34fc233726d51` |  | $0 | $1,169,697 | 0 |
| `0x829a4b897065fe1a8e892053882c1aff873984f5` |  | $652,731 | $0 | 45 |
| `0xc75e67ddd1ab2fba3753213f1815d5575d815716` |  | $609,698 | $0 | 45 |
| `0xbfb874e03e325adf65e89a58896b608c8355f2c1` |  | $449,883 | $0 | 45 |
| `0x96465a54f886546a96b7adab35154b8956ea7728` |  | $268,027 | $0 | 45 |
| `0xff412bdee53ddf65ef1df336917d667a3afa6a37` |  | $249,110 | $0 | 45 |
| `0x2a38fe1d51f5f4f7ea9b55039a0aaabf1d3d2f07` |  | $244,921 | $0 | 45 |
| `0x9f644d757ddfc5816a4969ebcf6d36364c386af0` |  | $240,938 | $0 | 45 |
| `0x808bd9958bebd9d7d275e4b14940ecdbf4851167` |  | $217,044 | $0 | 45 |
| `0xf4d4d585b91a54d2bf3f7c926006ef1f967b8a19` |  | $184,104 | $0 | 45 |
| `0xea626fa5e40d76d87ea1cffa2d51164ebfe6a3f7` |  | $170,835 | $0 | 45 |
| `0x59d69db60769f90f830295e533fa6d85f263b116` |  | $163,503 | $0 | 45 |
| `0xb6f0baf965b413eb2f894f10d965848d4582978c` |  | $155,733 | $0 | 45 |
| `0x17c6ebdd9d523f2b129e0c2cc56532acbea388f6` |  | $153,753 | $0 | 45 |
| `0x135a09e8b62e8afc67d76a9dfe0c5401873cb52a` |  | $153,548 | $0 | 45 |
| `0x6ecd2f33c85a3e050c6a060ef45c813b4b49bdec` |  | $136,765 | $0 | 45 |
| `0x560719288d7b164286b5fde1040feedb918071b8` |  | $131,457 | $0 | 45 |
| `0x52a9f022fa9b88989d797acd6c17f9af8578587c` |  | $129,966 | $0 | 45 |
| `0x01a9b81955490c85f1228a9147f73292580e1fc2` |  | $125,467 | $0 | 45 |
| `0xb365c2c2fcfe1750a5d8866aa7b4091cadcfdb7f` |  | $109,022 | $0 | 45 |
| `0x0d91c04157ce12ce912fe2ba4131bf4e6fba7472` |  | $108,125 | $0 | 45 |
| `0x9e056a4a8b08678e99cb8c7f1f91a59749ee360e` |  | $103,966 | $0 | 45 |
| `0x7e716cb79dbb41e85874d8bd6001e274308d4e66` |  | $93,525 | $0 | 45 |
| `0xddf2e45b90f056f4e6ed96884d89142addc437f4` |  | $92,976 | $0 | 45 |
| `0xd7e63dc5e4b911ee0726a85abb28f787ff57511a` |  | $82,973 | $0 | 45 |
| `0x05f5d82f65f488cde131ef3bd4f4207341a73d04` |  | $72,054 | $0 | 45 |
| `0xce1b5c2d075f359d5936a2163a527045c138f5c6` |  | $67,578 | $0 | 45 |
| `0x72a3e492b2807f2627fffb436a2254a99ab6865f` |  | $66,693 | $0 | 45 |
| `0xb1c2a816ba4f44302842b321a09ede3df9c42a23` |  | $65,313 | $0 | 45 |

Not the owners', by the first count: `0x829a4b897065fe1a8e892053882c1aff873984f5` $652,731, `0xc75e67ddd1ab2fba3753213f1815d5575d815716` $609,698, `0xbfb874e03e325adf65e89a58896b608c8355f2c1` $449,883, `0x96465a54f886546a96b7adab35154b8956ea7728` $268,027, `0xff412bdee53ddf65ef1df336917d667a3afa6a37` $249,110, `0x2a38fe1d51f5f4f7ea9b55039a0aaabf1d3d2f07` $244,921, `0x9f644d757ddfc5816a4969ebcf6d36364c386af0` $240,938, `0x808bd9958bebd9d7d275e4b14940ecdbf4851167` $217,044.

## 0xd9a910ac062896d2c29cf7c11486895e84f58392

Holds $3,302,130 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa700b4eb416be35b2911fd5dee80678ff64ff6c9` |  | $3,654,770 | $0 | 2400 |
| `0x9343523156cbc92769eeb9127a78029411ec8557` |  | $0 | $352,640 | 0 |

Gave an owner most of its ETH: `0x2367d3f94415f37ab4fb178987ce8762733d349f` to `0x7082c4710347d995c393fd8430bac2ef0e2f1f9d` (3 of its 3 runs).

Not the owners', by the first count: `0xa700b4eb416be35b2911fd5dee80678ff64ff6c9` $3,654,770.

## 0xc582da158ca1e14de20633b4a826ffec25286f64

Holds $3,225,747 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $3,225,597 | $0 | 0 |

Not the owners', by the first count: `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $3,225,597.

## 0x39a3c202dd07bd3285e7deed94446cf680576b49

Holds $3,167,032 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x399740157391a9f1bf4e9921a8834f9bc8f2678e` |  | $4,750,769 | $0 | 7648 |
| `0x6fa5b6d93e2539caea358518d3fe8f75418e5a1d` |  | $3,257,246 | $0 | 209 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $0 | $2,294,732 | 5686 |
| `0x989acb7e8888fb7ab877b6555de7312e376c6023` |  | $0 | $999,741 | 17352 |
| `0x0c258a011da68c2be7d48316a9ba06a28a2af6c3` |  | $0 | $500,813 | 130 |
| `0x0c0988e882ceffff0f8da4a645759265d2ca51a5` |  | $0 | $242,219 | 855 |
| `0xaa700e1ea7dadb5d426fab0b70f88013c2cd13bc` |  | $0 | $164,842 | 19748 |
| `0xbeef02961503351625926ea9a11ae13b29f5c555` |  | $0 | $155,713 | 23 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $100,974 | 5176 |
| `0xcac67b81cfb1c3f9afe27f1bd7300f459eca93f8` |  | $0 | $94,052 | 19755 |
| `0x103b7f6e02443039c258ed0284d702732595da1c` |  | $0 | $82,107 | 23 |
| `0xb47ed46cd19905df324967f7c9f29eada97c5a33` |  | $0 | $54,180 | 23 |
| `0x87eb9f0175b0f7bd6e3d5711ef27b72bb2722dfe` |  | $0 | $49,987 | 0 |
| `0x613dcf6a0af194705c165528472efc8570a975f9` |  | $0 | $40,530 | 19748 |
| `0x9feee387eaaf1b32300ef0a2ecfaa15864f53ce7` |  | $0 | $22,650 | 23803 |
| `0xd1c6aca7ea7ed44e1873dafa054c28ceb690c7eb` |  | $0 | $15,558 | 16445 |
| `0x60dcbe755263efe003943f5cd5d400aec0e73efb` |  | $0 | $10,749 | 23 |
| `0x1a44cf167562dbd8ff7db2b0388c5a0c467d131f` |  | $0 | $6,473 | 23 |
| `0x13e40a789bceab8df9c7dfbbe6423fde6d7c3df1` |  | $0 | $4,222 | 23 |
| `0xf9994712e3a40dab7b41a2ea825cb83c9e4dce8c` |  | $0 | $1,440 | 23 |

Not the owners', by the first count: `0x6fa5b6d93e2539caea358518d3fe8f75418e5a1d` $3,257,246.

## 0x93f96d0775e3d915228bab5e91f5ef09262847aa

Holds $3,284,788 in priced tokens. Owners' share: 6.5%, 8.0%, 4.8%. Former owners: 0x1578ed833d986c1188d1a998aa5fecd418bef5da.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xe52fd453324fbadaf72d5256c01158cd5cf5e996` |  | $31,532,424 | $47,876,446 | 2172 |
| `0x25854e2a49a6cdaec7f0505b4179834509038549` |  | $16,753,764 | $41,433,502 | 100 |
| `0xdcd33426ba191383f1c9b431a342498fdac73488` |  | $15,393,320 | $38,426,392 | 5160 |
| minted or burned |  | $38,341,465 | $0 | 0 |
| `0xdca6ab9508d28c0eb7b120b8252041edcb56753f` |  | $33,629,700 | $0 | 100 |
| `0xbcca60bb61934080951369a648fb03df4f96263c` |  | $9,997,410 | $3,998,964 | 1779 |
| `0xcb915b7e689bcecd5de2c1d863a77fb187f713a7` |  | $4,000,342 | $3,998,964 | 100 |
| `0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8` |  | $7,836,922 | $0 | 2400 |
| `0xcc9a0b7c43dc2a5f023bb9b738e45b0ef6b06e04` |  | $0 | $7,697,430 | 5284 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $0 | $7,697,430 | 5428 |
| `0xce6ced23118edeb23054e06118a702797b13fc2f` |  | $0 | $7,668,588 | 8381 |
| `0x1578ed833d986c1188d1a998aa5fecd418bef5da` | former owner | $2,558,646 | $859,019 | 23 |
| `0x3b4decf996dbca9e6ad9cd263d64332f15edb5a0` |  | $2,812,531 | $0 | 2172 |
| `0x3e4c3c772c1e1c576b7171b4b8e4093641914874` |  | $130,363 | $1,499,611 | 100 |
| `0x242ac0438f4686012f86196bec77d87157cf39e1` |  | $1,341,652 | $0 | 100 |
| `0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb` |  | $88,094 | $480,781 | 15623 |
| `0xd37534a7f6b00ccd7b1927fc885769e18a2c8510` |  | $0 | $509,015 | 100 |
| `0x10ac93971cdb1f5c778144084242374473c350da` |  | $480,781 | $0 | 1909 |
| `0xa32697ed5c12d1b15f083a270aff71c0cb37b02a` |  | $384,871 | $0 | 100 |
| `0x3d461625dc02f1d4c8b14601439357be2ec07904` |  | $0 | $307,897 | 0 |
| `0x9d03bb2092270648d7480049d0e58d2fcf0e5123` |  | $267,038 | $0 | 1352 |
| `0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c` |  | $124,069 | $0 | 2309 |
| `0xb76cf92076adbf1d9c39294fa8e7a67579fde357` |  | $0 | $61,637 | 2400 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $14,713 | $0 | 16165 |

Gave an owner most of its ETH: `0x22ffba127f6741a619fa145516ef4d94b90f093a` to `0x1578ed833d986c1188d1a998aa5fecd418bef5da` (12 of its 77 runs); `0xcb915b7e689bcecd5de2c1d863a77fb187f713a7` to `0x1578ed833d986c1188d1a998aa5fecd418bef5da` (2 of its 77 runs).

Not the owners', by the first count: `0xdca6ab9508d28c0eb7b120b8252041edcb56753f` $33,629,700, `0x3b4decf996dbca9e6ad9cd263d64332f15edb5a0` $2,812,531, `0x242ac0438f4686012f86196bec77d87157cf39e1` $1,341,652, `0xa32697ed5c12d1b15f083a270aff71c0cb37b02a` $384,871, `0x3e4c3c772c1e1c576b7171b4b8e4093641914874` $130,363, `0xcb915b7e689bcecd5de2c1d863a77fb187f713a7` $1,379.

## 0x1f660839ec91f908ca3312ed82951963863e7792

Holds $3,062,799 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x74a376edd7e4cb469c5d8868b528b89a4c1a935d` |  | $2,997,030 | $0 | 0 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $65,769 | $0 | 0 |

Not the owners', by the first count: `0x74a376edd7e4cb469c5d8868b528b89a4c1a935d` $2,997,030, `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $65,769.

## 0x78893f31a23999a4b3cc9d1cc2bea088fca63653

Holds $3,051,542 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x76623ff1bd3354742bf855fcf6501a409a2b93e7, 0x4b46aadb5bdf0f3d0c3387f3717055d5bbe88538, 0x7f749d7cc346edd0e8cf2f1b8e65aba3a4d966d3, 0x342fc00ec664d4b6f9c8b830413100acd097192c, 0x8500ea8a5d8c46304b6dd87fa4ed8fc3183023e0, 0x40a8c8d2a03c764e295721b123130e4ade7799f8, 0x9a8e063242b1c412936095444c605effc215db5a, 0xcccea6718c57eb56fd03c364cfdaad08b4d0eb0f, 0x5bed7aa9ec4c3dd440713b5d906665272f3582d6.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x205c0ce93d73675b5c26cb1d083d4cd1c1ce7e33` |  | $7,062,318 | $0 | 0 |
| `0x0010ca201a1915c500479d5ecc474567b0c12e80` |  | $3,848,942 | $0 | 100 |
| `0x52e5f67596bcc95fc4d7fc4282575b9b7585541a` |  | $0 | $2,797,228 | 100 |
| `0xaee2d602be13ce6478c9efa6b9e4978da7778f1f` |  | $0 | $2,554,296 | 0 |
| `0x5003ecd489f81d53d24007337657dc5f176a77dc` |  | $0 | $2,208,422 | 100 |
| `0x6642dd379d9f97c929aabd1c73fe24ed4a22899b` |  | $0 | $299,703 | 0 |

Not the owners', by the first count: `0x205c0ce93d73675b5c26cb1d083d4cd1c1ce7e33` $7,062,318, `0x0010ca201a1915c500479d5ecc474567b0c12e80` $3,848,942.

## 0x1d2ee08106f12960dc89ecf574778d9528904c61

Holds $3,052,087 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $7,791,859 | $9,180,193 | 16165 |
| `0x1a237efd182d3b9ec2932d3201935d7dae19240d` | owner | $6,683,411 | $2,242,990 | 0 |

Not the owners', by the first count: none.

## 0xb023af0c860866c07ddd2b042e8ef554f1a07e16

Holds $3,003,504 in priced tokens. Owners' share: 0.1%, 0.3%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $6,256,953 | $0 | 0 |
| `0x49180df56d9feb4f6c1f51d3f85eb111b4c2980e` |  | $450,819 | $3,746,297 | 23 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $2,906,077 | $0 | 0 |
| `0xa6da00acbbc76b0b396f2407a99b4d3a01ef43c8` |  | $0 | $1,499,564 | 0 |
| `0x740b7d0cca4e65d477d873ae90882966e6a990f2` |  | $0 | $1,248,772 | 23 |
| `0x38baaaf4587d5e6ba7875c191a1d73554b937ecd` |  | $0 | $499,505 | 23 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $491,114 | $0 | 0 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $347,183 | $0 | 0 |
| `0x42ca98155d63d53837c33a48688c97d90a2c81ff` | owner | $49,295 | $212,296 | 23 |
| `0xfd9b13bb9c5cea87ef53d297de3d39d3a023acfa` |  | $0 | $249,974 | 23 |
| `0x58edf78281334335effa23101bbe3371b6a36a51` |  | $204,434 | $0 | 0 |
| `0xdc7c8bfd498139423acebb2922b0b3d580c739bf` |  | $0 | $159,852 | 0 |
| `0x304afc41da0abf91ad0af0dc86f8e8aaecb680b4` |  | $0 | $124,976 | 0 |
| `0x42a7677f79c9941eb59c6ca4079eaf4a65ed8cc9` |  | $0 | $122,039 | 0 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $111,429 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $50,375 | $0 | 0 |
| `0xf3e9fdd1ae54e5ad88ee540855f83cf3918f4385` |  | $35,207 | $0 | 0 |
| `0x01b8f07ea30baafbf831b82b0138ee48aac653c0` |  | $0 | $30,570 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $12,445 | $0 | 0 |
| `0x85822a0226dfd67d6ada145c68fcfdba1016b34d` |  | $0 | $11,988 | 45 |
| `0xbf6a261ca341e69d384f1c5e12b321cfabbf3691` |  | $0 | $5,994 | 0 |

Not the owners', by the first count: `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $6,256,953, `0x18e296053cbdf986196903e889b7dca7a73882f6` $2,906,077, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $491,114, `0x49180df56d9feb4f6c1f51d3f85eb111b4c2980e` $450,819, `0x9642b23ed1e01df1092b92641051881a322f5d4e` $347,183, `0x58edf78281334335effa23101bbe3371b6a36a51` $204,434, `0x83c41363cbee0081dab75cb841fa24f3db46627e` $111,429, `0x28c6c06298d514db089934071355e5743bf21d60` $50,375.

## 0x438e7709422a1359e3ee97bc1ce5fcd07ab43647

Holds $3,001,490 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $8,382,397 | $2,072,918 | 0 |
| `0x78f897f0fe2d3b5690ebae7f19862deacedf10a7` |  | $1,819,387 | $1,819,387 | 2400 |
| `0x147762966341a83771d8403852ccc9f2784b88ca` | owner | $3,485,123 | $0 | 0 |
| `0x0650caf159c5a49f711e8169d4336ecb9b950275` |  | $1,788,117 | $1,675,703 | 5705 |
| `0x989468982b08aefa46e37cd0086142a86fa466d7` |  | $1,577,825 | $1,606,012 | 3913 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $250,952 | $1,605,717 | 170 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $1,591,472 | 1035 |
| `0x841efd24bb1873650c1121b5dbc6b0ffbe448f54` |  | $0 | $1,583,277 | 11265 |
| `0xfbfe6b9cee0e555bad7e2e7309effc75200cbe38` |  | $0 | $1,582,084 | 142 |
| `0xabbc3e6bccd53c55fee9a785f30a3a8202e6f61e` |  | $1,582,084 | $0 | 8281 |
| `0x7d5706f6ef3f89b3951e23e557cdfbc3239d4e2c` |  | $1,579,171 | $0 | 845 |
| `0x917cee801a67f933f2e6b33fc0cd1ed2d5909d88` |  | $0 | $1,577,825 | 7514 |
| `0x9ae9663dcfdd6e16b9833d524c34ac2a5cb7dc3c` |  | $0 | $687,139 | 0 |
| `0xc0dfdb9e7a392c3dbbe7c6fbe8fbc1789c9fe05e` |  | $259,916 | $0 | 5567 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $66,254 | $33,034 | 5686 |
| `0xbeef02961503351625926ea9a11ae13b29f5c555` |  | $0 | $93,982 | 23 |
| `0x7cb086ed4b6993edd4cad69983ccd012eb0562ee` |  | $0 | $85,967 | 23 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $46,905 | $23,514 | 16165 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $56,776 | $0 | 24294 |
| `0x67336cec42645f55059eff241cb02ea5cc52ff86` |  | $23,633 | $17,544 | 23 |
| `0xec4fb7e7c35c241e1138a2d8cfbb09f3ad1ccb22` |  | $0 | $39,992 | 130 |
| `0x3face000cb537ad065b90ef47f23d62b48b2264c` |  | $17,558 | $17,571 | 14901 |
| `0x2face030001ef666668ba8a423470f2470cce954` |  | $19,510 | $11,203 | 13326 |
| `0x2ad5004c60e16e54d5007c80ce329adde5b51ef5` |  | $30,232 | $0 | 7769 |
| `0x50d3865a63d52c0a54e4679949647ea752107390` |  | $18,448 | $8,464 | 11134 |
| `0x5141b82f5ffda4c6fe1e372978f1c5427640a190` |  | $0 | $24,575 | 17346 |
| `0xcf5540fffcdc3d510b18bfca6d2b9987b0772559` |  | $20,670 | $0 | 14721 |
| `0x48da0965ab2d2cbf1c17c09cfb5cbe67ad5b1406` |  | $0 | $18,119 | 22142 |
| `0x5b93d80da1a359340d1f339fb574bdc56763f995` |  | $18,089 | $0 | 5577 |
| `0x828ae1566824a9835acb6f565e1e9ea22bfb883a` |  | $0 | $15,989 | 13835 |

Not the owners', by the first count: `0x67336cec42645f55059eff241cb02ea5cc52ff86` $6,089, `0xaf5191b0de278c7286d6c7cc6ab6bb8a73ba2cd6` $5,692.

## 0x90277dfd993faaa582b96ec8831d869e54c583cf

Holds $3,141,453 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $33,009,643 | $32,852,416 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $31,467,781 | $31,353,847 | 2400 |
| `0xe49ed189dea14311b36ff633ec431fbc481afd85` | owner | $0 | $10,710,652 | 0 |
| `0xfe247e24a6d14f1c80ffeb5d5a3cd2b30888fb00` |  | $6,141,326 | $0 | 0 |
| `0x75b6ea237db6cd37128e9e7b0194ee58b87b6e88` |  | $5,920,857 | $0 | 0 |
| `0x615f4bbe5bff8b67236a40c04ae110a0fb030d4d` |  | $0 | $4,995,050 | 0 |
| `0x452414bece9db113b4fa08c66cd75da827bcb82b` |  | $0 | $4,995,050 | 0 |
| `0x2029a4d09e7bc2a4344008533bba34a7c3427a82` | owner | $4,217,235 | $0 | 0 |
| `0x37d449df1b004a6d21f8321ba5c21c01b4cc44e9` |  | $2,997,030 | $0 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $1,485,099 | $1,480,411 | 2400 |
| `0x7ca285df6e9fde870b7f6e64991fdce5577ed53b` |  | $2,512,957 | $0 | 0 |
| `0x6160193ee38a596a5d6265fe64d2074ce4eea21a` |  | $2,371,885 | $0 | 0 |
| `0x8f53d22c6b638ccac26a26a2da3ed044a8b6f948` |  | $2,244,615 | $0 | 0 |
| `0x553ed3508eda3c42e2580323875a29c37716b052` |  | $1,998,020 | $0 | 0 |
| `0xf93ad658a43446794b69c0cb7a28ad0b2c08e0d0` |  | $0 | $1,848,178 | 0 |
| `0x627594876f88acbe69985226da6fee5e7cf4bce8` |  | $0 | $1,766,284 | 0 |
| `0x451c21678512d9945122cb137f4d41d21cb0ff56` |  | $0 | $1,648,630 | 100 |
| `0x8555fc052cd7705b29f182715f55d2b667d5f36e` |  | $1,498,515 | $0 | 0 |
| `0x9d99286a8a4274183aa7504a50e6f927ad39892c` |  | $0 | $1,134,253 | 0 |
| `0xf951817021d0d98042a862b0d26956c1ddcfeb36` |  | $999,010 | $0 | 0 |
| `0xa2dc974746f363a83c825c522cbf9dcb15cdb8ed` |  | $948,184 | $0 | 0 |
| `0x83932c0dd60675b6f2ed90084aefda860679b9c0` |  | $674,332 | $0 | 0 |
| `0x3f6ad8b459711ff55040837662f425496bc84321` |  | $653,142 | $0 | 0 |
| `0x0eb49e8d3620aea64882fc3050ce41cad2d8a314` |  | $0 | $589,474 | 0 |
| `0xe85c614aa422cd15ce1d7a6121bab05f4b79417f` |  | $0 | $584,431 | 0 |
| `0x4906c5589d3865c4e92a8b5f461773103ba4082e` |  | $567,192 | $0 | 0 |
| `0x462c96f42be1d3839f3a3d041d5355fa74c6c466` |  | $0 | $499,870 | 0 |
| `0x1bfc58176cf2a6495fa890d4ce9cc1ac3c9a6e61` |  | $0 | $424,579 | 0 |
| `0x4bc3ba7cb03101b6e94bda445d8247f026c50c11` |  | $0 | $350,849 | 0 |
| `0x2de21adffce2e5945a8e3e16674be05f2955f659` |  | $0 | $333,228 | 0 |

Gave an owner most of its ETH: `0x2029a4d09e7bc2a4344008533bba34a7c3427a82` to `0xe49ed189dea14311b36ff633ec431fbc481afd85` (26 of its 26 runs); `0x939d0f3fab29224173c44664a5a5baf2d92eeb3e` to `0x2029a4d09e7bc2a4344008533bba34a7c3427a82` (3 of its 3 runs); `0x804e159b0b1e26c62fba16ae5642ce6b2d2507ed` to `0x995fa12f50d3b4241e807b939a9f7378b7c31132` (17 of its 28 runs); `0xe29b63b161d0d279b3420856cf0882159cea9a52` to `0x995fa12f50d3b4241e807b939a9f7378b7c31132` (11 of its 28 runs).

Not the owners', by the first count: `0xfe247e24a6d14f1c80ffeb5d5a3cd2b30888fb00` $6,141,326, `0x75b6ea237db6cd37128e9e7b0194ee58b87b6e88` $5,920,857, `0x37d449df1b004a6d21f8321ba5c21c01b4cc44e9` $2,997,030, `0x7ca285df6e9fde870b7f6e64991fdce5577ed53b` $2,512,957, `0x6160193ee38a596a5d6265fe64d2074ce4eea21a` $2,371,885, `0x8f53d22c6b638ccac26a26a2da3ed044a8b6f948` $2,244,615, `0x553ed3508eda3c42e2580323875a29c37716b052` $1,998,020, `0x8555fc052cd7705b29f182715f55d2b667d5f36e` $1,498,515.

## 0xeb37e481050c18a9c86e669cd23cf672e4594339

Holds $2,924,111 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $6,582,301 | $5,249,371 | 16165 |
| `0x493c3be818793c3766cd37bcb9ba70fe3d1a82ea` | owner side | $2,982,551 | $1,519 | 0 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $1,817,975 | 5176 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $486,139 | 3124 |
| `0xf5e10380213880111522dd0efd3dbb45b9f62bcc` |  | $89,899 | $0 | 19788 |

Gave an owner most of its ETH: `0x493c3be818793c3766cd37bcb9ba70fe3d1a82ea` to `0x03882bc73091aa8f899b4a4f1a3cfed25a62cc6e` (4 of its 4 runs).

Not the owners', by the first count: none.

## 0x5776839d66ee99029c020179021ec3adc06dd986

Holds $2,959,360 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $3,846,019 | $0 | 0 |
| `0xd9cb9375dc6887da807e2ea2ebdb8de423941981` |  | $0 | $402,605 | 0 |
| `0x92112538e453c6fe60bd293c7b8c998e81302038` |  | $0 | $399,604 | 0 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $312,237 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $299,703 | $0 | 0 |
| `0x0831c25408a8eb666ad33f6ae4de7a18fe4d9d86` |  | $0 | $228,986 | 0 |
| `0x6254257b2d35f6f1b7a8f2932bed218d2c8ce644` |  | $0 | $199,802 | 0 |
| `0xaa38e83ef362db4abbff7cbda281b5c05b6a2024` |  | $0 | $199,802 | 0 |
| `0xc6e4b7211141495994176e98ce5f0f1098db70dd` |  | $0 | $142,262 | 0 |
| `0x81775bc2ce77efbbc6e711d78e7cc92aa36e0259` |  | $0 | $109,891 | 0 |
| `0x747e8be884af998e2cb36a97c92d434f2d925722` |  | $0 | $99,901 | 0 |
| `0x6748f50f686bfbca6fe8ad62b22228b87f31ff2b` |  | $79,921 | $0 | 0 |
| `0x7563758243a262e96880f178aee7817dcf47ab0f` |  | $61,404 | $0 | 0 |
| `0xeee28d484628d41a82d01e21d12e2e78d69920da` |  | $49,950 | $0 | 0 |
| `0x46705dfff24256421a05d056c29e81bdc09723b8` |  | $39,960 | $0 | 0 |
| `0x7bca24e48fed734b7df313981cd10d758a338812` |  | $39,089 | $0 | 100 |
| `0x73ada6591f53a813ec432a67ab48a70abf486313` |  | $0 | $19,980 | 0 |
| `0xf73c3c65bde10bf26c2e1763104e609a41702efe` |  | $12,987 | $0 | 0 |
| `0x9ec8dd5b5656b555079b886eaa5d125f0bf96f39` |  | $10,559 | $0 | 100 |
| `0x30741289523c2e4d2a62c7d6722686d14e723851` |  | $10,264 | $0 | 0 |

Gave an owner most of its ETH: `0xffe09e0a25d9f8338c59a01063f8032979dd6646` to `0xbf571df4e1442ea1b123c32748f50a18b88e38fb` (13 of its 13 runs).

Not the owners', by the first count: `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $3,846,019, `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $312,237, `0x28c6c06298d514db089934071355e5743bf21d60` $299,703, `0x6748f50f686bfbca6fe8ad62b22228b87f31ff2b` $79,921, `0x7563758243a262e96880f178aee7817dcf47ab0f` $61,404, `0xeee28d484628d41a82d01e21d12e2e78d69920da` $49,950, `0x46705dfff24256421a05d056c29e81bdc09723b8` $39,960, `0x7bca24e48fed734b7df313981cd10d758a338812` $39,089.

## 0x108ff8b872543f82219bffa891e4a0de62d79aa0

Holds $2,915,122 in priced tokens. Owners' share: 14.0%, 14.0%, 14.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xbfd7f623f4314572cf4a2f75f07218243727c6a1` |  | $999,229 | $2 | 0 |
| `0xb6561f5424960700ff57809661143b3a8a366ce4` |  | $899,621 | $2 | 0 |
| `0x74c344ca69ab6b9e18ded665d5a4ccac9e9055f6` | owner | $409,503 | $0 | 0 |
| `0xef1421de2700548fdc004f859ae2094c42e84adf` |  | $315,595 | $0 | 0 |
| `0xd8aa72dbcaf719ccf71b87cd4dfe341599397db5` |  | $195,064 | $0 | 0 |
| `0x2cc046dfd474bf9cb59e7d26456f73dc4d8ccb5b` |  | $97,650 | $0 | 0 |
| `0xbc1edb5c364de22ee79651549c412f87015eb48a` |  | $0 | $1,539 | 0 |

Gave an owner most of its ETH: `0xcb4c1633e28a4fbe8bb4276eac9a3d34875a1d2c` to `0x11083a0069911058ba08ef6e1a311447414731de` (4 of its 4 runs); `0x3687bae7a18ec352b950e3edeb04e899b8051742` to `0x74c344ca69ab6b9e18ded665d5a4ccac9e9055f6` (2 of its 3 runs); `0x8a4ceeab4a4100630d2d07c02d8eaaa49f4c33e3` to `0x74c344ca69ab6b9e18ded665d5a4ccac9e9055f6` (1 of its 3 runs).

Not the owners', by the first count: `0xbfd7f623f4314572cf4a2f75f07218243727c6a1` $999,228, `0xb6561f5424960700ff57809661143b3a8a366ce4` $899,621, `0xef1421de2700548fdc004f859ae2094c42e84adf` $315,595, `0xd8aa72dbcaf719ccf71b87cd4dfe341599397db5` $195,064, `0x2cc046dfd474bf9cb59e7d26456f73dc4d8ccb5b` $97,650.

## 0x7af449aa3dff3c2d72fcef0e337f5da7177f09b1

Holds $2,893,951 in priced tokens. Owners' share: 0.8%, 0.8%, 0.8%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $2,876,554 | $2,854,949 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $2,870,562 | $2,839,656 | 2400 |
| `0x6028edc52e9f08cdf7692b8fa125dc335a4fef6a` |  | $1,450,864 | $0 | 0 |
| `0x126e6717e23924f7e99ba1ad382b79d46cfdee0a` |  | $902,582 | $0 | 0 |
| `0xa41e0608cb80afc483781bbde3551ca75b0b827d` |  | $232,405 | $0 | 0 |
| `0xb5002aac0380c6e4c742d6ed3e04ed9153f38c9b` |  | $99,413 | $0 | 0 |
| `0xd59735a73f496a42f963c28b9c9b01c5936c9f04` |  | $89,620 | $0 | 0 |
| `0x323e33088adc4516ff4bb81d59e0eae9f06fcbcf` |  | $30,648 | $0 | 0 |
| `0xf570b6d96d96458220898bd8a1615f2284e9820c` |  | $25,387 | $0 | 0 |
| `0xede188b8a0fcc7da15df211e41da436bfb662514` | owner | $21,605 | $0 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $0 | $21,605 | 2400 |
| `0x2a1fbcb52ed4d9b23dad17e1e8aed4bb0e6079b8` |  | $9,720 | $9,702 | 1909 |
| `0xdb50deaf8af412f0eb608d5df7d4bc401ae73716` |  | $9,813 | $4 | 0 |

Gave an owner most of its ETH: `0xc70045475b7bbf1043bedf155c50074a90324059` to `0xede188b8a0fcc7da15df211e41da436bfb662514` (21 of its 21 runs).

Not the owners', by the first count: `0x6028edc52e9f08cdf7692b8fa125dc335a4fef6a` $1,450,864, `0x126e6717e23924f7e99ba1ad382b79d46cfdee0a` $902,582, `0xa41e0608cb80afc483781bbde3551ca75b0b827d` $232,405, `0xb5002aac0380c6e4c742d6ed3e04ed9153f38c9b` $99,413, `0xd59735a73f496a42f963c28b9c9b01c5936c9f04` $89,620, `0x323e33088adc4516ff4bb81d59e0eae9f06fcbcf` $30,648, `0xf570b6d96d96458220898bd8a1615f2284e9820c` $25,387, `0xdb50deaf8af412f0eb608d5df7d4bc401ae73716` $9,809.

## 0x513ac8cefca799a7059671394e1713c5c6587a42

Holds $2,849,262 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x03ee809b52db536ebb510fa71a859b1ebf3a54a6` |  | $2,849,272 | $10 | 0 |

Gave an owner most of its ETH: `0x997c8e6df1853a0438cbd7c54ab629ef7d1719f6` to `0x551800301445973f934aa358754ce8b45c9e5cd7` (1 of its 1 runs).

Not the owners', by the first count: `0x03ee809b52db536ebb510fa71a859b1ebf3a54a6` $2,849,262.

## 0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59

Holds $2,828,142 in priced tokens. Owners' share: 38.8%, 5.4%, 5.4%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb0848f3855d0f0f944db975c7ed0316084e68827` | owner | $1,693,435 | $6,371,918 | 23 |
| `0x4b8bbb53316310ab867a310a07ff354a63c82b17` |  | $6,255,079 | $5 | 100 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $2,390,503 | $0 | 0 |
| `0x7213f25f45653ed0e696f4c4fdb4980882b4900a` |  | $0 | $742,492 | 0 |
| `0x2380befca3340212821f0fd99f0e0635911d8867` |  | $0 | $599,406 | 0 |
| `0x3218eb989f539e163164a9cbbc3b3b9e6d2b17e5` |  | $149,852 | $149,861 | 100 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $202,926 | $0 | 209 |
| `0x58dbbd47b118305a07915ba78036b8555c5e269b` |  | $49,950 | $49,960 | 100 |

Gave an owner most of its ETH: `0x4b8bbb53316310ab867a310a07ff354a63c82b17` to `0xb0848f3855d0f0f944db975c7ed0316084e68827` (14 of its 18 runs); `0xcf1ff3f452043a6c871720616f663c032ab3798d` to `0xb0848f3855d0f0f944db975c7ed0316084e68827` (1 of its 18 runs).

Not the owners', by the first count: `0x4b8bbb53316310ab867a310a07ff354a63c82b17` $6,255,074, `0x28c6c06298d514db089934071355e5743bf21d60` $2,390,503, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $202,926.

## 0x65ef8b3a56185817098dd3b97115dd0d2c857cc9

Holds $3,138,725 in priced tokens. Owners' share: 25.5%, 25.5%, 25.5%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,126,143 | $1,128,881 | 16165 |
| `0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0` |  | $1,303,555 | $0 | 16575 |
| `0x7f8f775715c1e7b425dc595fa9133e0804884f5a` |  | $984,580 | $8 | 0 |
| `0xc29c2923bcccac508f737da68200a85f30937e7d` | owner | $801,334 | $0 | 0 |
| minted or burned |  | $375,962 | $0 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $0 | $99,974 | 2400 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $0 | $99,901 | 2400 |
| `0xe2e7a17dff93280dec073c995595155283e3c372` |  | $0 | $74,926 | 163 |
| `0x02912516d49de997db75b9d7858faae59209650b` |  | $0 | $49,987 | 6781 |

Gave an owner most of its ETH: `0xb4625df7d1bbce0547fe37a4c4e5bab22df529f4` to `0xc29c2923bcccac508f737da68200a85f30937e7d` (11 of its 11 runs); `0xf5b5339c5e87dd02bd0e4204eb8a09a9c098f3fb` to `0x2854118c43acd2ce0110982f23e87cb127cc70da` (8 of its 8 runs).

Not the owners', by the first count: `0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0` $1,303,555, `0x7f8f775715c1e7b425dc595fa9133e0804884f5a` $984,572, `mint` $50,583.

## 0xdaeada3d210d2f45874724beea03c7d4bbd41674

Holds $5,115,257 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x594bdaecc368f6cfa0baebb4c82794090a85fff0, 0x7d9b016edd3b52495860f65de4c8238d2a73b88e, 0xa75c86521514ff4873e5524a2579b249403c9a21, 0x8ef4c7a9e79478f47e813b38442db3da5450539e, 0x9729d291b340c1c7e66e91b311f12231c5b5a812, 0x0b1e9be93579ff431f6ce58cfbc4bfd3a98d870c, 0xac7de3aa091df85f80f77af702d9bad48c2a1917.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $14,719,596 | $1,964,735 | 0 |
| `0x38913051e01d4f6910cb66bb9ac3cb77d746ad81` |  | $5,956,126 | $6,064,747 | 5793 |
| `0x98d3872b4025abe58c4667216047fe549378d90f` |  | $0 | $11,560,194 | 674 |
| `0x634cc51f61e1eeac099f82fbdbc0a0cdca648452` |  | $0 | $6,918,210 | 100 |
| `0xd25077e95ace6799cae4db31a6bd3ff2058bce8b` |  | $5,770,081 | $0 | 45 |
| `0x42c1357aaa3243ea30c713cdfed115d09f10a71d` |  | $5,770,081 | $0 | 45 |
| `0xf2e186d6f3cafe17bcc89c50133cfbc2db6cf55a` |  | $2,474,165 | $1,177,647 | 13109 |
| `0xf3f3a2d51e663348f1ca62412b1d6d3be2ceb3a8` |  | $114 | $3,050,970 | 0 |
| `0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101` |  | $2,999,231 | $0 | 23406 |
| `0xfe0df74636bc25c7f2400f22fe7dae32d39443d2` |  | $1,058,713 | $1,017,553 | 22142 |
| `0x8d7bef8be1ba337e91fda9dc817516bcb7cffd47` |  | $0 | $1,833,187 | 100 |
| `0xcc323557c71c0d1d20a1861dc69c06c5f3cc9624` |  | $1,297,327 | $217,450 | 1670 |
| `0xe34c023c0ea9899a8f8e9381437a604908e8b719` |  | $735,980 | $735,980 | 45 |
| `0x7a250d5630b4cf539739df2c5dacb4c659f2488d` |  | $700,912 | $769,743 | 21943 |
| `0xba12222222228d8ba445958a75a0704d566bf2c8` |  | $680,282 | $725,704 | 24512 |
| `0x481542e750805b32f69da98ed3b13135fd58506a` |  | $0 | $1,156,477 | 100 |
| `0x29ff0f59aed631ecf7d7d69d1a07b1bd29f8dbab` |  | $1,099,715 | $0 | 0 |
| `0x28666c39d680f6212163f02030b45b0ee3a6e261` |  | $1,080,719 | $0 | 0 |
| `0x4082c9647c098a6493fb499eae63b5ce3259c574` |  | $0 | $999,741 | 2472 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $990,817 | 3124 |
| `0xa354f35829ae975e850e23e9615b11da1b3dc4de` |  | $828,413 | $0 | 45 |
| `0x25751853eab4d0eb3652b5eb6ecb102a2789644b` |  | $636,223 | $156,714 | 1670 |
| `0xe8110acb11d6068158f9f4835e69bf21707e90a1` |  | $0 | $625,790 | 100 |
| `0x1111111254eeb25477b68fb85ed929f73a960582` |  | $398,221 | $195,515 | 22484 |
| `0xea26a24cd2a56314ebc87fa7838f08f918a03adb` |  | $0 | $583,511 | 100 |
| `0x7902e4bfb1eb9f4559d55417aee1dc6e4b8cc1bf` |  | $28,465 | $441,588 | 3562 |
| `0xd4b812dd7134f632c947ca11a2fb0f49082a2483` |  | $18,272 | $433,679 | 2639 |
| `0x76bf3c40beb042bbe0b3fe8b549f3f6c287a5d22` |  | $0 | $397,685 | 0 |
| `0x65a833afdc250d9d38f8cd9bc2b1e3132db13b2f` |  | $374,230 | $8,811 | 1670 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $364,335 | $0 | 22142 |

Gave an owner most of its ETH: `0x3cbf6b9257b083fea4667ec99185b97a97bdf568` to `0xa1ba7bc0371e6ee80177bb3baba8b8bfb3e10c61` (1 of its 1 runs); `0x675c97fa19fa2ece6c81d94cd2ddd6a98fb7c2f6` to `0xcbdb43db8fe65eb841693ba544444f7ebe06c517` (2 of its 2 runs); `0xbe0affe00de6bbdb717d2c7af7f9feb45311320d` to `0x881690382102106b00a99e3db86056d0fc71eee6` (1 of its 9 runs); `0xd340c943ae137ea0bab682a286d1af65e4e39a6b` to `0xa97b857a399b4ef95ee16b0748f4ff78d22284c8` (1 of its 17 runs); `0x12fcee56674f0d17edb05a0da149851a9664a505` to `0x594bdaecc368f6cfa0baebb4c82794090a85fff0` (40 of its 55 runs); `0x6c5a4d4c69e106a653624916aa0af4ded7462915` to `0x8ef4c7a9e79478f47e813b38442db3da5450539e` (1 of its 1 runs); `0xfce3a97b5f1d3403f481903da3679039f522089c` to `0xac7de3aa091df85f80f77af702d9bad48c2a1917` (2 of its 38 runs); `0x0c4bfb585c72ec0ef88f3fc7ff9c0d05438ef9e7` to `0xac7de3aa091df85f80f77af702d9bad48c2a1917` (2 of its 38 runs).

Not the owners', by the first count: `mint` $14,719,596, `0xd25077e95ace6799cae4db31a6bd3ff2058bce8b` $5,770,081, `0x42c1357aaa3243ea30c713cdfed115d09f10a71d` $5,328,494, `0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101` $2,999,231, `0x29ff0f59aed631ecf7d7d69d1a07b1bd29f8dbab` $1,099,715, `0x28666c39d680f6212163f02030b45b0ee3a6e261` $1,080,719, `0xcc323557c71c0d1d20a1861dc69c06c5f3cc9624` $1,013,717, `0xf2e186d6f3cafe17bcc89c50133cfbc2db6cf55a` $959,925.

## 0x3036c6eb847dafbf2f24fff18f4085db74ee574a

Holds $2,782,243 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51` |  | $2,581,442 | $0 | 100 |
| `0x12e5179df245e1a3cdd41c024a4174b3b395155d` |  | $199,802 | $0 | 100 |

Not the owners', by the first count: `0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51` $2,581,442, `0x12e5179df245e1a3cdd41c024a4174b3b395155d` $199,802.

## 0xd61c86320acf6258ebe0b489427c2cd9f9d3c70e

Holds $2,750,768 in priced tokens. Owners' share: 1.4%, 2.2%, 1.4%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x49275d95a46037357a459361a2b193b536b0ca18` |  | $0 | $26,768,048 | 23 |
| `0x9c4955870dcab64f3b57864e4dd278fcd2cf7c69` |  | $22,988,925 | $0 | 0 |
| `0x94405a99976311e9a402ff33eb74a6286b400df1` | owner | $6,327,998 | $0 | 0 |
| `0x9482f3ce35bfa6a7446d467d79b89af4548d242d` |  | $499,987 | $499,870 | 0 |
| `0xd7b288a5896eb939eb5ddc4b817388f633357287` |  | $499,911 | $0 | 0 |
| `0x93a47b9919d69d0c11d61232165b7d682b0497dc` |  | $0 | $249,752 | 0 |
| `0x07fd19b8a2530a63e70d2729118f5aef2d2515d4` |  | $0 | $99,974 | 0 |
| `0xa2de1bb5d39ad8dd0da3ab6c4d8d387d6c94ace7` |  | $46,593 | $0 | 0 |
| `0x1d6d074c711ec1a4d79456eaf7822c8e6c1801e5` |  | $4,999 | $0 | 0 |

Gave an owner most of its ETH: `0x94405a99976311e9a402ff33eb74a6286b400df1` to `0x3278cb03e951e5e2f6b21b72385fef9094ee0644` (39 of its 39 runs).

Not the owners', by the first count: `0x9c4955870dcab64f3b57864e4dd278fcd2cf7c69` $22,988,925, `0xd7b288a5896eb939eb5ddc4b817388f633357287` $499,911, `0xa2de1bb5d39ad8dd0da3ab6c4d8d387d6c94ace7` $46,593, `0x1d6d074c711ec1a4d79456eaf7822c8e6c1801e5` $4,999.

## 0xbc9a9ac7dc36b1706732374bf632ef39fb6efbc3

Holds $2,709,115 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xad2e180019fca9e55cade76e4487f126fd08da34, 0x97468f5c6bb3d23bda8f2e71be823d991cba193c, 0x23292996e6d30c04a21ca8203dccf88cb418395b.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xde0b295669a9fd93d5f28d9ec85e40f4cb697bae` |  | $95,294,178 | $0 | 3891 |
| `0x9ee457023bb3de16d51a003a247baead7fce313d` | owner side | $369,939 | $54,117,489 | 0 |
| `0x64e8a2e23775eccc475a1d270d4ea94db44807b4` |  | $0 | $31,974,353 | 0 |
| `0x66c57bf505a85a74609d2c83e94aabb26d691e1f` |  | $8,663,352 | $0 | 0 |
| `0xd779332c5a52566dada11a075a735b18daa6c1f4` | owner | $521,633 | $7,076,932 | 0 |
| `0x9fc3dc011b461664c835f2527fffb1169b3c213e` |  | $6,001,446 | $1,500,362 | 100 |
| `0x58356d087b60af659f31515774c5f17ae78dbde4` |  | $0 | $7,093,951 | 100 |
| `0xea2efee7c6d7e1f99e6ba9dc9b072c54e8766751` |  | $0 | $3,958,034 | 100 |
| `0x180c5d583c85728df66c920cc0e03cee6dff40ad` |  | $307,897 | $2,822,006 | 0 |
| `0x504985c1ace62378a3f1c6aa19d09be9d35786dc` |  | $0 | $2,230,337 | 0 |
| `0xf6e72db5454dd049d0788e411b06cfaf16853042` |  | $0 | $800,193 | 8414 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $799,793 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $523,310 | $258,968 | 16165 |
| `0x67406f6f75f3bb2ba0deddf2676d3ba6f55c700f` |  | $585,502 | $0 | 100 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $533,703 | $0 | 0 |
| `0x960311a1389eb3c98fc78475d4137962817a2028` |  | $0 | $369,964 | 0 |
| `0xb372a646f7f05cc1785018dbda7ebc734a2a20e2` |  | $0 | $364,858 | 0 |
| `0x21539334f45ac41bd10789942b744a18a4775d6d` |  | $361,066 | $0 | 100 |
| `0xc1b9e91d6d90af70e22ce16bd6c0a1bd1f434925` |  | $112,100 | $112,000 | 327 |
| `0x403a3a81aba974deb4faf20514ae34faf9268e28` |  | $189,583 | $0 | 100 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $6,295 | $153,949 | 3124 |
| `0x36f0530d46395f2cd1b33d3a1a14181ac24c5532` |  | $0 | $121,203 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $101,953 | $0 | 0 |
| `0x4c19290275672cd0a2f5e17f50e45fd54119e57a` |  | $92,477 | $0 | 100 |
| `0xe4266ad68b941b12e8d424ec3a41b8e11ca59019` |  | $76,996 | $0 | 0 |
| `0xa07d75aacefd11b425af7181958f0f85c312f143` |  | $61,984 | $0 | 45 |
| `0x5e14ed9dcee22ba758e8de482301028b261c4a14` |  | $59,244 | $0 | 100 |
| `0x8142d900aab5b5363a6d60e0cfa54110cde8fdd5` |  | $57,398 | $0 | 100 |
| `0x237dee529a47750becdfa8a59a1d766e3e7b5f91` |  | $22,150 | $33,052 | 100 |
| `0x463091f2878063132ebee6179b840111dab492a3` |  | $49,987 | $0 | 100 |

Gave an owner most of its ETH: `0x9ee457023bb3de16d51a003a247baead7fce313d` to `0xd779332c5a52566dada11a075a735b18daa6c1f4` (68 of its 185 runs); `0x6a1517622feb74a242e68a26f423ae38e020a0b1` to `0xad2e180019fca9e55cade76e4487f126fd08da34` (1 of its 1 runs).

Not the owners', by the first count: `0xde0b295669a9fd93d5f28d9ec85e40f4cb697bae` $92,215,206, `0x66c57bf505a85a74609d2c83e94aabb26d691e1f` $8,663,352, `0x9fc3dc011b461664c835f2527fffb1169b3c213e` $4,501,084, `0x67406f6f75f3bb2ba0deddf2676d3ba6f55c700f` $585,502, `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $533,703, `0x21539334f45ac41bd10789942b744a18a4775d6d` $361,066, `0x403a3a81aba974deb4faf20514ae34faf9268e28` $189,583, `0xc1b9e91d6d90af70e22ce16bd6c0a1bd1f434925` $112,100.

## 0x3f305118f4003ec7225e1a5aa486f98eafb4ea21

Holds $2,694,536 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa7374aba99e3c9c2cc224599a17f719bb296a59c` | owner | $3,878,170 | $1,130,447 | 23 |
| `0xdc1e866afade2282ec6b71edafc4ba5e8c93b71f` | owner | $346,723 | $399,910 | 23 |

Not the owners', by the first count: none.

## 0x32e7ff3a316c2764e00a85336538b92b1baed3c2

Holds $2,681,121 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xc5c896d3c5ff2cfe0d9d645356b40668afa3817e.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $9,997,410 | $0 | 6889 |
| `0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9` |  | $0 | $7,296,866 | 100 |
| `0xe0d7397967ba2962dae65683904508b04e1e40a8` |  | $0 | $4,998,705 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $3,499,093 | $0 | 0 |
| `0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552` | owner | $0 | $2,299,404 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $1,655,083 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $1,655,038 | $0 | 0 |
| `0xc29681ab980f5779381194ec75f27c6d742e2120` |  | $999,741 | $0 | 0 |
| `0x8843ca4adfc80e331164c3531585436cce739af1` |  | $999,741 | $0 | 0 |
| `0xe016ec54349e1fdc09c86878f25760ed317a7911` |  | $999,741 | $0 | 0 |
| `0x199b51f2c5f3d0de5d302e6ff11cd454225075d5` | owner | $0 | $999,010 | 0 |
| `0xc0b1a792ca346793a9f1701aaea71f8afa187d7e` |  | $999,010 | $0 | 0 |
| `0x1b8c07350224eff561ff24a59958b230f78ed812` |  | $0 | $749,258 | 0 |
| `0x212ea00386fbffa9a76af472b1d4fb6eec237baf` |  | $0 | $661,179 | 0 |
| `0x3dcb7cfbb431a11cabb6f7f2296e2354f488efc2` |  | $0 | $594,836 | 100 |
| `0x79a2b058f840535ac68bf842adc40d1a6a4be649` |  | $0 | $499,505 | 100 |
| `0xdfc1d8d13688280112c9d6280b823e0e0914de11` |  | $0 | $24,975 | 0 |

Gave an owner most of its ETH: `0x137f31b23f9991df465a1d16eccbcaa11ab9f488` to `0xe1ca83d92317e4cfb506a1d12e82bf52ab597a10` (4 of its 4 runs); `0x199b51f2c5f3d0de5d302e6ff11cd454225075d5` to `0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552` (3 of its 3 runs); `0xc5c896d3c5ff2cfe0d9d645356b40668afa3817e` to `0x87c8de749df2e8f79e92c91f0042e62f13d33945` (1 of its 1 runs).

Not the owners', by the first count: `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $9,997,410, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $3,499,093, `0x28c6c06298d514db089934071355e5743bf21d60` $1,655,083, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $1,655,038, `0xc29681ab980f5779381194ec75f27c6d742e2120` $999,741, `0x8843ca4adfc80e331164c3531585436cce739af1` $999,741, `0xe016ec54349e1fdc09c86878f25760ed317a7911` $999,741, `0xc0b1a792ca346793a9f1701aaea71f8afa187d7e` $999,010.

