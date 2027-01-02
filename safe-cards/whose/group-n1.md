# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c

Holds $134,037,544 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: 0x28b70da822f9d14e1697632216ce308292a53c31, 0xa1983cbbb1706c42c9cfcab60a28afc9ee74ae8c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x28b70da822f9d14e1697632216ce308292a53c31` | former owner | $98,196,000 | $0 | 0 |
| `0x645e162b759c3d258fee72f2a7bcc0f4007210aa` | owner | $35,841,540 | $21,821 | 0 |
| `0x533806b821ec94091228d7d34e697b93bb79f8f6` |  | $21,821 | $0 | 0 |

Gave an owner most of its ETH: `0x2dd6c209a50a0bdeea5c5b2d2d0e8ec3587c0be8` to `0x28b70da822f9d14e1697632216ce308292a53c31` (1 of its 3 runs).

Not the owners', by the first count: `0x533806b821ec94091228d7d34e697b93bb79f8f6` $21,821.

## 0x7d0a9493edecf7112486319e0fdba72fc7a62468

Holds $137,696,028 in priced tokens. Owners' share: 99.3%, 99.3%, 99.3%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $150,900,403 | $12,796,566 | 0 |
| `0x000000000000c9b3e2c3ec88b1b4c0cd853f4321` |  | $13,116,758 | $0 | 2938 |
| `0x719c47071bea36fd2b2287bbe6efa872a594fb78` |  | $0 | $3,446,702 | 9815 |
| `0xbcb76036c703ea46710bc7995a71ed00334f98b0` |  | $0 | $2,010,857 | 0 |
| `0xf19c433c6b288e487b767595886321f89a3cbf17` |  | $2,005,291 | $0 | 100 |
| `0xe96be8875bd0a076ca0e0c741110368901598bf0` |  | $0 | $1,260,709 | 0 |
| `0xe58aa11a1ad425b12b4a3155124245cd36da4f5e` |  | $0 | $1,129,727 | 0 |
| `0x4f5923fc5fd4a93352581b38b7cd26943012decf` |  | $0 | $815,124 | 2400 |
| `0x7f2e54d53258dc45b8581f11f924075146608d19` |  | $0 | $711,772 | 23 |
| `0x8c9dd530ed5cb5a7479a352c4eacaa1b3a75924f` |  | $0 | $655,487 | 0 |
| `0xd745cab50d742c99da317f0af9d8b6f0f5b177e9` |  | $0 | $432,479 | 0 |
| `0xd2305803ca7821e4e5c3bcaed366ad7de9f13739` |  | $0 | $340,399 | 0 |
| `0x0685a8edc6c454a56f5334ea234537d197facef4` |  | $0 | $330,802 | 0 |
| `0x6b4d1789d01cdce75c6e7008507b67b9cdb502ee` |  | $0 | $271,613 | 0 |
| `0x5c0642fe68fc72cf03f676b28faf5cf97cc0b265` |  | $0 | $265,349 | 0 |
| `0x7c7565ad321ad3df118738fb16ea3bfd416334de` |  | $0 | $198,472 | 23 |
| `0xde00951ad0403da43e1cb9c19fc994027a878a9f` |  | $0 | $188,675 | 0 |
| `0xaf9b98d2acde5f13eaeaeb0101273cdfa86dcc95` |  | $0 | $182,843 | 0 |
| `0xa8a8842ad6fd33d7cc3aaf2f82c87e732097aac6` |  | $0 | $167,097 | 100 |
| `0x0115234bfcec27f2f477125ab8b014f2a0c4f33b` |  | $0 | $160,707 | 0 |
| `0xdeb042dd6fe678f24e0046f00d75aec75e3755a1` |  | $0 | $138,210 | 23 |
| `0xcf0a12cbd8088fc5f84ad431e71787157041cd69` |  | $0 | $134,468 | 0 |
| `0xada66e3d530fb2febab1da1e6a1b0404b922a6e2` |  | $0 | $95,724 | 0 |
| `0xa05e21550eb86462388783047da318d2de20bbda` |  | $0 | $91,015 | 0 |
| `0xe9bdc2cea4ef6df4cdb3f76936b717e065d482b5` |  | $85,649 | $0 | 100 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $85,649 | 5176 |
| `0xe83c9be2a0377258ef0d6975de8952bfb4489b35` |  | $0 | $83,086 | 0 |
| `0xc87374d34e66289005324ae0457fca898e823c68` |  | $0 | $81,513 | 0 |
| `0x01b8bcced8b5530a08a0cf3604d62406b273b006` |  | $0 | $79,874 | 0 |
| `0x6d9012ea00bcf482ae69fd96009703dd7a49d8dc` |  | $0 | $70,096 | 0 |

Gave an owner most of its ETH: `0x66ac7223048037826e12cef9a848199e31aefabe` to `0xeac6a75e19beb1283352d24c0311de865a867dab` (11 of its 24 runs).

Not the owners', by the first count: `0xf19c433c6b288e487b767595886321f89a3cbf17` $2,005,291, `0xe9bdc2cea4ef6df4cdb3f76936b717e065d482b5` $85,649, `0xd0ec8cc7414f27ce85f8dece6b4a58225f273311` $38,606.

## 0xc0fc0c608355a78091d28604315b9d86332ba52d

Holds $105,544,976 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x442e949480f71c066bfe1486d7ede88abb51d555` |  | $97,927,425 | $48,939 | 100 |
| `0xa7162993da4890a039298f6f13dd1a89a6e95988` |  | $10,928,951 | $10,928,951 | 0 |
| `0xc62f63c683dddc98e25919a7ac8195d7fa08f7fb` |  | $3,678,150 | $3,267,148 | 0 |
| `0xff91002bdc85d531daa994f5904c070d8fd21a25` |  | $3,644,328 | $3,262,460 | 0 |
| `0x2913fbd03bfe33fceca60f9ab15b3446f352e68e` |  | $3,644,328 | $3,262,460 | 0 |
| `0x4cca6901dffe108e1cc119f2f3f5634c6f36f620` |  | $3,644,328 | $3,262,460 | 0 |
| `0x36f03c3ef22d245779ab26286a0d7fbb17e3b76c` |  | $3,644,328 | $3,262,460 | 0 |
| `0x1d66ded096a9c44c371aac22d42b8e41a22bac44` |  | $3,644,328 | $3,262,460 | 0 |
| `0x0a6ac13d2856b80b20db327b7d5927ed53cc846c` |  | $3,644,328 | $3,262,460 | 0 |
| `0xbb92a1f9bff935c861457ea8eae9bf91764976f1` |  | $3,644,328 | $3,262,460 | 0 |
| `0xd0b6434dd8ab90b32b255b9544fdc1f75ed24b84` |  | $3,644,328 | $3,262,460 | 0 |
| `0x7b3150319b05fb01cb58df236aa85f434a2c878b` |  | $3,644,328 | $3,262,460 | 0 |
| `0x5f41d1021bd58b592f8fedbf05e0c8ce9956d94f` |  | $3,644,328 | $3,262,460 | 0 |
| `0x4932d23bf7d4dfb795c24e0dfd171dd4ce1442c1` |  | $3,644,328 | $3,262,460 | 0 |
| `0x483457b7a6df2690bb8dfc7c514035d248c13b9b` |  | $3,644,328 | $3,262,460 | 0 |
| `0x13f0a7d13195ef2a8ee74f718e1244cade66f700` |  | $3,644,328 | $3,262,460 | 0 |
| `0x76d8912abf8076c61014579bd2add7dc35ee05b4` |  | $3,644,328 | $3,262,460 | 0 |
| `0x8fb542331d1b8b25a0513dac31b08a0460662016` |  | $3,644,328 | $3,262,460 | 0 |
| `0x624d857243f158bb10bc41c3390a36e71cfc7770` |  | $3,644,328 | $3,262,460 | 0 |
| `0xadabf0023d11851de89ed74b05e459ac692f2e76` |  | $3,644,328 | $3,262,460 | 0 |
| `0x528bcff4000f48f39969eb64f7e54d3d31fa701e` |  | $3,644,328 | $3,262,460 | 0 |
| `0x1cf654a1f1e9cb87bd824dfcc334d2f497e640be` |  | $3,644,328 | $3,262,460 | 0 |
| `0xa3f79c135ddedb161ab2881929e825d23fcefcdd` |  | $3,262,460 | $3,262,460 | 0 |
| `0x894edefc1dc1ba7b2d6e0b101a9d4346037d8279` |  | $3,262,460 | $3,262,460 | 0 |
| `0xa69f115c56f3e6613c82fcedeeb2b362a1af8e88` |  | $3,262,460 | $3,262,460 | 0 |
| `0x9af877b40a59b09ee396d536d41a04ec1cccf009` |  | $3,262,460 | $3,262,460 | 0 |
| `0x739fad32f8769d9b754d978f3ed8a3a1bb81dbbc` |  | $3,262,460 | $3,262,460 | 0 |
| `0x12c9eb48eecbf6ac15bc96dcabbd202c6558be1f` |  | $3,262,460 | $3,262,460 | 0 |
| `0x3d25d0b3db26db52517d06ae7148abddfa745051` |  | $3,262,460 | $3,262,460 | 0 |
| `0x6341ef5918c721d30c0f6ab7241b95406b201fc3` |  | $3,262,460 | $3,262,460 | 0 |

