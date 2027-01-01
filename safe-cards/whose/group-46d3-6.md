# Who paid into these Safes, and the owners' share of what they hold today

Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `../beea/who.py` and `../46d3/strict.py`, drivers for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and a plain account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an owner took out and paid in again keeps its outsiders' part. A Safe under the same owners that paid in doesn't count as theirs, because where its money came from isn't read. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0xb671e841a8e6db528358ed385983892552ef422f

Holds $9,730,864 in priced tokens. Owners' share: 1.0%, 3.6%, 1.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x06601571aa9d3e8f5f7cdd5b993192618964bab5` |  | $188,982,060 | $66,197,894 | 0 |
| `0x7c697d6cff279f3f9c2401d0ea2ac7e7ede0e2c3` |  | $0 | $145,774,236 | 100 |
| `0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877` | owner | $48,789,388 | $96,471,745 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $103,250,421 | $18,523,669 | 0 |
| `0xf107ae84c9e9d0722db3c2db964120ea6289038e` |  | $0 | $73,817,725 | 2172 |
| `0x1982b2f5814301d4e9a8b0201555376e62f82428` |  | $73,610,249 | $0 | 1779 |
| `0x65c4b6feda69f8f846c7fb1f5eaaacdeeabecea9` |  | $65,432,300 | $0 | 0 |
| `0x3dba737ccc50a32a1764b493285dd51c8af6c278` | owner side | $60,385,415 | $0 | 0 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $53,625,190 | 6492 |
| `0x4ca21e4d3a86e7399698f88686f5596dbe74adeb` |  | $0 | $50,002,503 | 3480 |
| `0x440b7abd2b7cd8df093003e8c76d92b50d51ee28` |  | $15,350,474 | $15,323,022 | 0 |
| `0xa0d3707c569ff8c87fa923d3823ec5d81c98be78` |  | $15,313,822 | $15,321,483 | 3534 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $27,618,377 | 1035 |
| `0xb0d4cf318c85ca6dfc4735bdd31f5f80ed80435f` |  | $0 | $23,092,290 | 0 |
| `0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c` |  | $0 | $19,530,865 | 100 |
| `0x011d19410fc79f140c08ffa8301e4153f17f4e27` |  | $17,442,505 | $0 | 0 |
| `0x03cd6fea7caca26618391ca9bf4236a27aabb522` |  | $0 | $12,322,048 | 100 |
| `0xe214815c04dab463e82201d7c265506e79a59484` |  | $0 | $11,397,047 | 0 |
| `0xbb98f2a83d78310342da3e63278ce7515d52619d` |  | $4,987,637 | $0 | 0 |
| `0xdbefb887662ca19cd485381f3386fe5f8537b910` |  | $0 | $4,589,024 | 0 |
| `0x7c0db2791af5f7f71a125531b0902917ea0c2bc9` |  | $0 | $4,583,391 | 100 |
| `0xb53f105a3289946740748401b7c30725206300c6` |  | $0 | $4,191,793 | 100 |
| `0x1e11da3154e4b46d214b44bd0fa38f4e6e1b89e8` |  | $0 | $3,998,964 | 0 |
| `0xba73b223e504e633e934256dabc63b2f473c9764` |  | $1,159,026 | $0 | 0 |
| `0x4e4398f4b7683f721add73fc515d7db4f1a4df6e` |  | $0 | $849,780 | 0 |
| `0x2a96805188e583dd760785a0de93128504ddd5c7` |  | $0 | $749,806 | 0 |
| `0x408d21b62f09b7ebd0c8aeeb3dc71eb158b7378f` |  | $0 | $499,870 | 100 |
| `0xea8a4324d99e70057e988837e14dd5f5b72f05eb` |  | $477,212 | $0 | 45 |
| `0x3bc9afc05e90a55964265507415e808161ce0b2e` |  | $0 | $260,142 | 0 |
| `0xbd2b94563161c2d4512e238a85dc78ed16d7e021` |  | $0 | $249,945 | 45 |

Of $109,226,719 that the owners' side paid in, $6,738,254 had reached the payer from other accounts within 50,400 blocks before: `0x06601571aa9d3e8f5f7cdd5b993192618964bab5` $6,738,254. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x3dba737ccc50a32a1764b493285dd51c8af6c278` to `0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae` (10 of its 10 runs).

