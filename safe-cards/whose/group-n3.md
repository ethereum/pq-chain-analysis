# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0xef9992928d07e887b8837a0a0b5764bad06008e4

Holds $2,640,603 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb` |  | $14,318,589 | $33,570,630 | 15623 |
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $33,091,625 | $0 | 209 |
| `0xed9a345bead14787e97abd8501f760b7f951bbf8` |  | $0 | $15,365,515 | 0 |
| `0x38b0c12ab81976e9417d4ebfe2a34db6df22e6ad` |  | $7,435,791 | $7,440,092 | 18095 |
| minted or burned |  | $8,290,485 | $5,649,881 | 0 |
| `0x56250e7df23b7fb54677b39fa671cbd08f0f8eb9` |  | $12,689,439 | $0 | 0 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $7,826,972 | 17575 |
| `0x02912516d49de997db75b9d7858faae59209650b` |  | $3,121,498 | $2,629,720 | 6781 |
| `0x398e07161063fed500909cfad7e8a3b48ac83fcd` |  | $0 | $4,371,174 | 0 |
| `0x7674f46f9403fd38999de498c52f892fabb011dc` |  | $0 | $1,849,721 | 0 |
| `0xaf85af286637a033be7d59ed8cc566afa3309b02` |  | $999,741 | $0 | 13287 |
| `0x069662d2588fcac24b5c209456db965d151556f0` |  | $999,731 | $0 | 21808 |
| `0x3a618e9d4159dff94e90bd6239161de4dd7c0082` |  | $498,006 | $0 | 21808 |
| `0xb236adf0b411ad9d9e20bc85822018e44d8e5869` | owner | $0 | $99,601 | 0 |

Gave an owner most of its ETH: `0xb236adf0b411ad9d9e20bc85822018e44d8e5869` to `0x2628b0bc5e83d7e3c8b9489ff16e4129f658f055` (7 of its 7 runs); `0x1e5dc9532f3e76b57c5d83f1793e440b96f0e428` to `0xf8d1093ee187011dd69ebb181935b99759093ec1` (25 of its 25 runs).

Not the owners', by the first count: `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $33,091,625, `0x56250e7df23b7fb54677b39fa671cbd08f0f8eb9` $12,689,439, `0x38b0c12ab81976e9417d4ebfe2a34db6df22e6ad` $1,305,078.

## 0xcbcdd778aa25476f203814214dd3e9b9c46829a1

Holds $2,452,601 in priced tokens. Owners' share: 5.8%, 0.0%, 5.8%. Former owners: 0x266ee1efedc3ef85186b8f447258ab75d63bb70e, 0x82c4b61923029bf65e1083fd556246f567d5c7cc, 0x0e4b97563723ef7f0a7fde4c7bd3b17a5bf63fbf, 0x1f7a03b70c5448dfd0a2c5a7865169253c2c769b, 0xfbf8084fb81da2e24f9edd821172efef1b74f218, 0x86cbbaeb08861d005fd2147a5123e43e558db167, 0x601767c4ba4134cc2e906ea7cf25eab845152a7c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x036676389e48133b63a802f8635ad39e752d375d` |  | $13,561,785 | $22,828,529 | 2837 |
| `0x9f0491b32dbce587c50c4c43ab303b06478193a7` |  | $11,620,425 | $11,760,102 | 2227 |
| `0x62de59c08eb5dae4b7e6f7a8cad3006d6965ec16` |  | $9,774,507 | $9,789,055 | 2837 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $5,616,646 | $5,596,558 | 16165 |
| `0xdef171fe48cf0115b1d80b88dc8eab59176fee57` |  | $5,159,452 | $5,507,824 | 9978 |
| minted or burned |  | $9,785,527 | $239 | 0 |
| `0x7aad74b7f0d60d5867b59dbd377a71783425af47` | owner | $1,366,448 | $1,418,246 | 0 |
| `0x8e0a538081ba1d7f41b7c594f0a2afe7ae558494` |  | $2,449,851 | $0 | 0 |
| `0xc6160f5bc3c673ac390f11c492e8ed0d0693579a` | owner side | $631,885 | $587,605 | 23 |
| `0x8d5127ab6221f7c99a29294ac5f6a09ed322ac1e` |  | $0 | $90,508 | 100 |
| `0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1` |  | $7,217 | $66,999 | 680 |
| `0x322f2d4bfe8280eeb713b7c51eeba42590c36f78` |  | $0 | $71,696 | 100 |
| `0xe16d6138b1d2ad4fd6603acdb329ad1a6cd26d9f` |  | $67,804 | $0 | 3001 |
| `0x95222290dd7278aa3ddd389cc1e1d165cc4bafe5` |  | $41,019 | $0 | 0 |
| `0x4838b106fce9647bdf1e7877bf73ce8b0bad5f97` |  | $28,046 | $0 | 0 |
| `0xd7de1a7f07d5cf5766d8f9c67b036f6ab554c522` |  | $20,656 | $0 | 2967 |
| `0x95fc37a27a2f68e3a647cdc081f0a89bb47c3012` |  | $11,580 | $0 | 1909 |
| `0x1f9090aae28b8a3dceadf281b0f12828e676c326` |  | $11,032 | $0 | 0 |
| `0xd19d4b5d358258f05d7b411e21a1460d11b0876f` |  | $6,938 | $0 | 2227 |
| `0xdadb0d80178819f2319190d340ce9a924f783711` |  | $3,839 | $0 | 0 |
| `0xcf38409f93a66c1f9e1d9653e51d161ca15ecc7d` |  | $2,519 | $0 | 100 |
| `0x6774bcbd5cecef1336b5300fb5186a12ddd8b367` |  | $2,474 | $0 | 2206 |
| `0xa14ba331237069cbf35c220cfe89da0721948103` |  | $1,277 | $540 | 100 |
| `0xeea1f86ffc483e59861feaa9efb70f8c22167aaa` |  | $0 | $1,542 | 0 |
| `0x8f08b70456eb22f6109f57b8fafe862ed28e6040` |  | $0 | $1,199 | 141 |
| `0x495200e805165747f8eb49f0aa47c4ae3257887a` |  | $0 | $1,052 | 0 |