Not the owners', by the first count: `0x442e949480f71c066bfe1486d7ede88abb51d555` $97,878,485, `0xc62f63c683dddc98e25919a7ac8195d7fa08f7fb` $3,267,148, `0xff91002bdc85d531daa994f5904c070d8fd21a25` $3,262,460, `0x2913fbd03bfe33fceca60f9ab15b3446f352e68e` $3,262,460, `0x4cca6901dffe108e1cc119f2f3f5634c6f36f620` $3,262,460, `0xa3f79c135ddedb161ab2881929e825d23fcefcdd` $3,262,460, `0x36f03c3ef22d245779ab26286a0d7fbb17e3b76c` $3,262,460, `0x1d66ded096a9c44c371aac22d42b8e41a22bac44` $3,262,460.

## 0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5

Holds $62,075,815 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x5396d21ae11c22600f81ad1375bb9c295a494197, 0xbe17e59f61d86fdbba15213ddff55d7d821a1d7b, 0x60ae15b70d10e6f7f27d846e93222cdd5a2e475e, 0x643dbbc80bb5432f646fedfa4091a9b205e87ae4, 0x15983d9130c72eb252156f0b2e9d01f6bdff1f44, 0xfbe49a82cb2bff6fa4c2b1f0d165a5e1175aac83.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $60,882,815 | $61,697,741 | 16165 |
| minted or burned |  | $110,512,409 | $5,586,508 | 0 |
| `0xa38ee4a24886fee6f696c65a7b26ce5f42f73f68` |  | $790,359 | $51,070,695 | 0 |
| `0x71e4f98e8f20c88112489de3dded4489802a3a87` |  | $35,637,813 | $0 | 100 |
| `0x435664008f38b0650fbc1c9fc971d0a3bc2f1e47` |  | $11,619,436 | $11,202,681 | 22142 |
| `0xc2921134073151490193ac7369313c8e0b08e1e7` |  | $0 | $19,975,312 | 23635 |
| `0x9da8e89993f8a2b6fbd97771093988936b74e26f` |  | $0 | $18,688,832 | 45 |
| `0x83f20f44975d03b1b09e64809b757c47f942beea` |  | $0 | $15,064,352 | 10925 |
| `0x4423198f26764a8ce9ac8f1683c476854c885d9d` |  | $5,645,920 | $5,649,050 | 100 |
| `0xa2af0b03aaf167cfc9624c6ef587581b6fcced92` |  | $9,997,516 | $0 | 100 |
| `0xfa0ba3bb8a4b3c798f89d6bbd90a6fde3c09153f` |  | $9,997,410 | $0 | 0 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $5,321,981 | $0 | 0 |
| `0xa6077dff066a87cf65d521e9c8a836c7088a4086` |  | $0 | $5,215,753 | 0 |
| `0x32b24247cbce7c17b0017a2159a9fa481f401b16` |  | $3,236,713 | $0 | 0 |
| `0xf0d4c12a5768d806021f80a262b4d39d26c58b8d` |  | $998,079 | $999,741 | 14642 |
| `0x1d0e26eec8a093e54c8da09fd0ba839047dec2d3` |  | $168,997 | $0 | 0 |

Gave an owner most of its ETH: `0x4e705ab9850f904058ea9ac86a4cdfd00d0a4b6a` to `0x99682f56f4cccf61bd7e449924f2f62d395e1e45` (5 of its 8 runs); `0x3aa3fd1b762cac519d405297ce630bed30430b00` to `0x99682f56f4cccf61bd7e449924f2f62d395e1e45` (3 of its 8 runs); `0x54d0d64f7326b128959bf37ed7b5f2510656a471` to `0x5396d21ae11c22600f81ad1375bb9c295a494197` (1 of its 1 runs); `0x19bcc1039684e2dbcc1ade0e260caeb88a903d45` to `0xbe17e59f61d86fdbba15213ddff55d7d821a1d7b` (3 of its 20 runs); `0x29a99f7fe080f72223dad48d5e1e86670a984326` to `0xbe17e59f61d86fdbba15213ddff55d7d821a1d7b` (1 of its 20 runs); `0x32a12e3f8b1e1f521bb4fbc47ca473d10d0477de` to `0xbe17e59f61d86fdbba15213ddff55d7d821a1d7b` (5 of its 20 runs); `0xa2af0b03aaf167cfc9624c6ef587581b6fcced92` to `0x643dbbc80bb5432f646fedfa4091a9b205e87ae4` (1 of its 16 runs); `0x796ee28ce42bf7bd43a09acd43fad0aacd7c3b29` to `0x643dbbc80bb5432f646fedfa4091a9b205e87ae4` (5 of its 16 runs); `0xe7a9db2d1781aec9d5de0aa17c31efc987c14b96` to `0x15983d9130c72eb252156f0b2e9d01f6bdff1f44` (5 of its 13 runs).

Not the owners', by the first count: `0x71e4f98e8f20c88112489de3dded4489802a3a87` $35,637,813, `0xa2af0b03aaf167cfc9624c6ef587581b6fcced92` $9,997,516, `0xfa0ba3bb8a4b3c798f89d6bbd90a6fde3c09153f` $9,997,410, `0x55fe002aeff02f77364de339a1292923a15844b8` $5,321,981, `0x32b24247cbce7c17b0017a2159a9fa481f401b16` $3,236,713, `0xa38ee4a24886fee6f696c65a7b26ce5f42f73f68` $790,359, `0x1d0e26eec8a093e54c8da09fd0ba839047dec2d3` $168,997, `mint` $47,200.

## 0x3a1fa847e2e69e278c6bfca618a59fdcf5923214