Not the owners', by the first count: `0x06601571aa9d3e8f5f7cdd5b993192618964bab5` $122,784,166, `0x65c4b6feda69f8f846c7fb1f5eaaacdeeabecea9` $65,432,300, `0x011d19410fc79f140c08ffa8301e4153f17f4e27` $17,442,505, `0xbb98f2a83d78310342da3e63278ce7515d52619d` $4,987,637, `0xba73b223e504e633e934256dabc63b2f473c9764` $1,159,026, `0xea8a4324d99e70057e988837e14dd5f5b72f05eb` $477,212, `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $249,937, `0x690b9a9e9aa1c9db991c7721a92d351db4fac990` $92,296.

## 0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb

Holds $3,024,399 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xe977cf88af9f12714e3716cd122cd9549e84c034.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $7,992,304 | $25,783,501 | 0 |
| `0x6c3cf1466095452119a01298022c16274144f737` | owner | $14,770,077 | $16,958,126 | 0 |
| `0xdef171fe48cf0115b1d80b88dc8eab59176fee57` |  | $12,695,943 | $11,698,825 | 9978 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $11,485,797 | $0 | 3124 |
| `0x00000000219ab540356cbb839cbe05303d7705fa` |  | $0 | $11,429,143 | 6358 |
| `0xf489bd7bc0589ae10c6dd7f39eb429f3aace746e` | owner | $2,599,293 | $5,273,634 | 0 |
| `0x0a59649758aa4d66e25f08dd01271e891fe52199` |  | $0 | $5,303,626 | 3420 |
| `0x04294ca5b72e912d1f33f0695b14d4727c5c446c` |  | $4,259,573 | $0 | 0 |
| `0x84cb986d0427e48a2a72be89d78f438b3a3c58d1` |  | $3,778,052 | $0 | 0 |
| `0xeafc01e04d5ceb2105362534cf391bd75519bd1b` |  | $3,448,201 | $15 | 0 |
| `0xcacea2e65eb4f53f0d191c97def57c09ddab1975` |  | $3,126,917 | $0 | 0 |
| `0x88fd49f38fbbecb9d9ddd36dab6903a3fd4367ee` |  | $3,024,399 | $0 | 0 |
| `0x27bf8f099ad1ebb2307df1a7973026565f9c8f69` |  | $2,964,694 | $0 | 0 |
| `0xc3d688b66703497daa19211eedff47f25384cdc3` |  | $2,695,002 | $0 | 1878 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $2,614,712 | $0 | 2400 |
| `0x5b04db6dd290f680ae15d1107fcc06a4763905b6` |  | $2,331,583 | $0 | 0 |
| `0x94e093488c4a81ac88c2020df73cf5bf5621987c` |  | $1,698,793 | $0 | 0 |
| `0xf4d7d52975a5d9d629668a063290c50bb2a429ce` | owner | $49,264 | $49,264 | 0 |
| `0x4ca21e4d3a86e7399698f88686f5596dbe74adeb` |  | $0 | $49,264 | 3480 |

Gave an owner most of its ETH: `0x6b21a84c9adbe978a827718c6d8c5a305e9d8b70` to `0xf489bd7bc0589ae10c6dd7f39eb429f3aace746e` (16 of its 28 runs); `0x6c3cf1466095452119a01298022c16274144f737` to `0x8a1203c7fec8a3b0beb827084ad0b8ce9b2cfa94` (9 of its 9 runs).

Not the owners', by the first count: `0x04294ca5b72e912d1f33f0695b14d4727c5c446c` $4,259,573, `0x84cb986d0427e48a2a72be89d78f438b3a3c58d1` $3,778,052, `0xeafc01e04d5ceb2105362534cf391bd75519bd1b` $3,448,186, `0xcacea2e65eb4f53f0d191c97def57c09ddab1975` $3,126,917, `0x88fd49f38fbbecb9d9ddd36dab6903a3fd4367ee` $3,024,399, `0x27bf8f099ad1ebb2307df1a7973026565f9c8f69` $2,964,694, `0x5b04db6dd290f680ae15d1107fcc06a4763905b6` $2,331,583, `0x94e093488c4a81ac88c2020df73cf5bf5621987c` $1,698,793.

