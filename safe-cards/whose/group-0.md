# Who paid into these Safes, and the owners' share of what they hold today

Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x59c0e3962cca19ee24132565a21e4be1adf96ee6

Holds $7,473,192 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xec29d28ea16e52bf8c282413def90f0ed7575f0d` | owner | $9,605,720 | $2,040,951 | 23 |
| minted or burned |  | $3,724,816 | $1,778,857 | 0 |
| `0x000000000004444c5dc75cb358380d2e3de08a90` |  | $1,491,271 | $1,504,079 | 24009 |
| `0x99cd4ec3f88a45940936f469e4bb72a2a701eeb9` |  | $1,732,167 | $0 | 163 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $0 | $1,732,167 | 170 |
| `0xd0a61f2963622e992e6534bde4d52fd0a89f39e0` |  | $0 | $1,378,586 | 3693 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $681,924 | $683,290 | 16165 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $593,784 | $593,783 | 5176 |
| `0x7ad5ffa5fdf509e30186f4609c2f6269f4b6158f` |  | $0 | $600,059 | 155 |
| `0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b` |  | $595,069 | $0 | 11660 |
| `0x9d39a5de30e57443bff2a8307a4256c8797a3497` |  | $0 | $593,784 | 17299 |
| `0xb92fe925dc43a0ecde6c8b1a2709c170ec4fff4f` |  | $0 | $35,991 | 4720 |
| `0xa55c6f256f68a302a5ce2c84d85f0c2707781bde` |  | $0 | $9,997 | 0 |

Gave an owner most of its ETH: `0xec29d28ea16e52bf8c282413def90f0ed7575f0d` to `0x81fefc1e44680085de547c0c7b210d05a6f69856` (14 of its 33 runs).

Not the owners', by the first count: none.

## 0x7b3d008828d9bde126104e75c559750e093ddea9

Holds $4,098,840 in priced tokens. Owners' share: 55.6%, 57.0%, 50.4%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $25,412,670 | $20,413,633 | 0 |
| `0xb576765fb15505433af24fee2c0325895c559fb2` |  | $10,007,960 | $0 | 21808 |
| `0xba98fc35c9dfd69178ad5dce9fa29c64554783b5` |  | $5,003,625 | $5,003,569 | 366 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $10,005,780 | 17575 |
| `0x6a000f20005980200259b80c5102003040001068` |  | $10,001,253 | $0 | 24562 |
| `0x000010036c0190e009a000d0fc3541100a07380a` |  | $0 | $10,000,873 | 4431 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $4,999,913 | $4,999,037 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $9,998,618 | 2972 |
| `0x9cfd5c45334201f50156a923c93a4a64a857b19b` | owner | $5,424,665 | $3,918,858 | 23 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $4,999,581 | $0 | 0 |
| `0x562d92ab5c980f446c84f8d55e631a4f144e82ba` |  | $1,792,333 | $900,767 | 0 |
| `0x33747621ad715d974a48d88dee0d1e781866d19a` |  | $1,732,899 | $900,767 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $2,027,097 | $0 | 0 |
| `0xb84d5823fd58d8fe2d09b8e7e502cc0ad9d003e6` |  | $0 | $900,767 | 0 |
| `0xa5434e7a6bb3151814a900e76816701caa547360` |  | $0 | $900,767 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $381,703 | $381,402 | 16165 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $445,935 | $0 | 0 |
| `0x60687783ce8c9329e7f9d2f053296f5a5ca1eaee` |  | $176,619 | $0 | 100 |
| `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` |  | $16,943 | $0 | 231 |

Not the owners', by the first count: `0x18e296053cbdf986196903e889b7dca7a73882f6` $2,027,097, `0x562d92ab5c980f446c84f8d55e631a4f144e82ba` $891,567, `0x33747621ad715d974a48d88dee0d1e781866d19a` $832,132, `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $445,935, `0x60687783ce8c9329e7f9d2f053296f5a5ca1eaee` $176,619, `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` $16,943.