Holds $56,936,639 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xbdbcf7393780f8d0ba3f25ae3ab1ce8f8938430a, 0xf0c442e4237fce13946a7e84020867b76174ec8f.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1f3c54ec74f1a5c0bc19af04dadfa1a677231ac9` |  | $81,558,662 | $0 | 100 |
| `0x28b70da822f9d14e1697632216ce308292a53c31` |  | $0 | $24,549,000 | 0 |
| `0x533806b821ec94091228d7d34e697b93bb79f8f6` |  | $295 | $73,647 | 0 |

Gave an owner most of its ETH: `0xfc7090c8b94ab794ae96bc5d5825d09a96f7aa06` to `0xbdbcf7393780f8d0ba3f25ae3ab1ce8f8938430a` (2 of its 3 runs).

Not the owners', by the first count: `0x1f3c54ec74f1a5c0bc19af04dadfa1a677231ac9` $81,558,662.

## 0x7860c40ea085a2b4c275900def5f894570b452d1

Holds $56,364,634 in priced tokens. Owners' share: 22.5%, 22.4%, 16.3%. Former owners: 0xe1edbb8b335796cbd12d0bdecc5d85cb66041895.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3aaaf43a1f8d327fdf24dc93654eb17e319883c5` |  | $49,738,320 | $0 | 2973 |
| `0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad` |  | $49,734,384 | $0 | 0 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $16,708,582 | $29,635,055 | 287 |
| `0x000000000000c9b3e2c3ec88b1b4c0cd853f4321` |  | $0 | $40,008,035 | 2938 |
| `0x3695b8a5ceb4dae4663a33fb943cd9418b561886` | owner | $5,007,956 | $23,675,298 | 0 |
| `0xd50f540d738dca5b043ea93bfae38bdcbf685aad` |  | $8,991,321 | $9,005,868 | 23635 |
| minted or burned |  | $9,371,762 | $7,927,503 | 0 |
| `0x1c44f9be658bde68e7b4091e9bd349fc64724450` |  | $13,239,777 | $0 | 2973 |
| `0xbb6c90c3e3944d94258874647b0cc209f1edd7ef` |  | $8,721,162 | $0 | 23 |
| `0x000000000004444c5dc75cb358380d2e3de08a90` |  | $3,299,651 | $3,312,455 | 24009 |
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $5,738,413 | $0 | 209 |
| `0x9ed655c8906ddfcb8b74777850599036dfdc65d4` |  | $0 | $2,439,268 | 0 |
| `0x01c5245287b3961fe120247f502ef561348ff14b` |  | $0 | $496,452 | 0 |
| `0x8f10b468b06c6fd214b65f87778827f7d113f996` |  | $58,610 | $58,038 | 13529 |
| `0xd59ad5ddf3137c5cc974c5eb5fed541c573c094f` |  | $0 | $49,569 | 0 |
| `0x690ce8913005210281b674191b3be87148ea12f4` |  | $25,154 | $0 | 23999 |
| `0x2377a9febe8325b1def13655ea30b7747c2d6b92` |  | $23,308 | $0 | 225 |
| `0x096fbee7b8dfb88993a94c6145211163d2616245` |  | $13,360 | $0 | 0 |
| `0x84183d35960914bad14fa272372861664df329e2` |  | $3,379 | $0 | 23999 |
| `0xd8e8f3bca4a41e1d643296f45601b852b7bc0e03` |  | $0 | $1,083 | 100 |

Gave an owner most of its ETH: `0x3695b8a5ceb4dae4663a33fb943cd9418b561886` to `0xa8e7b8169c0eb9587002c42135e9c35394fc7807` (15 of its 15 runs).

Not the owners', by the first count: `0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad` $49,734,384, `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $5,738,413, `0x096fbee7b8dfb88993a94c6145211163d2616245` $13,360, `0x1c44f9be658bde68e7b4091e9bd349fc64724450` $1,067.

## 0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb

Holds $30,779,955 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x72be8c14b7564f7a61ba2f6b7e50d18dc1d4b63d` |  | $0 | $76,933,748 | 100 |
| `0xe61fdd2b8acd599d1a0ba0cfbeffffe46d26a222` |  | $69,981,866 | $0 | 100 |
| `0x03dba3d5b7375ed76f4399f8f8d9ad95d29d03d2` |  | $0 | $64,983,162 | 45 |
| `0x61ba2aeb34def1ad2cefd2a5fb81bb4300eef851` |  | $45,628,068 | $0 | 100 |
| `0xf396d2c13852c061ecad19d65b6df0a8ce6a4a56` |  | $42,448,881 | $0 | 100 |
| `0xa9b4768a8df3727acc81b5a6834a62fce9d3525c` |  | $14,510,873 | $0 | 100 |
| minted or burned |  | $5,125,881 | $0 | 0 |
| `0x93358db73b6cd4b98d89c8f5f230e81a95c2643a` |  | $0 | $4,998,705 | 15400 |

Not the owners', by the first count: `0xe61fdd2b8acd599d1a0ba0cfbeffffe46d26a222` $69,981,866, `0x61ba2aeb34def1ad2cefd2a5fb81bb4300eef851` $45,628,068, `0xf396d2c13852c061ecad19d65b6df0a8ce6a4a56` $42,448,881, `0xa9b4768a8df3727acc81b5a6834a62fce9d3525c` $14,510,873.

## 0xe6f8ad24367c1038ad1ce15af72a62408ba33c46

Holds $20,993,859 in priced tokens. Owners' share: 41.9%, 41.3%, 21.7%. Former owners: 0x2e3f737c67a28b136119ef8a1c61f22e3da4a676.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf9862efc1704ac05e687f66e5cd8c130e5663ce2` |  | $74,692,769 | $149,650,163 | 100 |
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $140,246,510 | $0 | 209 |
| `0xb98cd8c868cf00cea934977dbe4ac090e808fb87` | owner | $23,751,336 | $58,144,319 | 0 |
| `0x7a27f9586d0895f045b80b3fb1d9d6ef4d54e9bc` |  | $41,270,745 | $40,144,272 | 0 |
| `0x38b0c12ab81976e9417d4ebfe2a34db6df22e6ad` |  | $22,616,033 | $27,141,898 | 18095 |
| `0xe8d8bb57edf69e4daf806ba60bf2658c81eb91db` |  | $19,212,940 | $17,841,778 | 0 |
| `0xda6977ebdd0ad90c93be11c48fff9950123ef997` |  | $17,496,194 | $17,455,575 | 8612 |
| minted or burned |  | $17,076,878 | $17,025,789 | 0 |
| `0x162c92aaca2825b3763a9bc5d8fbf52f5f902ab5` |  | $21,087,562 | $12,065,737 | 100 |
| `0x8f10b468b06c6fd214b65f87778827f7d113f996` |  | $15,264,500 | $12,300,187 | 13529 |
| `0x0d178ce047041cc3b200d5d8a3af2c7745535af1` |  | $11,777,546 | $10,452,564 | 100 |
| `0x02912516d49de997db75b9d7858faae59209650b` |  | $1,242,089 | $16,951,465 | 6781 |
| `0xaf85af286637a033be7d59ed8cc566afa3309b02` |  | $12,085,411 | $0 | 13287 |
| `0x6ab536bc3d486cfb0b4b59f4054c1071009720ef` |  | $5,507,215 | $5,168,686 | 100 |
| `0x309215856eb38409bc4869e8c61df05299383dc1` |  | $6,759,956 | $2,964,732 | 23 |
| `0x3cda13cdab0c80339980721822689d998eca761a` |  | $0 | $9,151,350 | 8612 |
| `0x1ecb6d03b5dda3696f40643c3099cd172dfc1c87` |  | $4,572,869 | $3,893,247 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $4,607,425 | $3,839,115 | 16165 |
| `0xe4add34164ce1483de2699a11dc7a9f26bbac08a` |  | $0 | $8,111,898 | 23 |
| `0xd6754e8e1b01487fb70e8bd68204bcd7faaa7f7b` |  | $4,433,799 | $3,640,931 | 0 |
| `0xb099426b5e80c5b2b66cc0d8ac918f41962af456` |  | $2,680,155 | $2,647,147 | 0 |
| `0xc50965e638cf07fb735d48d40c53c8e64c2add7c` |  | $2,193,218 | $2,198,179 | 0 |
| `0xb00fe7a3e0eaa061de1f74af0d48de97c244f58d` |  | $2,173,078 | $2,134,463 | 0 |
| `0x000000000004444c5dc75cb358380d2e3de08a90` |  | $1,987,014 | $1,992,024 | 24009 |
| `0x5a246aa358a73d8dca2654c25b23b21e928ecfa5` |  | $1,984,726 | $1,725,208 | 0 |
| `0x069662d2588fcac24b5c209456db965d151556f0` |  | $3,631,871 | $0 | 21808 |
| `0xc42c921e05e335768878de6484ef0767443845d7` |  | $0 | $3,362,682 | 9929 |
| `0x6fd468b71b19cca12e19be0795e2996dfd5fbc97` |  | $1,523,651 | $1,511,429 | 0 |
| `0x865481b9338baf7fc6cc1e501c3c39eecd620d36` |  | $0 | $2,941,778 | 0 |
| `0x2ab07a623a2fe2dce950f1a9012de8f201b4d512` |  | $1,468,272 | $1,462,621 | 8356 |

Gave an owner most of its ETH: `0xb98cd8c868cf00cea934977dbe4ac090e808fb87` to `0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e` (69 of its 131 runs); `0xf9862efc1704ac05e687f66e5cd8c130e5663ce2` to `0xb98cd8c868cf00cea934977dbe4ac090e808fb87` (51 of its 711 runs).