## 0xc0db94fdde74f3902ea7995194d290f6bee78f8c

Holds $18,467,320 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x4f111c3719c31f434edc57c9ed852c8168e048bb, 0x950d1dda1c677e7768251a720077a9f5922b086d.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $96,373,994 | $0 | 0 |
| `0x72be8c14b7564f7a61ba2f6b7e50d18dc1d4b63d` |  | $0 | $53,631,512 | 100 |
| `0xf67416a2c49f6a46fee1c47681c5a3832cf8856c` |  | $0 | $49,987,048 | 0 |
| `0xbda73a0f13958ee444e0782e1768ab4b76edae28` |  | $0 | $39,989,638 | 0 |
| `0xc392749b6ff2cd95e5a4e3ed396c93f813395041` |  | $0 | $30,870,402 | 100 |
| `0xd4bb02caa97b42dd48cec340db19585e775dc243` |  | $29,992,228 | $0 | 100 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $19,994,819 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $14,996,114 | $0 | 100 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $9,997,410 | $0 | 0 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $9,997,409 | $0 | 0 |
| `0xd56a32e078be332cde149c29949a1d4d0c1c9f0e` |  | $8,660,849 | $0 | 100 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $4,998,706 | $0 | 0 |
| `0x505ff4462ba5e62ed529fa836d768ecd7b85439c` |  | $0 | $2,065,609 | 100 |

Gave an owner most of its ETH: `0x549020ca00022f093e177b9d9b362c9c93152935` to `0xbf4adcb2a9599efbf0971410307e14ba7452c226` (8 of its 8 runs).

Not the owners', by the first count: `mint` $42,742,482, `0xd4bb02caa97b42dd48cec340db19585e775dc243` $29,992,228, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $19,994,819, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $14,996,114, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $9,997,410, `0x5041ed759dd4afc3a72b8192c143f72f4724081a` $9,997,409, `0xd56a32e078be332cde149c29949a1d4d0c1c9f0e` $8,660,849, `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $4,998,706.

## 0xc9e397454f5478f4418e45181849c6ea66303d5a

Holds $21,011,942 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xc8121a8f2e8db0c7a0b10f6cb22cab3628003c45.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $81,139,267 | $0 | 0 |
| `0xd4bb02caa97b42dd48cec340db19585e775dc243` |  | $59,984,457 | $0 | 100 |
| `0xbda73a0f13958ee444e0782e1768ab4b76edae28` |  | $0 | $50,828,842 | 0 |
| `0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2` |  | $0 | $34,474,307 | 100 |
| `0x72be8c14b7564f7a61ba2f6b7e50d18dc1d4b63d` |  | $0 | $26,767,037 | 100 |
| `0xf67416a2c49f6a46fee1c47681c5a3832cf8856c` |  | $0 | $24,993,524 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $16,646,832 | $0 | 0 |
| `0x505ff4462ba5e62ed529fa836d768ecd7b85439c` |  | $1,113,519 | $0 | 100 |
| `0x88706c302731a127ef8cb477faee915e0e0030e3` |  | $0 | $808,982 | 100 |

Gave an owner most of its ETH: `0xf8b12dd43f6ec7c1ae480d304cf27ad7366edbfe` to `0x0b7ac9af90cacba30b20139bca0c710c6f1ae171` (10 of its 10 runs).

Not the owners', by the first count: `0xd4bb02caa97b42dd48cec340db19585e775dc243` $59,984,457, `mint` $54,372,230, `0x28c6c06298d514db089934071355e5743bf21d60` $16,646,832, `0x505ff4462ba5e62ed529fa836d768ecd7b85439c` $1,113,519.

## 0x3e4cf109bc992dfab580efe3779709fcb73da55c