## 0x8dee8780383cc4b426ba398b82df636c4ad55a34

Holds $1,307,570 in priced tokens. Owners' share: 27.0%, 32.9%, 14.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $4,612,362 | $4,822,250 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $4,561,195 | $4,621,486 | 16165 |
| `0x738d14e97b07a0a2be5959360f324ae7ea29c059` | owner | $1,473,483 | $1,518,107 | 0 |
| `0xd4f480965d2347d421f1bec7f545682e5ec2151d` |  | $0 | $2,368,337 | 225 |
| `0xc8cf6d7991f15525488b2a83df53468d682ba4b0` |  | $1,297,255 | $478,053 | 793 |
| `0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d` |  | $886,639 | $882,353 | 163 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $1,554,261 | 287 |
| `0xa780d7f775b4eff6846a8c28981f086bc6a7d637` |  | $1,379,878 | $0 | 2919 |
| `0xc9499006a149c553d18171747ed19aa7c6dd19e2` |  | $564,919 | $538,262 | 21999 |
| `0x68907104c3a36283b195745e15ce1a74313496b0` | owner | $508,342 | $525,227 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $484,044 | $483,329 | 2400 |
| `0x6c96de32cea08842dcc4058c14d3aaad7fa41dee` |  | $742,975 | $205,154 | 2739 |
| `0xd9b2cb2fbad204fc548787ef56b918c845fcce40` |  | $412,766 | $412,766 | 13298 |
| `0xf007476bb27430795138c511f18f821e8d1e5ee2` |  | $403,879 | $399,008 | 3861 |
| `0xa3222357a0eccf60c73606170be6c99adecb59b3` |  | $799,364 | $0 | 2438 |
| `0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0` |  | $499,505 | $299,703 | 16575 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $437,257 | $199,961 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $637,205 | 2972 |
| `0x092901e2abfcaf95205cb7708f9254da7af2b9e9` |  | $509,521 | $99,901 | 0 |
| `0x5ab22e9c360807f16dfa34ad5c589055d2871a5b` |  | $304,740 | $299,703 | 21999 |
| `0x9487bd5a3b16ecb5f3184453e3ee75b800141648` |  | $533,980 | $0 | 2840 |
| `0x6be2f55816efd0d91f52720f096006d63c366e98` |  | $0 | $517,903 | 2227 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $17 | $515,669 | 17575 |
| `0xdcd0f5ab30856f28385f641580bbd85f88349124` |  | $502,719 | $0 | 283 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $499,869 | $0 | 209 |
| `0xd1074e0ae85610ddba0147e29ebe0d8e5873a000` |  | $0 | $498,847 | 7514 |
| `0x6402d60bee5e67226f19cfd08a1734586e6c3954` |  | $0 | $482,853 | 257 |
| `0xa4fc2c65643b67ffdbf5cb0b528a10e771f1f159` |  | $474,310 | $0 | 0 |
| `0xce13e39534082fcf8f13f6d84e6d95414d14271e` |  | $229,106 | $226,918 | 21808 |
| `0xbe3d4ec488a0a042bb86f9176c24f8cd54018ba7` |  | $439,069 | $0 | 14966 |

Gave an owner most of its ETH: `0x3b46d4eae964768920588226d2b6d0d35f7cfe30` to `0x68907104c3a36283b195745e15ce1a74313496b0` (38 of its 69 runs); `0x758999603db817ddc4b8121431c204eaa80fe9e9` to `0x68907104c3a36283b195745e15ce1a74313496b0` (9 of its 69 runs).

Not the owners', by the first count: `0xdcd0f5ab30856f28385f641580bbd85f88349124` $502,719, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $499,869, `0xa3222357a0eccf60c73606170be6c99adecb59b3` $499,610, `0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0` $499,505, `0xa4fc2c65643b67ffdbf5cb0b528a10e771f1f159` $474,310, `0x092901e2abfcaf95205cb7708f9254da7af2b9e9` $409,620, `0x28c6c06298d514db089934071355e5743bf21d60` $324,911, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $209,829.