Gave an owner most of its ETH: `0xcf7bf9d3a485b9c4d4a38d65e4d68e081a585662` to `0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd` (88 of its 412 runs); `0x1f7a03b70c5448dfd0a2c5a7865169253c2c769b` to `0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd` (119 of its 412 runs); `0xa14ba331237069cbf35c220cfe89da0721948103` to `0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd` (3 of its 412 runs); `0x51c59785639cca31c09d0833749e76a5d945c9f3` to `0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd` (3 of its 412 runs); `0x7aad74b7f0d60d5867b59dbd377a71783425af47` to `0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd` (114 of its 412 runs); `0x5db1955f51f892ce1bbef3ecec8a46b85fe75f27` to `0x51c59785639cca31c09d0833749e76a5d945c9f3` (18 of its 284 runs); `0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd` to `0x51c59785639cca31c09d0833749e76a5d945c9f3` (89 of its 284 runs); `0x7c829a56e5a0c6625bcc39b774e18e745a345d67` to `0x7aad74b7f0d60d5867b59dbd377a71783425af47` (8 of its 331 runs); `0xc6160f5bc3c673ac390f11c492e8ed0d0693579a` to `0x7aad74b7f0d60d5867b59dbd377a71783425af47` (52 of its 331 runs); `0xfeef177e6168f9b7fd59e6c5b6c2d87ff398c6fd` to `0x7aad74b7f0d60d5867b59dbd377a71783425af47` (14 of its 331 runs); `0x7ffcbc0b2c43d6e32a5b40fbdea99d2d803f4dd7` to `0x0e4b97563723ef7f0a7fde4c7bd3b17a5bf63fbf` (1 of its 166 runs); `0xd0eb78be2c4021ee64d2a27a60661e4baf5daae9` to `0x0e4b97563723ef7f0a7fde4c7bd3b17a5bf63fbf` (12 of its 166 runs); `0x5082d698b9782d5f8cb4958685f7c410a4d6fdc9` to `0x601767c4ba4134cc2e906ea7cf25eab845152a7c` (6 of its 7 runs).

Not the owners', by the first count: `0x8e0a538081ba1d7f41b7c594f0a2afe7ae558494` $2,449,851, `0x95222290dd7278aa3ddd389cc1e1d165cc4bafe5` $41,019, `0xe16d6138b1d2ad4fd6603acdb329ad1a6cd26d9f` $36,595, `0x4838b106fce9647bdf1e7877bf73ce8b0bad5f97` $28,046, `0xd7de1a7f07d5cf5766d8f9c67b036f6ab554c522` $15,238, `0x95fc37a27a2f68e3a647cdc081f0a89bb47c3012` $11,580, `0x1f9090aae28b8a3dceadf281b0f12828e676c326` $11,032, `0xdadb0d80178819f2319190d340ce9a924f783711` $3,839.

## 0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071