Holds $2,011,248 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd929ff540680f067b6724a9f93ef686cfac5b502` | owner | $1,899,237 | $1 | 0 |
| `0xabb4bf2de1f2e8a67ab26e4e754df42e0b3b74ec` |  | $25,130 | $13,897 | 0 |
| `0xcb1ab5837893854c57ba5018fab20561c9aa727f` |  | $29,273 | $0 | 0 |
| `0x04fe5b6ec5f360c1e45cb19f9d4a3a8e87de6459` |  | $27,341 | $0 | 0 |
| `0x4f70c8ffc74c2e3e28abb87d9d94ff067348adad` |  | $18,555 | $0 | 0 |
| `0x76930d8a210ce381317b223fc05afbd2d3a17589` |  | $8,832 | $0 | 0 |
| `0x1ce1e48bef7e47d1405b46cff7ce58f548b05f9c` |  | $5,503 | $0 | 0 |
| `0x0a61c71a25dc91b7a576c335d7f4770b97f4275a` |  | $4,618 | $0 | 0 |
| `0xc374da1c65b7a973b6a7b93645a1a3630f24bb22` |  | $3,037 | $0 | 0 |
| `0xb968dcad041665fafa8289177330300c01c0ccf9` |  | $0 | $2,427 | 0 |
| `0x30a626fb9f57f44ee522f79dc32add18f56bdaea` |  | $2,224 | $0 | 0 |
| `0x0ade4950ad53467c282db8316cb596e1befa0ca1` |  | $0 | $1,941 | 0 |
| `0x16d957f237778ff47bdd10600e13f079831980eb` |  | $1,766 | $0 | 0 |
| `0x1dbbe31b4708cf1fa18dcdc805d695ec8937b88b` |  | $1,625 | $0 | 0 |
| `0xdc8da4ae369e200c12ed1b9719195eec1e681193` |  | $1,534 | $0 | 0 |

Of $1,899,236 that the owners' side paid in, $1,899,236 had reached the payer from other accounts within 50,400 blocks before: `0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c` $1,746,275, `0x1aeb01697e21e55e19ee0595d045334ad0f2ef2f` $152,960. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x764ec81f11bd9e5e034fbf81e3cf7552ce581caa` to `0x04a2684a46934504a62bdf9947af166f01bf14f8` (1 of its 1 runs); `0x22b6eb86dc704e34b4c729cfeab6caa4f57efee7` to `0x8e7c469746c638e3d622202c35f7d982c46ce12a` (2 of its 2 runs).

Not the owners', by the first count: `0xcb1ab5837893854c57ba5018fab20561c9aa727f` $29,273, `0x04fe5b6ec5f360c1e45cb19f9d4a3a8e87de6459` $27,341, `0x4f70c8ffc74c2e3e28abb87d9d94ff067348adad` $18,555, `0xabb4bf2de1f2e8a67ab26e4e754df42e0b3b74ec` $11,233, `0x76930d8a210ce381317b223fc05afbd2d3a17589` $8,832, `0x1ce1e48bef7e47d1405b46cff7ce58f548b05f9c` $5,503, `0x0a61c71a25dc91b7a576c335d7f4770b97f4275a` $4,618, `0xc374da1c65b7a973b6a7b93645a1a3630f24bb22` $3,037.

## 0xa7c23c824fa730065ab9367947cc139687536284