Not the owners', by the first count: `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $140,246,510, `0xf9862efc1704ac05e687f66e5cd8c130e5663ce2` $19,705,662, `0x162c92aaca2825b3763a9bc5d8fbf52f5f902ab5` $9,848,748, `0x309215856eb38409bc4869e8c61df05299383dc1` $3,795,224, `0x7a27f9586d0895f045b80b3fb1d9d6ef4d54e9bc` $3,121,155, `0xb099426b5e80c5b2b66cc0d8ac918f41962af456` $2,680,155, `0xe8d8bb57edf69e4daf806ba60bf2658c81eb91db` $2,261,108, `0xd6754e8e1b01487fb70e8bd68204bcd7faaa7f7b` $1,940,838.

## 0x37b0779a66edc491df83e59a56d485835323a555

Holds $17,769,844 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x0442cc5bbfbc4b7dc3a14f9766c21c82b45f0024.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad` |  | $74,304,755 | $0 | 0 |
| `0x72f9ff713d4b5879e4debc0ede6791a9ffcb8219` |  | $0 | $53,951,305 | 0 |
| `0xf9862efc1704ac05e687f66e5cd8c130e5663ce2` |  | $10,267,727 | $30,017,751 | 100 |
| `0xa433a1cd15073eeb3adf1a9619065a5de8a3b55e` |  | $10,406,505 | $9,858,929 | 100 |
| `0xa6ae5034c6b944f70928bcc39fca31e7635deb95` |  | $7,321,275 | $12,568,736 | 100 |
| minted or burned |  | $10,760,534 | $7,751,864 | 0 |
| `0x5c697433e214b1a6d7a2ddd4cdca1505c98f75f1` |  | $15,896,349 | $0 | 5503 |
| `0xfa82580c16a31d0c1bc632a36f82e83efef3eec0` |  | $7,752,433 | $7,747,434 | 1853 |
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $12,298,297 | $0 | 209 |
| `0xafeb95def3b2a3d532d74dabd51e62048d6c07a4` |  | $5,267,025 | $5,265,262 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $5,058,356 | $5,059,040 | 16165 |
| `0x48aab8e359e305a2c98edb041b063810dac25c2f` |  | $0 | $8,816,019 | 0 |
| `0x45312ea0eff7e09c83cbe249fa1d7598c4c8cd4e` |  | $2,689,079 | $2,689,498 | 15254 |
| `0x309215856eb38409bc4869e8c61df05299383dc1` |  | $0 | $3,510,336 | 23 |
| `0xe1b96555bbeca40e583bbb41a11c68ca4706a414` |  | $0 | $2,993,629 | 23635 |
| `0x9e244a9e83436349e98192e59178ff370dba1e89` |  | $0 | $1,798,034 | 0 |
| `0xa3a331bd8ad8122c3fce2a1ea2de4d0dde267bac` |  | $1,089,797 | $0 | 100 |
| `0xeac884968195b69e90d9657cb291fc0e791bc2ad` |  | $992,743 | $0 | 23 |
| `0x1b5ebf6503832c3d86efe011d28d1e8d5a1c2241` |  | $805,190 | $0 | 23 |
| `0x41507b994e17f1f8a182f614eaaddfc190032f67` |  | $56,235 | $0 | 100 |
| `0x0442cc5bbfbc4b7dc3a14f9766c21c82b45f0024` | former owner | $19,986 | $19,958 | 0 |
| `0xdef1fa4cefe67365ba046a7c630d6b885298e210` |  | $3,996 | $0 | 100 |
| `0xd9bfcf94e012a3894a82b699f2162ec69b1b85df` | owner side | $2,099 | $0 | 0 |

Gave an owner most of its ETH: `0xb98cd8c868cf00cea934977dbe4ac090e808fb87` to `0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e` (7 of its 44 runs); `0xe6f8ad24367c1038ad1ce15af72a62408ba33c46` to `0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e` (22 of its 44 runs); `0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e` to `0xb98cd8c868cf00cea934977dbe4ac090e808fb87` (12 of its 38 runs); `0xe689f793882a9fbf80b26ee16f530076e0130311` to `0x0442cc5bbfbc4b7dc3a14f9766c21c82b45f0024` (1 of its 4 runs); `0xd9bfcf94e012a3894a82b699f2162ec69b1b85df` to `0x0442cc5bbfbc4b7dc3a14f9766c21c82b45f0024` (3 of its 4 runs).

Not the owners', by the first count: `0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad` $74,304,755, `0x5c697433e214b1a6d7a2ddd4cdca1505c98f75f1` $15,896,349, `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $12,298,297, `0xa433a1cd15073eeb3adf1a9619065a5de8a3b55e` $5,494,446, `0xafeb95def3b2a3d532d74dabd51e62048d6c07a4` $1,284,311, `0xa3a331bd8ad8122c3fce2a1ea2de4d0dde267bac` $1,089,797, `0xeac884968195b69e90d9657cb291fc0e791bc2ad` $992,743, `0x1b5ebf6503832c3d86efe011d28d1e8d5a1c2241` $805,190.

## 0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed

Holds $15,978,081 in priced tokens. Owners' share: 41.0%, 32.3%, 41.0%. Former owners: 0xca99d15986e0e72b8ec1bb6dd10a650fa62b080e, 0xe9e7c669bf7755fbc3dfee866a302195c8a52b38, 0xab328dfcbcfd32dc44bf0ddfcb8c8c8f816e7295, 0xad58dd58cf35c8f50d8475ba280ba713ed1e2091.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3154cf16ccdb4c6d922629664174b904d80f2c35` |  | $12,769,194 | $0 | 2513 |
| `0x726e3244e2a73405ce13d82862d81e1c5dd0004e` |  | $4,742,964 | $4,764,720 | 11593 |
| `0xeae523397cb7e43a4e13b8aa930f6ea501f7bba9` | owner | $2,397,421 | $0 | 0 |
| `0x1b138d82652b5ff8cb82a16799b919eab745458c` |  | $2,274,659 | $0 | 100 |
| `0xd3fadd6dfa628c60bc9864768e78738a979c6b3e` |  | $0 | $1,441,421 | 0 |
| `0x5918ebb3cc7945255347b700ffe9f5ebf467f673` |  | $521,626 | $0 | 100 |
| `0xab328dfcbcfd32dc44bf0ddfcb8c8c8f816e7295` | former owner | $0 | $521,626 | 0 |

Gave an owner most of its ETH: `0xeae523397cb7e43a4e13b8aa930f6ea501f7bba9` to `0x3855b2113243d92ec316c4e27665f06bb73a1597` (7 of its 7 runs); `0xd3561da2bfcac843494854f7de1af98a3962925f` to `0xb92baa42aca9dcca57ca3b9b86543dc1b614b351` (7 of its 7 runs); `0xa0e080be1dc78e8e68bafabc1a186909e4bd09ca` to `0xca99d15986e0e72b8ec1bb6dd10a650fa62b080e` (1 of its 1 runs).

Not the owners', by the first count: `0x1b138d82652b5ff8cb82a16799b919eab745458c` $2,274,659, `0x5918ebb3cc7945255347b700ffe9f5ebf467f673` $521,626.

## 0xb1748c79709f4ba2dd82834b8c82d4a505003f27