Holds $2,511,258 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x000000dfe832ccd7a4011a1fca34602c9a598353, 0x30ce91eb74e56d0df97c78774b3aca2144f6ad32, 0xb8dcad009e533066f12e408075e10e3a30f1f15a, 0xe61f7f15f91cdb58008caeaea46e2d3f2baff68c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x95b521b4f55a447db89f6a27f951713fc2035f3f` |  | $2,592,456 | $0 | 100 |
| minted or burned |  | $0 | $83,966 | 0 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $82,189 | $0 | 0 |
| `0x47329a1c641841eac56b1e5e443b915d291054d0` |  | $0 | $29,992 | 0 |
| `0x471f5d70810e558a1b701fea936c984fa9583583` |  | $0 | $9,997 | 0 |
| `0x23b5fbcf9dc2c5d5d6fdcd36d2239e6fc3aed2ba` |  | $0 | $9,997 | 0 |
| `0x04ded6c97b5109f8371fabcc9d4e84f927fda84f` |  | $9,997 | $0 | 100 |
| `0x4d8e4bc31d828bc90e1f3395dee3186ca274dae3` |  | $0 | $5,998 | 0 |
| `0x0f9cf861d1c5eb78049544da6ba22bdbae75331f` |  | $0 | $4,999 | 23 |
| `0xe4980fb7e27a20098fe8600b94516b0eeaad33c7` |  | $0 | $2,999 | 0 |
| `0x7119f398b6c06095c6e8964c1f58e7c1baa79e18` |  | $0 | $2,999 | 100 |
| `0x3ab60acafda070d6ce4e0d6a9f147b245a3064ec` |  | $0 | $2,499 | 23 |
| `0x8e0ba2603eac2b1bb9a88074e1deafc63976db89` |  | $0 | $1,999 | 0 |
| `0xff3a9cda493965826a2a38cc3675a478f96bd5e0` |  | $0 | $1,999 | 23 |
| `0x2fb0a6726b0cc2c7b437f45b528322d66248a23a` |  | $0 | $1,999 | 23 |
| `0x3b110c51289cd0021868f7319968e4a874876def` |  | $0 | $1,500 | 23 |

Gave an owner most of its ETH: `0xb2578731f304cf96f1153315b84cf4cd74333d4e` to `0x2c1444892059c28b87b27228359d07eac64cf07a` (2 of its 2 runs); `0x7fea69d107a77b5817379d1254cc80d9671e171b` to `0xcb408b2c5e45e43df0f3b2d665873f805d435598` (8 of its 8 runs).

Not the owners', by the first count: `0x95b521b4f55a447db89f6a27f951713fc2035f3f` $2,592,456, `0x04ded6c97b5109f8371fabcc9d4e84f927fda84f` $9,997.

## 0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6

Holds $2,500,641 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: 0x4024380a7c52328a0bb2b608846dcf2e4621f049, 0x2f2806e8b288428f23707a69faa60f52bc565c17.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $5,417,341 | $4,998,705 | 2400 |
| minted or burned |  | $4,999,253 | $4,999,253 | 0 |
| `0xdb2a2bba2346e79352f5eb612613437bcae8d80f` |  | $4,998,705 | $0 | 100 |
| `0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42` | owner | $2,499,684 | $2,121,218 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,000,265 | $1,999,293 | 16165 |
| `0x86fbaeb3d6b5247f420590d303a6ffc9cd523790` |  | $402,425 | $1,699,560 | 100 |
| `0xa1d56ed0ad6ae1fec48e7da9bcb76f888b66a6af` |  | $0 | $999,741 | 100 |
| `0xf40bcc0845528873784f36e5c105e62a93ff7021` |  | $0 | $788,481 | 100 |
| `0xef92b8af3c92dc87d1526efb195c514608de15b5` |  | $0 | $499,870 | 1345 |
| `0x46cba1e9b1e5db32da28428f2fb85587bcb785e7` | owner side | $288,610 | $0 | 0 |

Gave an owner most of its ETH: `0xf40bcc0845528873784f36e5c105e62a93ff7021` to `0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42` (2 of its 4 runs); `0x46cba1e9b1e5db32da28428f2fb85587bcb785e7` to `0xd31074937b28f65db4eeb243916883e335261650` (8 of its 8 runs).

Not the owners', by the first count: `0xdb2a2bba2346e79352f5eb612613437bcae8d80f` $4,998,705.

## 0x977266df56e36c994fcd59155ce0005ad1901ce3

Holds $2,475,814 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x5e21a71dbf30fc2bf3b2c0874b33adafca312b99.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xefe5f17099b7c68ecd90498540763d3a88f00f85` |  | $0 | $19,053,016 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $10,216,547 | $0 | 0 |
| `0x00000688768803bbd44095770895ad27ad6b0d95` |  | $2,232,460 | $3,807,095 | 519 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $6,005,271 | $0 | 0 |
| `0xa9048585166f4f7c4589ade19567bb538035ed36` |  | $2,250,173 | $0 | 9477 |
| `0x2ad5004c60e16e54d5007c80ce329adde5b51ef5` |  | $2,117,284 | $0 | 7769 |
| `0x3451b6b219478037a1ac572706627fc2bda1e812` |  | $0 | $2,006,743 | 16600 |
| `0x073197fa2656bdaf1ca018b7b333379683b1d8ad` |  | $708,502 | $818,533 | 22016 |
| `0x52c2bc859f5082c4f8c17266a3cd640b5047370e` |  | $0 | $1,258,684 | 45 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $1,233,485 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $1,140,373 | $0 | 0 |
| minted or burned |  | $0 | $1,075,948 | 0 |
| `0x68841a1806ff291314946eebd0cda8b348e73d6d` |  | $1,048,931 | $0 | 0 |
| `0x0dc874fb5260bd8749e6e98fd95d161b7605774d` |  | $999,741 | $0 | 0 |
| `0x7fc7c91d556b400afa565013e3f32055a0713425` |  | $977,376 | $0 | 534 |
| `0x5b93d80da1a359340d1f339fb574bdc56763f995` |  | $826,950 | $0 | 5577 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $549,475 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $169,598 | $377,107 | 16165 |
| `0x3cf63891928b8ceebb81c95426600a18cd59c03f` |  | $458 | $508,755 | 21438 |
| `0x43a59344ab146721d48726420646a65a0d065bd5` |  | $14,985 | $466,396 | 100 |
| `0xf0cf6b2af598c1f2909e148cbc5f5cc7c27b878b` |  | $216,796 | $249,503 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $462,131 | $0 | 0 |
| `0xdfbba77754699f56723e42429705edb73e9940ba` |  | $449,554 | $0 | 0 |
| `0x4af210f7bb3bcbb8a0613a4237a0211ad8ff94db` |  | $449,554 | $0 | 0 |
| `0x6980a47bee930a4584b09ee79ebe46484fbdbdd0` |  | $208,990 | $239,580 | 10318 |
| `0x6a50353e2b7f2f96a7c5680c51b9f32565b04195` |  | $227,284 | $183,586 | 21155 |
| `0x4105bd1e5345b3fcbef0357753cedb1f90a0152b` |  | $399,896 | $0 | 100 |
| `0xfdb46e0e4318ce8e720e586e69f602bc93903b1e` |  | $399,896 | $0 | 100 |
| `0xe6b1de575e7e610889ea21024834e120f92033a3` |  | $123,394 | $265,262 | 9746 |
| `0x2d5805a423d6ce771f06972ad4499f120902631a` |  | $0 | $386,796 | 8491 |

Gave an owner most of its ETH: `0x0f8a5076a56b7ecd761562551fad11df631447b2` to `0x441104c2e2de26933995be733b5a7c2a6f792474` (23 of its 23 runs); `0x5e21a71dbf30fc2bf3b2c0874b33adafca312b99` to `0x314c102ca53d0b0f9f5544e02b3d39d8b8541612` (9 of its 191 runs); `0xda019d6fe4253fc49e51b640e7b674c92384081a` to `0x314c102ca53d0b0f9f5544e02b3d39d8b8541612` (91 of its 191 runs); `0xa883bab59671716970603506298f38acf5f3d34c` to `0x5e21a71dbf30fc2bf3b2c0874b33adafca312b99` (19 of its 19 runs).