Holds $2,015,053 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x32ee5fd585d5926e6b05ea5109a5e8f538f656b7` |  | $40,959 | $10,651,198 | 100 |
| `0x03bd8283b68af907e2e5d6ff3ae2617c00a1d717` | owner side | $4,876,778 | $499,585 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,058,699 | $2,249,244 | 16165 |
| `0x776dd17e39fa3cd15ea8a304e05134d91a487927` |  | $0 | $2,087,570 | 0 |
| `0x35b8405ad35aa3b98a2eb7afe3f31299b3d0c152` |  | $1,090,394 | $0 | 0 |
| `0x0070fb0677edb8b6e61ce6f5976c32e99d74be13` | owner side | $0 | $999,010 | 100 |
| `0xd7b73e4f5f373ef11bb4a22f7e8d2b4db051fbfb` | owner side | $0 | $999,010 | 100 |
| `0x9c9c67578d746595c0e331e13f9b378326569c56` |  | $0 | $999,010 | 100 |
| `0xd6f2818d0e7c33fbb7a1c086abb1ce9f68f4c0ab` |  | $696,672 | $0 | 0 |
| `0xeb1d5ccafce847d67b2845923ff9e139b9bb70e6` |  | $657,960 | $0 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $560,922 | $0 | 3124 |
| `0xf43ccc2ced11cf7d7d876c41ea601f020adb7afd` |  | $546,932 | $0 | 0 |
| `0xc9fa23b9963440e5a02aaa9ed6611dee3c3553f6` |  | $0 | $504,555 | 100 |
| `0xfeaff0e692f1a4240087d38a630634c44528d800` |  | $487,331 | $0 | 0 |
| `0x7761bac0077b74f8e9d4c76d12d91c01fe4abeb4` |  | $476,718 | $0 | 0 |
| `0xde26187655575f9e5a3f84c24f0ba6d35401a9fb` |  | $400,377 | $0 | 0 |
| `0x29a87ee0a2275e46234c2e118d2085d8a470e415` |  | $394,807 | $0 | 0 |
| `0x417d34a95d2a186bb9b4b7a33ff63c24e39ac28c` |  | $384,075 | $0 | 0 |
| `0xeda9f4b2a57e02fe27788c1eba156549234701b2` |  | $347,812 | $0 | 0 |
| `0x6d69b52e15b27e1ba1d8448b8d9e2fdc60bd6c74` |  | $282,374 | $0 | 0 |
| `0xb2b3f65025d11564b59fca535161d861ae72a774` |  | $281,646 | $0 | 0 |
| `0xfe3dd12490cae6bdc30ee1c16d0d666c2e9e0fa9` |  | $263,745 | $0 | 0 |
| `0x4b6b6d60d05af2587bfc9724a370ff81e2144f50` |  | $252,480 | $0 | 0 |
| `0xdb69a0653e8b5d8cc1eec5882e0aff987022b78a` |  | $222,764 | $0 | 0 |
| `0x63a33e84b58ea4bc18a3b0b1e223b932ebf4bd81` |  | $217,502 | $0 | 0 |
| `0x4db5c5071e051bf20b6a95e06e668473646f2fa3` |  | $199,948 | $0 | 0 |
| `0x0234868cef624bae266527a4dce218610e31a488` |  | $178,483 | $0 | 0 |
| `0xf77140c48904b99f262fb4d7816af048f8c5b018` |  | $149,852 | $0 | 0 |
| `0xc072d996735b7efbbe86491666dceb17acdc47fa` |  | $147,536 | $0 | 0 |
| `0xfeca0eb85446a78e79aa9c1dabd1513090942106` |  | $146,153 | $0 | 0 |

Of $4,876,737 that the owners' side paid in, $4,261,183 had reached the payer from other accounts within 50,400 blocks before: `0x35b8405ad35aa3b98a2eb7afe3f31299b3d0c152` $3,874,348, `0x5ba6794b861e2988c4954875b103fc48f9d9d75f` $71,981, `0xeb1d5ccafce847d67b2845923ff9e139b9bb70e6` $49,987, `0xe67882d338a0bd3f0744a814000fe02baf0ac267` $40,012, `0x4672a2735b0c92c8c682856c7a5a190d959b0049` $39,498, `0x876f94b2660dc6e45c07014a028d37d46fd520f3` $27,711. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x03bd8283b68af907e2e5d6ff3ae2617c00a1d717` to `0xac6050e925d355ab3695a9e6386165f7bc7f3882` (37 of its 37 runs).

Not the owners', by the first count: `0x35b8405ad35aa3b98a2eb7afe3f31299b3d0c152` $1,090,394, `0xd6f2818d0e7c33fbb7a1c086abb1ce9f68f4c0ab` $696,672, `0xeb1d5ccafce847d67b2845923ff9e139b9bb70e6` $657,960, `0xf43ccc2ced11cf7d7d876c41ea601f020adb7afd` $546,932, `0xfeaff0e692f1a4240087d38a630634c44528d800` $487,331, `0x7761bac0077b74f8e9d4c76d12d91c01fe4abeb4` $476,718, `0xde26187655575f9e5a3f84c24f0ba6d35401a9fb` $400,377, `0x29a87ee0a2275e46234c2e118d2085d8a470e415` $394,807.