Holds $18,593,573 in priced tokens. Owners' share: 50.9%, 50.1%, 34.5%. Former owners: 0x869068bd7287573333a8c1ea7e07fb8f2ad5d5c0, 0x8412ebf45bac1b340bbe8f318b928c466c4e39ca, 0x5997290d9ae2f8fcccbd10313cbbdc917687997a, 0xf4e1d185666a624099298fcc42c50ba662dc7e52, 0x05fb8ec3c41da95b26fcb85503daf8b89b89a935.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $2,434,199,548 | $3,415,252,224 | 0 |
| `0x2aa609715488b09efa93883759e8b089fba11296` |  | $1,179,800,683 | $1,179,704,334 | 45 |
| `0xdcef968d416a41cdac0ed8702fac8128a64241a2` |  | $1,068,296,242 | $942,429,777 | 13709 |
| `0xf403c135812408bfbe8713b5a23a04b3d48aae31` |  | $1,029,737,243 | $0 | 14398 |
| `0x977eadb6fa9b8e1a2a950ccde1a75a7b527a8cbb` |  | $842,616,414 | $160,190,601 | 7701 |
| `0xa79828df1850e8a3a3064576f380d90aecdd3359` |  | $420,285,651 | $561,495,030 | 5634 |
| `0x989aeb4d175e16225e39e87d0d97a3360524ad80` |  | $0 | $918,721,243 | 13397 |
| `0x49ee75278820f409ecd67063d8d717b38d66bd71` |  | $524,316,940 | $244,441,409 | 2141 |
| `0x5180db0237291a6449dda9ed33ad90a38787621c` | owner side | $285,041,619 | $295,892,868 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $260,380,419 | $218,180,432 | 16165 |
| `0xae34574ac03a15cd58a92dc79de7b1a0800f1ce3` |  | $238,883,648 | $238,801,213 | 12166 |
| `0xd25d60abafc220dd6f7ba37bad23e1105db05a06` |  | $230,167,247 | $229,990,665 | 45 |
| `0xce6431d21e3fb1036ce9973a3312368ed96f5ce7` |  | $225,942,947 | $228,721,411 | 23635 |
| `0x733371d7c15acecf9e120dd037d6bcdb6e069148` | owner side | $371,798,400 | $62,240,292 | 0 |
| `0xa5588f7cdf560811710a2d82d3c9c99769db1dcb` |  | $134,750,238 | $134,693,769 | 23635 |
| `0xf861483fa7e511fbc37487d91b6faa803af5d37c` |  | $129,152,316 | $109,059,377 | 45 |
| `0xf4e1d185666a624099298fcc42c50ba662dc7e52` | former owner | $100,251,488 | $101,467,256 | 0 |
| `0xd632f22692fac7611d2aa1c0d552930d43caed3b` |  | $200,678,496 | $0 | 51 |
| `0x94671a3cee8c7a12ea72602978d1bb84e920efb2` |  | $99,226,280 | $99,226,280 | 2527 |
| `0x5dc1bf6f1e983c0b21efb003c105133736fa0743` |  | $83,577,365 | $109,332,777 | 23635 |
| `0x2397321b301b80a1c0911d6f9ed4b6033d43cf51` |  | $64,919,918 | $123,970,895 | 18693 |
| `0xbebc44782c7db0a1a60cb6fe97d0b483032ff1c7` |  | $115,063,348 | $49,987,048 | 21199 |
| `0x2df2378103bab456457329d4c603440b92b9c0bd` |  | $82,502,545 | $68,925,042 | 45 |
| `0x7e880867363a7e321f5d260cade2b0bb2f717b02` |  | $550,098 | $129,340,835 | 6875 |
| `0x0c150631a996716e11f71f8ba77bf8cf6c2d047c` |  | $58,580,885 | $58,559,859 | 45 |
| `0x10581399a549dbfffdbd9b070a0ba2f9f61620d2` |  | $53,238,091 | $53,678,842 | 22142 |
| `0x81a2612f6dea269a6dd1f6deab45c5424ee2c4b7` |  | $52,337,177 | $51,980,872 | 23635 |
| `0x39aa39c021dfbae8fac545936693ac917d5e7563` |  | $51,154,044 | $51,076,609 | 18970 |
| `0xbd9495e42ec4a2f5df1370a6da42ec9a4656e963` |  | $42,619,491 | $52,093,797 | 100 |
| `0x5fbaa3a3b489199338fbd85f7e3d444dc0504f33` |  | $1,039,864 | $83,399,942 | 1488 |

Gave an owner most of its ETH: `0xd6e56c6af83b240e3cf80af1bcf541c1781744d8` to `0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2` (30 of its 1069 runs); `0x5180db0237291a6449dda9ed33ad90a38787621c` to `0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2` (816 of its 1069 runs); `0x36a87d1e3200225f881488e4aeedf25303febcae` to `0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e` (13 of its 1526 runs); `0x1e84614543ab707089cebb022122503462ac51b3` to `0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e` (7 of its 1526 runs); `0xe53a1ce61a3ecf84e29e23fc5fafe15c0dc95113` to `0xc8de9f45601da8c76158b8caf3e56e8a037f2228` (47 of its 70 runs); `0xc28339c70054bc22255a74e927a0b9e9a475f224` to `0x5997290d9ae2f8fcccbd10313cbbdc917687997a` (46 of its 267 runs); `0x733371d7c15acecf9e120dd037d6bcdb6e069148` to `0xf4e1d185666a624099298fcc42c50ba662dc7e52` (31 of its 680 runs).

Not the owners', by the first count: `0x2df2378103bab456457329d4c603440b92b9c0bd` $179,073,765, `0xf403c135812408bfbe8713b5a23a04b3d48aae31` $110,628,870, `0xf861483fa7e511fbc37487d91b6faa803af5d37c` $42,563,505, `mint` $27,005,219, `0x977eadb6fa9b8e1a2a950ccde1a75a7b527a8cbb` $25,993,265, `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` $16,101,511, `0x264bd8291fae1d75db2c5f573b07faa6715997b5` $14,658,516, `0x2faf487a4414fe77e2327f0bf4ae2a264a776ad2` $9,997,410.

## 0xa0759a0dfde5395a1892aed90eb5665698cfaa05

Holds $14,164,540 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xa687fd46566dc90bc4e484c0fb92e9f98451a54c, 0xba6a2b1356498a606803b879c0f0ab12aa5da96e, 0x85f263a0d0fb221754507cf6716d0121f64d4ffe.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $60,910,208 | $0 | 0 |
| `0xbb543c77436645c8b95b64eec39e3c0d48d4842b` |  | $0 | $46,745,668 | 0 |

Gave an owner most of its ETH: `0x1f0efafa6dca605b51c5af245dd86f7cd26db974` to `0x79d13c4a28776a9b6391039ecb6ea9230d70113e` (1 of its 1 runs).

Not the owners', by the first count: `mint` $60,910,208.

## 0x1eb14ec5fc6d596c041f4dea2bf0f2cb6ef0dd03