Not the owners', by the first count: `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $10,216,547, `0x28c6c06298d514db089934071355e5743bf21d60` $6,005,271, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $1,233,485, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $1,140,373, `0x68841a1806ff291314946eebd0cda8b348e73d6d` $1,048,931, `0x0dc874fb5260bd8749e6e98fd95d161b7605774d` $999,741, `0x5041ed759dd4afc3a72b8192c143f72f4724081a` $549,475, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $462,131.

## 0x1825377ece03098f35951e9600cf3a3cf718bebf

Holds $3,335,083 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $9,596,826 | $7,091,353 | 0 |
| `0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9` |  | $9,341,008 | $146,952 | 100 |
| `0x989aeb4d175e16225e39e87d0d97a3360524ad80` |  | $0 | $6,542,570 | 13397 |
| `0x17f9682c9cd1a448b31c0428f1d0783ed13a9fa3` |  | $1,933,510 | $3,841,613 | 23635 |
| `0x460638e6f7605b866736e38045c0de8294d7d87f` |  | $1,971,786 | $2,751,653 | 23635 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,239,026 | $2,152,873 | 16165 |
| `0xf403c135812408bfbe8713b5a23a04b3d48aae31` |  | $3,915,694 | $0 | 14398 |
| `0x08780fb7e580e492c1935bee4fa5920b94aa95da` |  | $873,267 | $1,834,300 | 6859 |
| `0x52f541764e6e90eebc5c21ff570de0e2d63766b6` |  | $816,253 | $189,654 | 5623 |
| `0x9a9e2e70919c75d80aaaa1d483c46cdbb8ac4d1b` |  | $0 | $889,606 | 23635 |
| `0xae82194c82983c1f5aadac8938297116e6f94620` |  | $0 | $889,506 | 137 |
| `0x651d909f20f800f76974a493101965931c174878` |  | $56,411 | $683,009 | 137 |
| `0x3f04b65ddbd87f9ce0a2e7eb24d80e7fb87625b5` |  | $0 | $398,053 | 1338 |
| `0xdbdc1ef57537e34680b898e1febd3d68c7389bcb` |  | $199,537 | $0 | 10859 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $199,537 | 287 |
| `0x2584e8b0616b3e750492c9629a3b27679c410cb9` |  | $0 | $143,845 | 17363 |
| `0xf368868d253d7f956529ee55515fea250c67e890` |  | $66,766 | $0 | 6875 |
| `0x7ee5f33e36988070a8e265a0f28a91514f45f630` |  | $48,869 | $0 | 6875 |
| `0x93b4b9bd266ffa8af68e39edfa8cfe2a62011ce0` |  | $30,703 | $0 | 10098 |

Gave an owner most of its ETH: `0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9` to `0xf0daaa720286868c8c7b235f450429c197cd579b` (2 of its 2 runs).

Not the owners', by the first count: `0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9` $9,335,732, `0xf368868d253d7f956529ee55515fea250c67e890` $4,700.

## 0x3662c87d6a08f9011aaad7281a23a31cf8bf14a6

Holds $2,421,302 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $6,452,328 | $4,031,452 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $4,091,734 | $4,263,895 | 2400 |
| `0x3b66890289366175c360c1f0e1bafae06276ba03` |  | $4,998,705 | $0 | 100 |
| `0xb897408d019ce7c8c780d85e967520659c929d3b` |  | $0 | $2,653,312 | 100 |
| `0x433d5b175148da32ffe1e1a37a939e1b7e79be4d` |  | $0 | $2,153,524 | 2227 |
| `0x4a8364a38cd1f98dbb69485d857221710bdb1dfc` |  | $1,076,768 | $999,741 | 21999 |
| `0xe202c3c05a94bbf887a179a6d7d98fb606dbc50e` |  | $1,076,663 | $0 | 100 |
| `0xc9499006a149c553d18171747ed19aa7c6dd19e2` |  | $0 | $999,741 | 21999 |
| `0x954eb0064628d8f2a1557ba7d3bfaa85cdf68830` |  | $0 | $65,052 | 0 |
| `0x85ce52b2a18ab80f984f6460eac55b92c358d38b` |  | $0 | $44,993 | 0 |
| `0x5083cf0dfcc186ca2c7119522c9006b8b1023981` |  | $0 | $35,811 | 0 |
| `0x64e62a0f03e0935f5799c55ee69834a43e15c8f2` |  | $0 | $11,505 | 0 |
| `0x8120bfbfdddc17bf81f08c0c2b243375a33672cc` |  | $0 | $8,798 | 0 |
| `0xe2cc777d59b4d354ff1d55add7579726d04430c0` |  | $0 | $4,499 | 0 |
| `0x47fa78beb96fa9311f616a5edaf1c6b97e599735` |  | $0 | $2,999 | 0 |

Gave an owner most of its ETH: `0xfb7ee73bb3d926ab6dfd79eb65fc59ecb2aa481f` to `0x452b36fccd5bc8e49d9c7237c1133a186868ba6b` (58 of its 58 runs).

Not the owners', by the first count: `0x3b66890289366175c360c1f0e1bafae06276ba03` $4,998,705, `0xe202c3c05a94bbf887a179a6d7d98fb606dbc50e` $1,076,663.

## 0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89