## 0x10cb02ff58492ed4358a1b7087721546fe9ff864

Holds $1,511,161 in priced tokens. Owners' share: 8.4%, 4.4%, 4.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $4,089,112 | $4,393,934 | 16165 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $1,388,679 | $2,771,384 | 5428 |
| minted or burned |  | $2,701,378 | $507,534 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $898,603 | $788,153 | 3124 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $531,015 | $531,410 | 2497 |
| `0xa88f0329c2c4ce51ba3fc619bbf44efe7120dd0d` |  | $417,601 | $414,984 | 1269 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $410,593 | $411,096 | 2400 |
| `0x45312ea0eff7e09c83cbe249fa1d7598c4c8cd4e` |  | $408,020 | $407,654 | 15254 |
| `0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb` |  | $654,288 | $0 | 15623 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $531,410 | 17575 |
| `0x97a4335cf4eeebfbcac81a1a803511cd79bbe099` | owner | $251,520 | $247,270 | 0 |
| `0x36c2abab95f9aacd4b05d65b89890e29d6382611` |  | $216,108 | $215,745 | 10725 |
| `0x2c7c98a3b1582d83c43987202aeff638312478ae` |  | $207,343 | $207,477 | 23635 |
| `0xfd4a4922d1afe70000ce0ec6806454e78256504e` |  | $194,838 | $190,896 | 4904 |
| `0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7` |  | $151,403 | $149,961 | 1367 |
| `0xc824a08db624942c5e5f330d56530cd1598859fd` |  | $145,441 | $146,289 | 2001 |
| `0xba1333333333a1ba1108e8412f11850a5c319ba9` |  | $138,530 | $138,554 | 24538 |
| `0x0f7ae28de1c8532170ad4ee566b5801485c13a0e` |  | $265,393 | $0 | 3758 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $258,557 | $0 | 0 |
| `0x5e362eb2c0706bd1d134689ec75176018385430b` |  | $193,905 | $0 | 1159 |
| `0x64338fd8e7b1918b4a806a175e26ed152b3d0b7b` |  | $94,791 | $93,903 | 7295 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $187,745 | $0 | 0 |
| `0xb92fe925dc43a0ecde6c8b1a2709c170ec4fff4f` |  | $184,528 | $0 | 4720 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $171,314 | 5176 |
| `0xb185d98056419029dae7120ecbefa0dbc12c283a` |  | $0 | $148,440 | 2837 |
| `0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5` |  | $0 | $126,336 | 680 |
| `0x38b0c12ab81976e9417d4ebfe2a34db6df22e6ad` |  | $0 | $124,004 | 18095 |
| `0x4c74cca483a278bcb90aea3f8f565e56202d82b2` |  | $0 | $113,922 | 19938 |
| `0xac20dba743cdcd883f6e5309954c05b76d41e080` |  | $113,809 | $0 | 8281 |
| `0x4e68ccd3e89f51c3074ca5072bbac773960dfa36` |  | $0 | $112,825 | 22142 |

Gave an owner most of its ETH: `0x775fa87b3e79e1940f267ad31e3afb5821522290` to `0x7162cf0816af1dac08dd7653b78e7aac4440596e` (74 of its 142 runs).

Not the owners', by the first count: `mint` $673,486, `0x83c41363cbee0081dab75cb841fa24f3db46627e` $258,557, `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $187,745, `0x0f7ae28de1c8532170ad4ee566b5801485c13a0e` $180,744, `0xac20dba743cdcd883f6e5309954c05b76d41e080` $113,809, `0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7` $101,406, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $98,143, `0x62425cd6bdcb6bfe51558ea465b063486b70dc9f` $97,795.