Holds $10,418,529 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: 0x79ebfef0de95678a638a8e95d913e32563fee754, 0x2d673f0013c84fc644b42c212bf761818b70fefd.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd5d027108264000f3670a623dceb8d14ecfc21b9` |  | $27,417,179 | $38,384,051 | 7586 |
| minted or burned |  | $63,027,604 | $0 | 0 |
| `0x6a5d31d164619b96f4d42aa18a99e9cf561e10aa` |  | $0 | $24,643,549 | 100 |
| `0xcdfb58c8c859cb3f62ebe9cf2767f9e036c7fb15` |  | $0 | $16,998,651 | 163 |

Gave an owner most of its ETH: `0xaa33a1a266821b7fb4e125c9d13fe300e3164c82` to `0x4cb5d17b057ea29ceb7e2cc3004fbd80663be662` (110 of its 110 runs); `0x79ebfef0de95678a638a8e95d913e32563fee754` to `0x12d6957c040a71bfcda4e4c4d536016133c9207e` (7 of its 7 runs); `0xe68189b6a366a80d71c58176a01dd6ddc299194a` to `0x79ebfef0de95678a638a8e95d913e32563fee754` (1 of its 65 runs); `0x12d6957c040a71bfcda4e4c4d536016133c9207e` to `0x79ebfef0de95678a638a8e95d913e32563fee754` (1 of its 65 runs).

Not the owners', by the first count: `mint` $24,643,552.

## 0x183b1c4480fae0a3eb9601451da4d2ac13d0a748

Holds $9,990,220 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x409045c86211f23afbc294d17936a330549961e7, 0x133d52b5e41566eb59402b30d8a524ea3a5294b7, 0xfc7090c8b94ab794ae96bc5d5825d09a96f7aa06, 0xde9a5ab522959091d07d022d4c8922b63d9ada0c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $28,208,868 | $9,072,403 | 0 |
| `0x4b7a4bae15b049f84f2806ea7297fcd3702ac82b` |  | $0 | $9,115,121 | 808 |
| `0x91fd8c7a5fda7d52ab41bbe423eedd3a65d64500` |  | $8,761,574 | $0 | 2206 |
| `0x1689c22ed5435e49071cfc208d1ac6f2a2274490` |  | $0 | $8,556,619 | 17051 |
| `0x58a6bb60978f8a973585286fdfa8f8dfc1ca2706` |  | $0 | $6,881,150 | 7221 |
| `0x8445f79a2640ed667ed9956bdd10f3cf9b0f3fb1` |  | $6,874,360 | $0 | 100 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $5,841,049 | 287 |
| `0xa7fd8da5df12b2bfdc598768dbbe33e0e424dbba` |  | $5,830,310 | $0 | 19406 |
| `0xa1ebd23c4364e7491633237a0d9359d82c629182` |  | $2,336,420 | $2,336,420 | 371 |
| `0x02912516d49de997db75b9d7858faae59209650b` |  | $320,725 | $226,530 | 6781 |
| `0x547df397f432159c3368471904af29c7710ae272` |  | $0 | $328,433 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $226,511 | $0 | 0 |
| `0x24d64e1027528cfadb96d84eb97e11901bf74512` |  | $0 | $225,708 | 0 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $220,111 | 17575 |
| `0x8027ac78c340d81356a0286e03b7216e9eb40f95` | owner | $220,111 | $0 | 0 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $99,974 | 5176 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $99,974 | $0 | 209 |
| `0xdd77c787f2f89c71791d6630b926701f98f2e735` | owner side | $0 | $45,143 | 0 |
| `0x380c751bd0412f47ca560b6afeb566d88dc18630` |  | $22,543 | $0 | 24428 |
| `0xedda7526ec81055f2af99d51d968fc2fbca9ee96` |  | $22,172 | $0 | 24428 |
| `0xe42ea74ed700efbcf867b03fb41dd8c025fd824c` |  | $0 | $8,361 | 0 |
| `0x95924e089f1c6ea5f7c67a7fa842431c464d505b` |  | $7,158 | $0 | 100 |
| `0xd7e67c97cc48253b28737ec3981b0a7ad6d7e0e4` |  | $6,791 | $0 | 11059 |
| `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` |  | $5,961 | $0 | 231 |
| `0x33305665f69b4642d1275f4ce81c23651674d21c` |  | $4,814 | $0 | 225 |
| `0x7c541a36d6f6247b74d4a0b3b4906aaa35649e83` |  | $0 | $2,211 | 0 |
| `0x08cfedea6155a8cdabcc316517ad156dcd1b9bd4` |  | $1,747 | $0 | 45 |

Gave an owner most of its ETH: `0x258cb32b1875168858e57bb31482054e008d344e` to `0x8027ac78c340d81356a0286e03b7216e9eb40f95` (5 of its 13 runs); `0xdd77c787f2f89c71791d6630b926701f98f2e735` to `0x8027ac78c340d81356a0286e03b7216e9eb40f95` (2 of its 13 runs); `0xfc7090c8b94ab794ae96bc5d5825d09a96f7aa06` to `0x4c669ca9f5e299c4defa31e462e9537bcf9a388a` (5 of its 7 runs); `0x62c6dd231c84ec829d79bea8d5cb1f9031787ca1` to `0x4c669ca9f5e299c4defa31e462e9537bcf9a388a` (2 of its 7 runs); `0x899c284a89e113056a72dc9ade5b60e80dd3c94f` to `0x409045c86211f23afbc294d17936a330549961e7` (5 of its 5 runs); `0xcf4d8a4e069800842b3c227b4bdc0a2373005ab8` to `0x133d52b5e41566eb59402b30d8a524ea3a5294b7` (25 of its 25 runs); `0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3` to `0xfc7090c8b94ab794ae96bc5d5825d09a96f7aa06` (33 of its 38 runs); `0x0a41d9043d71403a97582e1cabb43615bafe4a27` to `0xde9a5ab522959091d07d022d4c8922b63d9ada0c` (22 of its 22 runs).

Not the owners', by the first count: `mint` $10,088,225, `0x91fd8c7a5fda7d52ab41bbe423eedd3a65d64500` $8,316,901, `0x8445f79a2640ed667ed9956bdd10f3cf9b0f3fb1` $6,874,360, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $226,511, `0xce43851485f437005ef3c1821e250c4d3c53b946` $99,974, `0x95924e089f1c6ea5f7c67a7fa842431c464d505b` $7,158, `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` $5,961, `0x33305665f69b4642d1275f4ce81c23651674d21c` $4,814.

## 0x51ad1265c8702c9e96ea61fe4088c2e22ed4418e

Holds $8,992,012 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x2e79a69353322da71d99499e49ef1a0f4ad87924, 0x10c9fd785d6ae23d90bf70358cb3e6f3e8c3759c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcafea3ca5366964a102388ead5f3ebb0769c46cb` |  | $19,548,462 | $0 | 19160 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $9,495,149 | $9,971,323 | 5428 |
| minted or burned |  | $15,422,271 | $0 | 0 |
| `0x893411580e590d62ddbca8a703d61cc4a8c7b2b9` |  | $0 | $14,378,798 | 6368 |
| `0xcafeaf6ea90cb931ae43a8cf4b25a73a24cf6158` |  | $0 | $14,144,398 | 13437 |
| `0x5b3384f406a45ad4c99f127130a260d39d4a8380` |  | $0 | $11,996,891 | 0 |
| `0x586b9b2f8010b284a0197f392156f1a7eb5e86e9` |  | $11,489,523 | $0 | 100 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $6,200,390 | $4,914,049 | 2400 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $5,444,609 | $5,447,355 | 16165 |
| `0xa434d495249abe33e031fe71a969b81f3c07950d` |  | $4,618,458 | $4,850,069 | 5763 |
| `0xcafea91714e55756c125b509274ede9bc91697cb` |  | $6,734,515 | $0 | 908 |
| `0xb0bfdc336537730ad2c44083c0f7c545aac79a9a` |  | $0 | $6,734,515 | 0 |
| `0xcafeaed98d7fce8f355c03c9f3507b90a974f37e` |  | $3,550,561 | $0 | 19191 |
| `0xce84449a8ebec019ac110a4b6662e55d0fd9f228` |  | $0 | $2,499,352 | 0 |
| `0xfc64382c9ce89ba1c21692a68000366a35ff0336` | owner side | $1,406,019 | $0 | 0 |
| `0x35bb522b102326ea3f1141661df4626c87000e3e` |  | $0 | $600,879 | 9470 |
| `0x8b446dc9a7c835a0601079a7f52d310c60b67ab3` |  | $275,992 | $0 | 0 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $271,410 | $0 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $30,790 | $0 | 0 |
| `0x2e2fbe251162872b6960474e2032899207fdb607` |  | $25,211 | $0 | 0 |
| `0x7ce5b962f9699be3773c7885ac57d545ed18ffaf` |  | $14,430 | $0 | 0 |
| `0xca0b12f5b279ea2039df41fb6a556550dab9ea02` |  | $1,842 | $0 | 0 |

Gave an owner most of its ETH: `0x4f3ee5b87323609cf6ccb0c87483b7c4bde6cdd0` to `0x43f4cd7d153701794ce25a01efd90ddc32ff8e8e` (1 of its 5 runs); `0x45a2e8c27b81c8891e8e38157c6ad3860f0a6cee` to `0x43f4cd7d153701794ce25a01efd90ddc32ff8e8e` (3 of its 5 runs); `0xfc64382c9ce89ba1c21692a68000366a35ff0336` to `0x9063a2c78afd6c8a3510273d646111df67d6cb4b` (29 of its 29 runs).

Not the owners', by the first count: `0xcafea3ca5366964a102388ead5f3ebb0769c46cb` $19,548,462, `0x586b9b2f8010b284a0197f392156f1a7eb5e86e9` $11,489,523, `0xcafea91714e55756c125b509274ede9bc91697cb` $6,734,515, `0xcafeaed98d7fce8f355c03c9f3507b90a974f37e` $2,500,054, `0x8b446dc9a7c835a0601079a7f52d310c60b67ab3` $275,992, `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $271,410, `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $30,790, `0x2e2fbe251162872b6960474e2032899207fdb607` $25,211.

## 0x540d2f8446e6df4b7856dbf622d38c17d15c1165