Holds $2,794,541 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe682d4164eb5f81485cedfd72b0b67e69f88065f.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $32,330,062 | $13,336,208 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $13,162,402 | $13,108,164 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $26,269,696 | 2972 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $9,674,574 | $9,681,995 | 16165 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $13,161,528 | $0 | 0 |
| `0xbf83db4a8598c32c82a0e9d3071d7dd6c6db445b` |  | $11,001,805 | $5,234 | 100 |
| `0xc7125da07a7110049ecc68f43bf10de4d45ca84e` |  | $8,705,623 | $0 | 0 |
| `0xeb085ed113c64e41dc5f148db6cb33006a149696` |  | $0 | $8,138,070 | 0 |
| `0x4e41488c19cd35eb4de3083fc3e204854c75c86a` |  | $3,030,234 | $3,030,234 | 5705 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $3,006,656 | $3,003,967 | 5176 |
| `0xd4f480965d2347d421f1bec7f545682e5ec2151d` |  | $0 | $5,348,614 | 225 |
| `0x78f35ad85a1c706342b8355f1e41806836d6209b` |  | $1 | $4,998,706 | 0 |
| `0x8b4b2d80d5bfefd37957fa9aa3979ff11a228831` |  | $0 | $4,498,846 | 0 |
| `0x7a7de491e1be5287874904e2b7c8488249a4d0a9` |  | $2,537,292 | $0 | 2919 |
| `0x85cc1b74fc95abb6b9b6060c56334ba3e4b88ed4` |  | $0 | $1,677,451 | 19330 |
| `0x4864dcfa317b29e13e6caa04b5c37f24c79a465e` |  | $0 | $1,606,159 | 19330 |
| `0x9487bd5a3b16ecb5f3184453e3ee75b800141648` |  | $543,356 | $0 | 2840 |
| `0xa8bd3b21291ace53927b35563fc80615919e63d7` |  | $0 | $541,879 | 19330 |
| `0xcb177d123658d5b5656d7c08719b1bb1ed9dbd19` |  | $376,236 | $0 | 100 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $349,909 | 287 |
| `0xc5f938a8ef5f3bf9e72f5aa094baf5e03f4727d3` |  | $275,105 | $0 | 23999 |
| `0x4a5067c3ff1abb7449244025b0e37feaf77d8e3e` |  | $266,007 | $0 | 23999 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $199,947 | $0 | 209 |
| `0x3c53fae231ad3c0408a8b6d33138bbff1caec330` |  | $53,850 | $0 | 23999 |
| `0xaf1eb00adbce1ae105aded67d4e89adcf7d89f50` |  | $37,269 | $0 | 0 |
| `0x140a0dd94a2777b258b786fc307746b636f1d219` |  | $0 | $32,179 | 0 |
| `0x13285bcbc27f92b47b4edb99d744c07b48c977c0` |  | $24,380 | $0 | 23999 |
| `0xe4b4911ef30922eebd9b97d3c88a86a905ca40f9` |  | $21,004 | $0 | 23 |
| `0x313826e7029fdf742f3076741ed220e0e7b4968d` |  | $19,516 | $0 | 23999 |
| `0x028b9d961e6ff7335a926637e55b3cf9ffbe0d7c` |  | $0 | $12,997 | 0 |

Gave an owner most of its ETH: `0x1fa9b63bc8a82f8994e54981652f3d7a4443662b` to `0xd34f0795bd6fbfdc0b0639994d4000c026dfae3e` (25 of its 80 runs); `0xc1b591fc2d133c410f0a9f5469d9be1b0894e0d1` to `0xd34f0795bd6fbfdc0b0639994d4000c026dfae3e` (5 of its 80 runs); `0xcb177d123658d5b5656d7c08719b1bb1ed9dbd19` to `0xd34f0795bd6fbfdc0b0639994d4000c026dfae3e` (1 of its 80 runs); `0xb90701a4e08f3f5c79c950e6bf34805e1fa844e8` to `0x653c5cf419d47c389ed35c33b71841c00846dbe6` (17 of its 17 runs); `0xd34f0795bd6fbfdc0b0639994d4000c026dfae3e` to `0x1fa9b63bc8a82f8994e54981652f3d7a4443662b` (2 of its 23 runs).

Not the owners', by the first count: `0xbf83db4a8598c32c82a0e9d3071d7dd6c6db445b` $11,001,795, `0xc7125da07a7110049ecc68f43bf10de4d45ca84e` $8,705,623, `0xcb177d123658d5b5656d7c08719b1bb1ed9dbd19` $376,236, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $199,947, `0x2e966c978e4ae08b93bf3e3e11b38d5b4c1c1444` $71,292.

## 0x6ada17fd28c8c274fa919dd107e83992202e62b5

Holds $2,187,317 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xf232f4539ba4d30d5f2761b4682a8bd2d6cf8b30.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0efe6928d46f2d30b99ddfcf723aac2e102c0766` |  | $19,782,491 | $0 | 0 |
| `0xfb933739061eef47b9cce4e9d657bdd164af0525` |  | $0 | $11,788,318 | 0 |
| `0x84d62de2b7f5925e5fba8fbed2adacd726913950` |  | $0 | $5,994,523 | 0 |
| `0x675dfd6055e4c8b2d2646c5ab6e01bb936b74fd6` |  | $2,187,317 | $1,999,510 | 0 |

Gave an owner most of its ETH: `0xf232f4539ba4d30d5f2761b4682a8bd2d6cf8b30` to `0x5104a5c66f8049e4123e5b1855950b3306a4331d` (4 of its 4 runs); `0xe9f65edd4d0a7520eafc860af49bbe1535ffe8c2` to `0xf232f4539ba4d30d5f2761b4682a8bd2d6cf8b30` (3 of its 3 runs).

Not the owners', by the first count: `0x0efe6928d46f2d30b99ddfcf723aac2e102c0766` $19,782,491, `0x675dfd6055e4c8b2d2646c5ab6e01bb936b74fd6` $187,807.

## 0x3fa8165eb6b16e0fb49d5063e06997015659489c

Holds $2,174,497 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xf6f9ebaab16417fcec375c5f06ed31da2f868291, 0x133d52b5e41566eb59402b30d8a524ea3a5294b7, 0xbdbcf7393780f8d0ba3f25ae3ab1ce8f8938430a.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $5,557,531 | $5,548,023 | 0 |
| `0x91fd8c7a5fda7d52ab41bbe423eedd3a65d64500` |  | $5,548,023 | $0 | 2206 |
| `0xabe79b5004f0738c38017633d81654eaef3b416d` |  | $2,044,854 | $2,044,854 | 808 |
| `0x4b7a4bae15b049f84f2806ea7297fcd3702ac82b` |  | $0 | $2,315,881 | 808 |
| `0x5ab263160a116decc6bab1361fc55a3be62e2338` |  | $1,119,534 | $1,119,534 | 808 |
| `0xb8b0aed0a1ce913183665b71bd9653fe378f2230` |  | $0 | $1,022,184 | 837 |
| `0x1689c22ed5435e49071cfc208d1ac6f2a2274490` |  | $0 | $50,489 | 17051 |
| `0x87b8e462080fa443a06d2bb119adb3828c407d78` |  | $26,774 | $0 | 2938 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $26,771 | 287 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $23,475 | $0 | 0 |
| `0x047d41f2544b7f63a8e991af2068a363d210d6da` |  | $0 | $23,475 | 2227 |
| `0x547df397f432159c3368471904af29c7710ae272` |  | $0 | $5,105 | 0 |
| `0x3d9310f8937f8da40cc01a3d4d73523e61409391` |  | $5,105 | $0 | 45 |
| `0x9eb0ba9722f2f60ef87e569628ec99f952974307` |  | $4,922 | $0 | 837 |
| `0xca696a05c61e6aa9c062599eeb14e1fe50e0258c` |  | $0 | $3,894 | 1107 |
| `0x2dbadd4231770cb5a76fffc8ef95892475bffd02` |  | $3,894 | $0 | 6394 |

Gave an owner most of its ETH: `0xbdbcf7393780f8d0ba3f25ae3ab1ce8f8938430a` to `0x62c6dd231c84ec829d79bea8d5cb1f9031787ca1` (1 of its 1 runs); `0xdd77c787f2f89c71791d6630b926701f98f2e735` to `0xfadeb32029bc61ecaf035e66e0e453fc30f4368d` (6 of its 6 runs); `0xcf4d8a4e069800842b3c227b4bdc0a2373005ab8` to `0x133d52b5e41566eb59402b30d8a524ea3a5294b7` (15 of its 15 runs); `0xfc7090c8b94ab794ae96bc5d5825d09a96f7aa06` to `0xbdbcf7393780f8d0ba3f25ae3ab1ce8f8938430a` (14 of its 22 runs).

Not the owners', by the first count: `0x91fd8c7a5fda7d52ab41bbe423eedd3a65d64500` $5,548,023, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $23,475, `0x3d9310f8937f8da40cc01a3d4d73523e61409391` $5,105.

## 0x9d9588c082634fd4c7f54cb0243d6792cfd7b4c4

Holds $2,164,411 in priced tokens. Owners' share: 0.6%, 0.9%, 0.6%. Former owners: 0xf06ca72527f03ecfc4adc282e6dde1e77c736bca, 0x5c5b552a4cd686e95b33be6757d02fdb887a1898, 0x1cc7886dc211ca66682a31dba166717c7d244e29, 0x15fd788be85ae9248efb682184d9cbf044d057bf, 0x4663687aeb4d6e1f453ffb86b9fc696b714ffd72, 0xe444174bbeb1af35e227709e9ecde9d98e9b85e3.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x5f65f7b609678448494de4c87521cdf6cef1e932` |  | $26,728,116 | $0 | 6529 |
| `0x9416fd2bc773c85a65d699ca9fc9525f1424df94` |  | $24,963,395 | $1,000,741 | 0 |
| minted or burned |  | $14,591,953 | $8,110,289 | 0 |
| `0xb5e4d21240e9356cafc3a1261d10383f62dfc24e` |  | $3,299,055 | $13,240,464 | 0 |
| `0x8052a415caf33d83c7567c72f2c1c9c181c1ea15` |  | $6,017,290 | $9,012,714 | 100 |
| `0x2faf487a4414fe77e2327f0bf4ae2a264a776ad2` |  | $7,177,840 | $0 | 0 |
| `0xc4db5db4c8945c120b0425a68435b2a15852e611` |  | $999,041 | $5,753,163 | 0 |
| `0xafa22a799d39e06d7d3c542f8eaf8261c6d9076d` |  | $0 | $6,019,010 | 0 |
| `0x9e1131173178a66fd128bc501e4ff70921cf84df` |  | $0 | $5,998,496 | 0 |
| `0x2f12c0be8122847b0242db98394bdc9eef33c46b` |  | $618,547 | $4,699,307 | 100 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $5,251,171 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $5,012,895 | $0 | 0 |
| `0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9` |  | $2,349,292 | $2,549,339 | 11660 |
| `0x67cf27657c1b674976e795998f7a07e6eeb2e688` |  | $4,598,808 | $0 | 0 |
| `0x1b20b200a78c6068ce5ea96226d1b53e0a119202` |  | $0 | $4,322,403 | 0 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $4,007,942 | $0 | 0 |
| `0x9ae647173530cc9e8d8d1af9aef3e127a6ccfb43` |  | $0 | $3,998,964 | 45 |
| `0x4c75599ff0fe9b8dfb0e493a44a0f987b50f4daf` |  | $0 | $3,799,016 | 0 |
| `0xc1dd3f011290f212227170f0d02f511ebf57e433` |  | $1,921,019 | $1,799,534 | 11660 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $3,180,438 | $0 | 0 |
| `0xd8988ea9048ce14c43128bc0becad52815e91ca6` | owner side | $0 | $3,166,248 | 0 |
| `0x5ad44564533d095861244ae765a41671dadcc7f2` |  | $3,081,946 | $0 | 0 |
| `0xbda73a0f13958ee444e0782e1768ab4b76edae28` |  | $0 | $2,999,223 | 0 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $2,997,030 | $0 | 0 |
| `0x3fda25f27211a138adf211f4c060f2149674be6d` |  | $2,797,612 | $0 | 3575 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $2,518,348 | $0 | 0 |
| `0x40ea1688c45b0624a5a0550a27ae5e1957b7031d` |  | $0 | $2,308,159 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $2,226,311 | $0 | 0 |
| `0x4bdcbd2c93efc24a2b801a7ab17cafa15c61a002` |  | $2,197,822 | $0 | 0 |
| `0x5eaff7af80488033bc845709806d5fae5291eb88` |  | $1,024,948 | $1,080,921 | 0 |