Holds $7,146,539 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x363d012128912c76a2167c08989658e676937f4d` |  | $7,146,539 | $0 | 0 |
| `0xceb69f6342ece283b2f5c9088ff249b5d0ae66ea` |  | $4,409,032 | $0 | 0 |
| `0x6a5e25fbaf575876f2905eaa11143cbfa29bd443` |  | $0 | $2,545,992 | 45 |
| `0x1181b149534f4955d052986c224caf046a30d68d` |  | $0 | $1,097,959 | 0 |
| `0x8aef31bdf0556e57de7726ce178e9915f9b6d60b` |  | $0 | $733,144 | 0 |
| `0x70167b76543c4a12b49b2f2b70cbf04d99345786` |  | $234,231 | $0 | 0 |
| `0x802f2faab45af40635ebf0e82ad7a4ac8fcb6791` |  | $0 | $234,231 | 0 |
| `0x314187ab1875039ff4f78bf788b81d4e64d112c8` |  | $0 | $31,937 | 0 |

Not the owners', by the first count: `0x363d012128912c76a2167c08989658e676937f4d` $7,146,539, `0xceb69f6342ece283b2f5c9088ff249b5d0ae66ea` $4,409,032, `0x70167b76543c4a12b49b2f2b70cbf04d99345786` $234,231.

## 0x310039f661e9fbd3518d2820221ed135fc99cbdd

Holds $8,034,946 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9f5e46e4990dee30665b2e803ba134564d1e087f` | owner side | $12,133,403 | $0 | 0 |
| `0xc16ea8a889e14c7e22e144d8c748953f91938ae4` |  | $0 | $775,221 | 0 |
| `0x1ec1af7924c5a6d6a573942dd0c26bc33a7bdfdf` |  | $0 | $642,866 | 0 |
| `0x37eb221ba3dd8edd45df3be361a870bbe213418a` |  | $0 | $431,098 | 0 |
| `0xbcdf168993aa50509524bdb4a5e9645751fa7fe9` | owner | $0 | $402,955 | 0 |
| `0x88bc1ad788aa430b588f726791a44bec920fe52b` |  | $0 | $309,994 | 0 |
| `0x84aedb4aeada2fec101900c14b394f5c5b043fed` |  | $0 | $260,928 | 0 |
| `0xcb7eaf2668fb4f4f9ddbe176cab97fe8383b28ae` |  | $0 | $181,515 | 0 |
| `0xa6800a020eedbd0a808e371322cacf8b906f8d38` |  | $0 | $162,607 | 0 |
| `0x557868737a92ff03e7514b9572f234bd96543561` |  | $0 | $158,826 | 0 |
| `0x1c3f545cf50f1eb4ed2b720e4bd4cd922ba9fe25` |  | $0 | $151,263 | 0 |
| `0x9f01832645c130260e19ca8e1a6976cf56f2c08e` |  | $0 | $113,447 | 0 |
| `0xb12f1cd9fa0fff22714501eb532774c54f1b37f2` |  | $0 | $113,447 | 0 |
| `0xcd38bba8e297480d0716a0327f630672e6bba414` |  | $0 | $98,805 | 0 |
| `0x4990916a25a06aaf8847efd78d8a0fb1ead73d8d` |  | $0 | $58,178 | 0 |
| `0x6aa60e07ae9ce7f298944fb31aca41ca45d275e6` |  | $0 | $56,723 | 0 |
| `0x5102b6694a15736760274c933a4b6f89da4f5a74` |  | $0 | $49,560 | 0 |
| `0x0a367f918340d47d36b21c93e9a2b6853cc9d6f0` |  | $0 | $38,666 | 0 |
| `0xb45148571d0bf382a140c33f70292d7bd56bd4e0` |  | $0 | $37,816 | 0 |
| `0xb19317f76c1735db3db6205cd65d08bc879d794b` | owner side | $0 | $18,341 | 0 |
| `0x0475b6d723105d09c6c73cbaa104d944ebd5626a` |  | $0 | $18,241 | 0 |
| `0xeb4fa6ce33270807956be6bb39a865d2b8ce3295` |  | $0 | $6,723 | 0 |
| `0x43e90c0c9baf685f1d32e4773ac599eb5e4489c6` |  | $0 | $6,429 | 0 |
| `0x6de48264b51ca574f48a4a05d49df07bfa72b830` |  | $0 | $4,916 | 0 |
| `0xd152f549545093347a162dce210e7293f1452150` |  | $2,256 | $0 | 1780 |
| `0x9caa2a39bde468bd34f14ee0f5da410a0a62e220` |  | $0 | $2,256 | 0 |

Gave an owner most of its ETH: `0x9f5e46e4990dee30665b2e803ba134564d1e087f` to `0xbcdf168993aa50509524bdb4a5e9645751fa7fe9` (11 of its 42 runs); `0xb19317f76c1735db3db6205cd65d08bc879d794b` to `0xbcdf168993aa50509524bdb4a5e9645751fa7fe9` (7 of its 42 runs).

Not the owners', by the first count: `0xd152f549545093347a162dce210e7293f1452150` $2,256.

## 0x0228498ee93e8750a823d219a8f531157ccc031f

Holds $7,688,745 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xa34f08f39afa78661b8af74b67439cd438270c29, 0x82717132cd034313c92fc2668c72c106965fda5e.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $19,205,856 | $14,162,313 | 16165 |
| minted or burned |  | $10,876,648 | $2,158,754 | 0 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $3,303,194 | $7,100,658 | 287 |
| `0x9d39a5de30e57443bff2a8307a4256c8797a3497` |  | $0 | $7,677,225 | 17299 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $2,183,834 | $2,307,514 | 2400 |
| `0x52453825c287ddef62d647ce51c0979d27c461f7` |  | $4,346,147 | $0 | 12890 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $2,253,499 | 3124 |
| `0x5022bb95e4f3ccda79c044d33f7d641859e9c2cf` |  | $0 | $2,183,850 | 0 |
| `0x20b59becded839835a3ba58629430375dae02720` |  | $2,115,614 | $0 | 13080 |
| `0xfe6228a3866426e96611ed7a3d0dee918244fcb3` |  | $0 | $1,999,482 | 225 |
| `0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c` |  | $0 | $1,769,489 | 100 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $1,385,475 | $0 | 0 |
| `0x19fd5bc571aae24ea806e548292d5cf759a916f0` |  | $1,308,720 | $0 | 0 |
| `0x63e8388ac285b27949e9312aab422968e787475f` |  | $885,683 | $0 | 0 |
| `0x02d148f8226cdba20f4307535a20e0cb7c4fd877` |  | $848,873 | $1,539 | 0 |
| `0x7ae5c4cf5cddfbda870a80d021997d8a04f4ff11` |  | $0 | $738,946 | 3820 |
| `0x4b96b541c1b7567157fb7b278bde2a8ace8e9fdf` |  | $501,558 | $0 | 0 |
| `0xe37e799d5077682fa0a244d46e5649f71457bd09` |  | $453,881 | $19,526 | 19638 |
| `0x3ed663896eb97f005a2ae27d93fbf346bfc1ccd7` |  | $207,628 | $0 | 0 |
| `0x000000209e0a892842bc06c354e7d097392cbbbb` |  | $200,058 | $0 | 0 |
| `0xe1a8d925d82a19ab634c36c67531ff32196c472f` |  | $0 | $76,555 | 0 |
| `0x46415eb4fe260f0226cdd04192945f636df1df1a` |  | $36,214 | $0 | 0 |
| `0x1111111254eeb25477b68fb85ed929f73a960582` |  | $0 | $34,000 | 22484 |
| `0x20e0c7cb50d457609c0c9a968eb18082c4d81c6d` |  | $0 | $29,992 | 0 |
| `0x00000000009e50a7ddb7a7b0e2ee6604fd120e49` |  | $25,321 | $0 | 16842 |
| `0x9ccac392415d95592de485ea9b093f0ebff7fa32` |  | $0 | $21,502 | 0 |
| `0xa16ae7193cd98ef4289f5e1fa0f5af6b2095d6a1` |  | $11,332 | $1,337 | 0 |
| `0xfcb582cdb82a88a2ce12d7c35b6e9692cbb38425` |  | $12,460 | $0 | 0 |
| `0x24902aa0cf0000a08c0ea0b003b0c0bf600000e0` |  | $10,118 | $0 | 19715 |
| `0x286774e88f83a6829ad2e8c36114e06aaf7dcf3e` |  | $4,823 | $569 | 6400 |