Gave an owner most of its ETH: `0xbd146d2ee341b74d2825f8ab07e068e9449deb81` to `0x2ad0b29fa3f5a19f08ac1c71c14757228a3d0a69` (47 of its 47 runs); `0x1cc7886dc211ca66682a31dba166717c7d244e29` to `0xbd146d2ee341b74d2825f8ab07e068e9449deb81` (23 of its 157 runs); `0x5c5b552a4cd686e95b33be6757d02fdb887a1898` to `0xbd146d2ee341b74d2825f8ab07e068e9449deb81` (30 of its 157 runs); `0xd8988ea9048ce14c43128bc0becad52815e91ca6` to `0xe444174bbeb1af35e227709e9ecde9d98e9b85e3` (43 of its 43 runs).

Not the owners', by the first count: `0x9416fd2bc773c85a65d699ca9fc9525f1424df94` $23,963,386, `0x5f65f7b609678448494de4c87521cdf6cef1e932` $23,441,668, `0x2faf487a4414fe77e2327f0bf4ae2a264a776ad2` $7,177,840, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $5,251,171, `0x28c6c06298d514db089934071355e5743bf21d60` $5,012,895, `0x67cf27657c1b674976e795998f7a07e6eeb2e688` $4,598,808, `0x55fe002aeff02f77364de339a1292923a15844b8` $4,007,942, `mint` $3,308,508.

## 0xd050536f4292169f5b4972453d50e05cd87e072c

Holds $2,258,272 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe5818d70a9b5aed2bfde4e41fbcb07dd80f8fc84, 0xcacd65b3095be84739a0536821d0d190220bfb03.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $5,696,011 | $3,837,529 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $2,500,371 | $2,497,625 | 2400 |
| `0x52aa899454998be5b000ad077a46bbe360f4e497` |  | $1,322,195 | $2,147,736 | 4462 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,541,715 | $1,561,185 | 16165 |
| `0xb5f7391cfc4167c0de346de4370f76c16d6222ad` |  | $2,497,625 | $0 | 0 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $1,025,227 | 287 |
| `0xf007476bb27430795138c511f18f821e8d1e5ee2` |  | $354,249 | $349,737 | 3861 |
| `0x9487bd5a3b16ecb5f3184453e3ee75b800141648` |  | $492,381 | $0 | 2840 |
| `0xa8bd3b21291ace53927b35563fc80615919e63d7` |  | $0 | $490,259 | 19330 |
| `0x4e68ccd3e89f51c3074ca5072bbac773960dfa36` |  | $0 | $146,143 | 22142 |
| `0x96dcb9501bcc8128b7683980a63250448ea5334b` |  | $0 | $122,391 | 19330 |
| `0x57ad75cb236700b17a6b70603567496c08d9a7b1` |  | $0 | $99,901 | 0 |
| `0xd4f480965d2347d421f1bec7f545682e5ec2151d` |  | $0 | $77,141 | 225 |
| `0x13285bcbc27f92b47b4edb99d744c07b48c977c0` |  | $76,594 | $0 | 23999 |
| `0x112cca7dd98fd26ff3cc8b873d15ee217eac8fc1` |  | $75,206 | $0 | 23999 |
| `0x5e572498e9f83650f0ff24194999bddb4b390928` |  | $66,972 | $0 | 23999 |
| `0xe5818d70a9b5aed2bfde4e41fbcb07dd80f8fc84` | former owner | $1 | $10,307 | 0 |
| `0xab52f8c11e72d00d4f717a657378ef9b8bf7c2b6` |  | $1,723 | $1,715 | 20076 |

Gave an owner most of its ETH: `0xe5818d70a9b5aed2bfde4e41fbcb07dd80f8fc84` to `0x352b916e959dd6ee0f1c42f582ecc65eec13a239` (27 of its 27 runs); `0x0858aa66dfcba0a3e29dc817d42d0aeff613b113` to `0xcacd65b3095be84739a0536821d0d190220bfb03` (1 of its 1 runs).

Not the owners', by the first count: `0xb5f7391cfc4167c0de346de4370f76c16d6222ad` $2,497,625.

## 0xc847273d66496c2a4550306f98c7f94f164965c1

Holds $2,124,026 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76` |  | $2,124,026 | $1,999,472 | 3861 |
| `0xb8c7d4c91c2f9a4e996e31a5294449f513c4984a` | owner | $1,999,472 | $0 | 0 |

Not the owners', by the first count: none.

## 0xacc3470885332e670cd05f74a77c75db37db714d

Holds $2,097,539 in priced tokens. Owners' share: 0.6%, 0.6%, 0.6%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $7,301,699 | $3,162,582 | 0 |
| `0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0` |  | $1,746,188 | $3,584,397 | 708 |
| `0x5eaff7af80488033bc845709806d5fae5291eb88` |  | $0 | $3,594,127 | 0 |
| `0xff8cb5905574932f2e360f4f1d52bda0792ca423` |  | $0 | $3,522,292 | 0 |
| `0xec0ba205b2d233de34cf505dcfc1a5eda2f00518` | owner side | $3,287,780 | $10 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $3,002,379 | $0 | 209 |
| `0x5307338ab09c324cf29092503964ed1b0307d982` |  | $0 | $2,993,773 | 0 |
| `0xd39dcc71c2ba9d4934f1fe3b0de67e127203bbaf` |  | $1,321,716 | $293,997 | 100 |
| `0xafb17072ec07dc1497126ec80c969e1734676568` |  | $7,326 | $997,319 | 0 |
| `0xb6949dba9782d02f1ecbc117744d3c524124a611` |  | $999,741 | $0 | 100 |
| `0x80e49d1bdce8f80c38e88dd5c4c004ddb9b4e887` |  | $750,078 | $0 | 708 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $632,440 | $0 | 2400 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $631,982 | $0 | 0 |
| `0x96d3240954648405fa5a7d8cf2a91b882d67fde9` |  | $337,742 | $0 | 100 |
| `0xf007476bb27430795138c511f18f821e8d1e5ee2` |  | $161,964 | $155,944 | 3861 |
| `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` |  | $143,306 | $0 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $48,711 | $0 | 0 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $20,838 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $12,300 | $0 | 0 |
| `0xc5eb8b5a6174ee544b17dac58a694e3d37963dea` |  | $0 | $5,856 | 0 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $4,416 | $0 | 0 |
| `0x000000000004444c5dc75cb358380d2e3de08a90` |  | $1,430 | $1,430 | 24009 |
| `0x828af292868fb7d6424d3e142e5dbd45a4c0b351` |  | $0 | $1,666 | 100 |
| `0x5bcdd6b1fc9f8488503d86e9f73172efdd69533f` |  | $0 | $1,079 | 0 |

Gave an owner most of its ETH: `0xec0ba205b2d233de34cf505dcfc1a5eda2f00518` to `0x9c8573a683dea8b7251913e008168cf94dda1491` (24 of its 24 runs).

Not the owners', by the first count: `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $3,002,379, `0xd39dcc71c2ba9d4934f1fe3b0de67e127203bbaf` $1,027,719, `0xb6949dba9782d02f1ecbc117744d3c524124a611` $999,741, `0x28c6c06298d514db089934071355e5743bf21d60` $631,982, `0x96d3240954648405fa5a7d8cf2a91b882d67fde9` $337,742, `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` $143,306, `0x18e296053cbdf986196903e889b7dca7a73882f6` $48,711, `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $20,838.

## 0x09f0fb4405e4445849519511a407e68f697d1822

Holds $2,467,617 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,987,916 | $1,952,960 | 16165 |
| minted or burned |  | $3,308,630 | $37,340 | 0 |
| `0x47dfd0c8eee949748c1d5cb6b695a4aba5fe7379` |  | $2,074,581 | $0 | 2840 |
| `0xfd9aa51f530369ff5024bc3f6d6f3a00a789f94a` |  | $0 | $2,055,807 | 19330 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $2,044,125 | 287 |
| `0xcafeaa466736ac01e0ac9ca72644bef348694731` |  | $2,001,595 | $0 | 869 |
| `0xe1886be2ba8b2496c2044a77516f63a734193082` |  | $0 | $1,400,918 | 133 |
| `0x09abbe423fedee2332caea4117093d7d9b017cf5` |  | $430,042 | $0 | 100 |
| `0x90b70c407f1077f8eb92bf423b44cd92329b737a` |  | $207,468 | $0 | 23999 |
| `0xcafea9fdd3697990ae9e004182c4f89c05bccaa2` |  | $0 | $30,417 | 869 |
| `0xcafea91714e55756c125b509274ede9bc91697cb` |  | $0 | $10,139 | 908 |
| `0x678abcd506ad0997d87b265727f77991dac7268d` |  | $0 | $10,138 | 100 |
| `0x5407381b6c251cfd498ccd4a1d877739cb7960b8` |  | $0 | $4,149 | 859 |
| `0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6` |  | $2,365 | $0 | 17155 |
| `0x51c51e651df6db7f1a6f54a8d6ad4bf89b73412c` |  | $1,022 | $0 | 0 |

Gave an owner most of its ETH: `0xfc64382c9ce89ba1c21692a68000366a35ff0336` to `0x9063a2c78afd6c8a3510273d646111df67d6cb4b` (8 of its 8 runs).

Not the owners', by the first count: `0xcafeaa466736ac01e0ac9ca72644bef348694731` $1,976,745, `0x09abbe423fedee2332caea4117093d7d9b017cf5` $430,042.

## 0xecf80de3c931e9c4c1ea2ee8243c5b42a57f8012

Holds $2,022,489 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $2,940,668 | $0 | 0 |
| `0xb38c71199d7b480a8febadeeff59e5516338bcf6` |  | $0 | $999,741 | 0 |
| `0x49d3cde03813ee32dfd47f6aa3957d5f9cbab985` |  | $0 | $970,464 | 1853 |
| `0x68215b6533c47ff9f7125ac95adf00fe4a62f79e` |  | $696,309 | $0 | 1853 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $499,870 | $0 | 0 |
| `0x5c238daf0b25228d3983c1a9f70572ccee1fa333` |  | $0 | $196,439 | 957 |
| `0xd15fe25ed0dba12fe05e7029c88b10c25e8880e3` |  | $56,349 | $0 | 1780 |
| `0x0461bd693cae49be9d030e5c212e080f9c78b846` |  | $0 | $56,338 | 0 |
| `0x1e0fd66753198c7b8ba64edee8d41d8628bf20d7` |  | $52,119 | $0 | 2227 |

Gave an owner most of its ETH: `0x42b0d93760ebe38eb1de76ea29294aa862265b8b` to `0x948bb396d24b0ec4bb9aa2247a0d5feac9c41a91` (17 of its 20 runs).

Not the owners', by the first count: `mint` $999,741, `0x55fe002aeff02f77364de339a1292923a15844b8` $499,870.