Gave an owner most of its ETH: `0xa34f08f39afa78661b8af74b67439cd438270c29` to `0xae52ed5554de336220e168398f9127e57740f454` (50 of its 50 runs); `0xae52ed5554de336220e168398f9127e57740f454` to `0xa34f08f39afa78661b8af74b67439cd438270c29` (1 of its 8 runs).

Not the owners', by the first count: `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $1,385,475, `0x19fd5bc571aae24ea806e548292d5cf759a916f0` $1,308,720, `0x63e8388ac285b27949e9312aab422968e787475f` $885,683, `0x02d148f8226cdba20f4307535a20e0cb7c4fd877` $847,333, `0x4b96b541c1b7567157fb7b278bde2a8ace8e9fdf` $501,558, `0x3ed663896eb97f005a2ae27d93fbf346bfc1ccd7` $207,628, `0x000000209e0a892842bc06c354e7d097392cbbbb` $178,556, `0x46415eb4fe260f0226cdd04192945f636df1df1a` $36,214.

## 0xd0697f70e79476195b742d5afab14be50f98cc1e

Holds $7,299,243 in priced tokens. Owners' share: 67.9%, 61.6%, 63.6%. Former owners: 0x45b9373c612752e6493701790bd6d4578b8f42be, 0xf9c9b5145725e9a509a2755cc05bf4a442f0cbc4, 0x09e8bccadb0ed1ff2ff2252caf630d38ed5f2f6b, 0x87cf1da3adf19297b69f3ae7a235a475aa314dcd, 0xf3a32bdcc77596bfe4d9913a39d6c1dce567ea3e, 0xd96573ea5d9f563133be5b8eeea9d7a1837b3540, 0x6b7c38f055ad71d50b5137b7b6bdb0ea3a84141d, 0x652f30dca06caefda0c08e8c211e540d4ac63325.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x26ac3a7b8a675b741560098fff54f94909be5e73` |  | $31,733,694 | $0 | 0 |
| `0xd3d2e5c5af667da817b2d752d86c8f40c22137e1` |  | $12,306,533 | $16,583,761 | 100 |
| `0xce16f69375520ab01377ce7b88f5ba8c48f8d666` |  | $0 | $25,610,882 | 1690 |
| `0x3ee18b2214aff97000d974cf647e7c347e8fa585` |  | $4 | $16,543,324 | 680 |
| minted or burned |  | $16,379,643 | $0 | 0 |
| `0x16b34ce9a6a6f7fc2dd25ba59bf7308e7b38e186` |  | $15,069,482 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $12,639,805 | $0 | 0 |
| `0x83f20f44975d03b1b09e64809b757c47f942beea` |  | $0 | $11,663,206 | 10925 |
| `0x1b20b200a78c6068ce5ea96226d1b53e0a119202` |  | $0 | $11,278,411 | 0 |
| `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` | owner | $8,857,683 | $2,124,587 | 0 |
| `0x87cf1da3adf19297b69f3ae7a235a475aa314dcd` | former owner | $4,233,311 | $4,332,849 | 0 |
| `0x3468d23a0b1ab3ab9a537813166a8f7ff1947014` |  | $377,902 | $5,871,823 | 100 |
| `0x8331c987d9af7b649055fa9ea7731d2edbd58e6b` |  | $6,157,943 | $0 | 0 |
| `0x28628be716add3e3ad20803e395f6b18f41e8baa` | owner | $3,450,746 | $2,117,517 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $3,407,248 | $0 | 0 |
| `0xea749fd6ba492dbc14c24fe8a3d08769229b896c` |  | $0 | $3,321,013 | 3488 |
| `0x13a9803d547332c81ebc6060f739821264dbcf1e` |  | $0 | $3,306,668 | 0 |
| `0x7f137d1d8d20ba54004ba358e9c229da26fa3fa9` |  | $0 | $3,192,178 | 24468 |
| `0x4fa745fccc04555f2afa8874cd23961636cdf982` |  | $0 | $3,188,144 | 2673 |
| `0xcf5540fffcdc3d510b18bfca6d2b9987b0772559` |  | $3,188,143 | $0 | 14721 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $1,539,486 | $1,532,148 | 2497 |
| `0xda7bfef937f0944551a24b4c68b054bfa7127570` |  | $127,777 | $2,763,104 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $2,786,470 | 1035 |
| `0x4fd39c9e151e50580779bd04b1f7ecc310079fd3` |  | $2,123,971 | $0 | 3549 |
| `0x1faa241fc45b461a259cb9d75a7010a83fc7725c` |  | $1,054,045 | $1,064,059 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $2,048,876 | $0 | 0 |
| `0x9380fa34fd9e4fd14c06305fd7b6199089ed4eb9` |  | $1,156,496 | $0 | 1582 |
| `0x1491546bac8be23060a395e0c246d013521997e6` |  | $0 | $918,769 | 0 |
| `0xe1955ea2d14e60414ebf5d649699356d8bae98ee` |  | $866,303 | $0 | 0 |
| `0x6a849df3bf514fbd4c91c8440b74627540cff965` |  | $0 | $798,044 | 23 |

Gave an owner most of its ETH: `0x56fd3f2bee130e9867942d0f463a16fbe49b8d81` to `0x965bdc62abe53a498013404578c199db1a41018c` (6 of its 6 runs); `0xb45bf2281007380ff1b6b94c5d5d47b28b314cbe` to `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` (3 of its 47 runs); `0x87cf1da3adf19297b69f3ae7a235a475aa314dcd` to `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` (9 of its 47 runs); `0xc66c4ff9cc785f865b3ed48d493d239a3ed2be9b` to `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` (9 of its 47 runs); `0xf00e7bebd02b038ac6254719aa5f106cb0070f16` to `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` (7 of its 47 runs); `0x0aa27e23f2cf34d925b387fabeb1fd8ac605c8c5` to `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` (6 of its 47 runs); `0x55faaa8cb79f66e2f7c84c27891c8e5ee788ec10` to `0x28628be716add3e3ad20803e395f6b18f41e8baa` (20 of its 27 runs); `0xbf841a8229f4995c080703098fb73455c4e7215b` to `0x45b9373c612752e6493701790bd6d4578b8f42be` (1 of its 2 runs); `0xc15dd9f11a885b8515ac64de9154d18ad7727bb0` to `0x45b9373c612752e6493701790bd6d4578b8f42be` (1 of its 2 runs); `0x6dec25d7be9bf6c6fc302977629f2e801e98611c` to `0x87cf1da3adf19297b69f3ae7a235a475aa314dcd` (3 of its 17 runs); `0xf9c9b5145725e9a509a2755cc05bf4a442f0cbc4` to `0xf3a32bdcc77596bfe4d9913a39d6c1dce567ea3e` (7 of its 13 runs).

Not the owners', by the first count: `0x26ac3a7b8a675b741560098fff54f94909be5e73` $31,733,694, `0x16b34ce9a6a6f7fc2dd25ba59bf7308e7b38e186` $15,069,482, `0x28c6c06298d514db089934071355e5743bf21d60` $12,639,805, `0x8331c987d9af7b649055fa9ea7731d2edbd58e6b` $6,157,943, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $3,407,248, `0xd3d2e5c5af667da817b2d752d86c8f40c22137e1` $2,651,301, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $2,048,876, `0xe1955ea2d14e60414ebf5d649699356d8bae98ee` $866,303.

## 0xa0526349a100618ee4f981b016a51c53ff0dec07

Holds 390,645 TheDAO, 49.3 SAI and 18.8 DGD, which the price list behind these tables doesn't price, so no share is computed. Former owners: 0x220866b1a2219f40e72f5c628b65d54268ca3a9d.

Up to block 26,740,000 it received tokens in one transaction only, `0x1be2f35945db0acf5f483582bd2684f768285dcfe788f3ad6c516e66e7fc835d` at block 26,638,039. All three tokens came in it, from `0x5256d6d94ed14667fa1661a99f5b142b1e051b8e`, the fund's other Safe. No owner paid in, and it sent no token out.
