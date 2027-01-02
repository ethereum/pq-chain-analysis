# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x9a8ba5c16fc8223df664b9a212baab8ba57b3074

Holds $2,232,754 in priced tokens. Owners' share: 1.8%, 2.7%, 1.8%. Former owners: 0xca67920c975192472bd1d444a0c943ab0751c371, 0xd469f7d6d9141969f0aac50f2bb30bb1dae8732c, 0x235b4e1ff666cfaf2e780efacb8ec7eb6ed3db66, 0xc17a1cc3c68e5e181486fb725a18e90ce9602419.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $21,846,229 | $15,292,675 | 0 |
| `0xebfab088954b31131fce8bd5e0ba872bdf7a8731` |  | $0 | $15,926,129 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $5,679,544 | $5,617,662 | 2400 |
| `0x61186271db20b808cde84190eb6e33e8806f8aa8` |  | $9,302,942 | $0 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $4,355,179 | $4,329,969 | 2400 |
| `0x063d32a0964dc1b78554f0abf3512ba6fd4ecad4` |  | $0 | $8,544,282 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $3,990,702 | $3,996,040 | 16165 |
| `0xc3d688b66703497daa19211eedff47f25384cdc3` |  | $3,699,712 | $3,646,529 | 1878 |
| `0x0bf365ec817954147a797481ce5fa96f9c34b675` |  | $6,011,748 | $667,089 | 0 |
| `0xbf24c17467598c7f82bd369b3b4aef633834a6fc` | owner | $3,047,206 | $2,999,323 | 0 |
| `0x653745a1cfd4f5676b2d42104db8eb4e574c6f92` |  | $0 | $5,751,768 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $4,801,040 | $0 | 0 |
| `0x98b8f1762afa33c2161bf2d4eb51cc2bd4e18390` |  | $1,999 | $4,774,113 | 6841 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $4,178,663 | $0 | 0 |
| `0x3afdc9bca9213a35503b077a6072f3d0d5ab0840` |  | $2,021,009 | $1,998,020 | 1878 |
| `0xe2e7a17dff93280dec073c995595155283e3c372` |  | $1,846,880 | $1,841,709 | 163 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $2,886,261 | $0 | 0 |
| `0x75e89d5979e4f6fba9f97c104c2f0afb3f1dcb88` |  | $2,597,909 | $0 | 0 |
| `0x07a6ece76f3143031006b41a1cb1b85736eacee0` |  | $294 | $1,999,482 | 0 |
| `0x7cd4f105020c2f23a9cef3d075bdd82194966359` |  | $799,208 | $999,011 | 0 |
| `0x58edf78281334335effa23101bbe3371b6a36a51` |  | $1,645,443 | $0 | 0 |
| `0x45300136662dd4e58fc0df61e6290dffd992b785` |  | $1,573,715 | $0 | 0 |
| `0xa03400e098f4421b34a3a44a1b4e571419517687` |  | $1,548,439 | $0 | 0 |
| `0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d` |  | $607,491 | $605,773 | 163 |
| `0xa78949494b9ea30dfd751ab57f3a1c2f0bd3bfe3` |  | $0 | $1,205,244 | 0 |
| `0x090bbe4e4e6dcfd8d3b6ad23a136e7dde26cd476` |  | $0 | $1,098,912 | 0 |
| `0x02912516d49de997db75b9d7858faae59209650b` |  | $1,075,923 | $0 | 6781 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $1,068,493 | 17575 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $1,056,577 | 1035 |
| `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` |  | $799,208 | $0 | 0 |

Gave an owner most of its ETH: `0xbf24c17467598c7f82bd369b3b4aef633834a6fc` to `0xd58ce43722fefdb30669a73b1af922a0d7b33070` (13 of its 13 runs).

Not the owners', by the first count: `0x61186271db20b808cde84190eb6e33e8806f8aa8` $9,302,942, `0x0bf365ec817954147a797481ce5fa96f9c34b675` $5,867,141, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $4,801,040, `0x83c41363cbee0081dab75cb841fa24f3db46627e` $4,178,663, `0x9642b23ed1e01df1092b92641051881a322f5d4e` $2,886,261, `0x75e89d5979e4f6fba9f97c104c2f0afb3f1dcb88` $2,597,909, `0x58edf78281334335effa23101bbe3371b6a36a51` $1,645,443, `0x45300136662dd4e58fc0df61e6290dffd992b785` $1,573,715.

## 0x98edfd62dadac1931f34363705759c110aeadad8

Holds $2,632,644 in priced tokens. Owners' share: 25.4%, 25.4%, 22.6%. Former owners: 0x9d130862586f4354dec46f582bc4e1015fd73517, 0x60b91d9d10dfbaa31a878ae153b69b8237a46abe.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa2811779ff1ed773d53b771145c32b25dd952069` |  | $3,890,775 | $1 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,340,609 | $1,051,054 | 16165 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $3,111,301 | 1035 |
| minted or burned |  | $3,096,472 | $0 | 0 |
| `0x89c14c9493229f445605be13adc7fee1d2e6826c` | owner | $669,180 | $844,197 | 0 |
| `0x851242dd81bc51048a9743321ff9fb0e59c74b7d` |  | $1,422,987 | $3,499 | 100 |
| `0xb8393ff9b0763b46553298e124be5011e7a3bdee` |  | $0 | $1,421,082 | 100 |
| `0x2ad5004c60e16e54d5007c80ce329adde5b51ef5` |  | $1,180,763 | $0 | 7769 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $512,649 | $512,649 | 24294 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $512,649 | $510,205 | 2497 |
| `0x08221e9b63d730064a80be29ddfab5f0f2ce7e15` |  | $0 | $899,322 | 100 |
| `0x7e7efa3e95f6103bfc8914f171e5250234ec1ae7` |  | $273,590 | $449,883 | 0 |
| `0x0f3029591112f02ee0830009f5eed692c729a234` |  | $334,587 | $334,587 | 0 |
| `0x33a3e1858d2c2d012af31a2764426e954bd0ad08` |  | $20 | $565,199 | 0 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $0 | $512,649 | 5686 |
| `0x2eb836a0fc59b1175a8f3415edff1432b16c1ada` |  | $170,735 | $293,810 | 0 |
| `0x14726f1da3dd62f88c4b2a206a0a913a5195b94a` |  | $0 | $375,263 | 100 |
| `0x1be84c9e0c46e8def8ed3690304b986c057dbf86` |  | $0 | $309,920 | 100 |
| `0x157595f04c0da495d72ceb84390f444d469c3216` |  | $0 | $231,117 | 0 |
| `0x6997b7c1dc6fbe6a649a17c298957f6669874db5` |  | $0 | $222,074 | 0 |
| `0xb2a05f7b6c48e903d8ab1cd84225fd2c04973885` |  | $53,534 | $53,534 | 0 |
| `0xd6a56b2a79efc82c432c0a5988f0501249725ccd` |  | $0 | $83,057 | 45 |
| `0x10b56d49b243d6bb8465cc4f7bf5f5c4ca78db34` |  | $0 | $49,987 | 0 |
| `0x84637ab8f97c377334fb3c270eab2046e8040a51` |  | $0 | $48,133 | 0 |
| `0xe7178ad747f2c12ab1f8332e61cf6e756815d5c6` |  | $21,280 | $0 | 0 |
| `0xa33293a26a565cf7337924aabae5df9d3a95df76` |  | $0 | $19,995 | 0 |
| `0x60be19cc91084457ea1231fe0341c266f133aa04` |  | $0 | $16,691 | 0 |
| `0x05ff6964d21e5dae3b1010d5ae0465b3c450f381` |  | $12,326 | $0 | 0 |
| `0xa2b87313ee53cb54e3263003d1349319aa018522` |  | $0 | $4,999 | 0 |
| `0xe146353daaa2f81e3ee2eef683faa2ddb57c0b95` |  | $0 | $3,079 | 0 |

Gave an owner most of its ETH: `0x1650683e50e075efc778be4d1a6be929f3831719` to `0x0c82cc2b3d40007632e8a10a57c18e388ec3e40a` (8 of its 8 runs).

Not the owners', by the first count: `0xa2811779ff1ed773d53b771145c32b25dd952069` $3,890,774, `0x851242dd81bc51048a9743321ff9fb0e59c74b7d` $1,422,987, `0x2eb836a0fc59b1175a8f3415edff1432b16c1ada` $170,735, `0xe7178ad747f2c12ab1f8332e61cf6e756815d5c6` $21,280, `0x05ff6964d21e5dae3b1010d5ae0465b3c450f381` $12,326.

## 0x7750d037011dd06a450ae236432cfc3830d3777d

Holds $1,986,285 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x22de0b5c40f012782a667ccdaa15406ba1201246` |  | $999,212 | $0 | 0 |
| `0x8e34dfb6b5af9ae7baf421f5c67e2ce2fa964170` |  | $499,870 | $0 | 0 |
| `0x7c0db2791af5f7f71a125531b0902917ea0c2bc9` |  | $459,644 | $0 | 100 |
| `0x70a0a7be87deb51e1fab16d4f2bf00be1510e476` |  | $41,446 | $0 | 100 |
| `0xefeaa41f81dfa8d81d69d9accb8f22333650088f` |  | $0 | $25,292 | 23 |
| `0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1` |  | $10,554 | $0 | 100 |
| `0x17a69a8045958c57ce1ccea7dba871c001da9381` |  | $0 | $1,500 | 100 |

Gave an owner most of its ETH: `0x03c29504cecca30b93ff5774183a1358d41fbeb1` to `0x9dbe6a6295e9ea868858e1ad9f5ffe52a32c0cbf` (3 of its 3 runs).

Not the owners', by the first count: `0x22de0b5c40f012782a667ccdaa15406ba1201246` $999,212, `0x8e34dfb6b5af9ae7baf421f5c67e2ce2fa964170` $499,870, `0x7c0db2791af5f7f71a125531b0902917ea0c2bc9` $459,644, `0x70a0a7be87deb51e1fab16d4f2bf00be1510e476` $41,446, `0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1` $10,554.

## 0xe35e64702535f37a1fff99468228786585c47cdd

Holds $1,998,760 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x151c3a605ad9fadc5bda835bd1152c6b829d1569` |  | $999,741 | $0 | 0 |
| `0x9c4e345897690500a8a6aad15ac037d942e8f738` |  | $999,010 | $0 | 0 |

Not the owners', by the first count: `0x151c3a605ad9fadc5bda835bd1152c6b829d1569` $999,741, `0x9c4e345897690500a8a6aad15ac037d942e8f738` $999,010.

## 0xfdf31ed0b1788c7ad01a3e6041f7a37b49b478ad

Holds $1,992,083 in priced tokens. Owners' share: 3.6%, 2.0%, 2.0%. Former owners: 0x5ff0c176c3500056144336221590e1261b888978, 0x67478f665c1143062d36974e814c68d1aad2861b.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x29863d1815d48ec79b6930fe27640da86da956e6` |  | $2,045,001 | $462 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $437,520 | $500,005 | 16165 |
| `0x5815646c0d02abcd0dda67d6ea6feecc94b528d3` | owner | $86,392 | $0 | 0 |
| `0x8eff8b7947ab8285713d06d70dc3b3f5bc8a4f70` | owner side | $360 | $76,725 | 0 |

Gave an owner most of its ETH: `0xe1b66a013850946f49fefc8fadce62cc0c2a633e` to `0x4e116430c0aefd6888f87883ccd66b4f05c8077d` (3 of its 3 runs); `0x8eff8b7947ab8285713d06d70dc3b3f5bc8a4f70` to `0xedbfbe22e161f72a2f39f108ac11e860ba375e02` (8 of its 8 runs).

Not the owners', by the first count: `0x29863d1815d48ec79b6930fe27640da86da956e6` $2,044,539.

## 0xdff2aea378e41632e45306a6de26a7e0fd93ab07

Holds $1,951,269 in priced tokens. Owners' share: 67.0%, 57.1%, 65.6%. Former owners: 0x0306a7dca84353bd9b2e6e433602eb9bdf427a70, 0x8699df7a6cc9370472d8f16e6471cedbc3de3df3, 0x9b8b04b6f82cd5e1dae58ca3614d445f93defc5c, 0x236c4d2b6626fba4bd4bbdc3428f013b63d88180.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $7,579,017 | $6,983,400 | 0 |
| `0xdac29737b5fb121f11ee7f17db0212f82b4ab009` |  | $4,648,895 | $8,156,827 | 100 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $5,542,264 | $5,062,500 | 22142 |
| `0xe1f03b7b0ebf84e9b9f62a1db40f1efb8faa7d22` |  | $9,814,223 | $0 | 6478 |
| `0xb2374f84b3ceeff6492943df613c9bcf45322a0c` |  | $3,208,294 | $5,153,277 | 5759 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $7,421,964 | $0 | 21203 |
| `0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45` |  | $7,074,912 | $0 | 24497 |
| `0xc04f84a02cc65f14f4e8c982a7a467ee88c5311e` |  | $1,409,307 | $3,946,228 | 100 |
| `0x1ff60e85852ac73cd05b69a8b6641fc24a3fc011` | owner | $3,930,609 | $1,139,270 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,509,294 | $2,320,600 | 16165 |
| `0xfb1fc3cd85df7a899e3c92a2378391f12df3518a` |  | $0 | $4,489,878 | 45 |
| `0x220bda5c8994804ac96ebe4df184d25e5c2196d4` |  | $0 | $4,274,846 | 21465 |
| `0x55bb9904df17f3b07551aa117841b3bbfc66646d` |  | $1,943,326 | $1,907,841 | 22142 |
| `0x8658047e48cc09161f4152c79155dac1d710ff0a` |  | $2,642,162 | $1,040,338 | 6505 |
| `0x2057cfb9fd11837d61b294d514c5bd03e5e7189a` |  | $0 | $3,679,447 | 21826 |
| `0x08780fb7e580e492c1935bee4fa5920b94aa95da` |  | $1,796,513 | $1,723,215 | 6859 |
| `0x9360a0cc8f3411a6121ffa60ee6adf49a83bbee6` |  | $0 | $2,929,241 | 0 |
| `0x871ea4c95f204ac944cdd91cf5faafd166fbd887` |  | $1,421,030 | $1,419,632 | 5759 |
| `0x2ebeb5cd45b869050345b1bd13c56f839741798a` |  | $1,731,922 | $0 | 100 |
| `0x9b8b04b6f82cd5e1dae58ca3614d445f93defc5c` | former owner | $78,069 | $1,322,182 | 0 |
| `0xf2f400c138f9fb900576263af0bc7fcde2b1b8a8` |  | $0 | $1,380,919 | 16465 |
| `0xa88800cd213da5ae406ce248380802bd53b47647` |  | $1,296,837 | $0 | 4419 |
| `0x3416cf6c708da44db2624d63ea0aaef7113527c6` |  | $1,104,442 | $0 | 22142 |
| `0x72a19342e8f1838460ebfccef09f6585e32db86e` |  | $448,878 | $444,566 | 19602 |
| `0xca7c1b5aa5924e6b5d74768a9d197ca0f9cccbe2` |  | $859,777 | $0 | 1035 |
| `0x8ad599c3a0ff1de082011efddc58f1908eb6e6d8` |  | $72,938 | $627,341 | 22142 |
| `0xcb64c2733c2691a09c4a99a13e480b438effe2f3` |  | $0 | $674,825 | 0 |
| `0x8d8404f8cca4c8834ca3cab1e54887ae47724bee` |  | $0 | $596,152 | 19735 |
| `0xe8e8041cb5e3158a0829a19e014ca1cf91098554` |  | $547,279 | $0 | 100 |
| `0x1e37955fa16efd93a131f4464bb5f18527aca596` |  | $0 | $483,625 | 0 |

Gave an owner most of its ETH: `0x9b8b04b6f82cd5e1dae58ca3614d445f93defc5c` to `0x1ff60e85852ac73cd05b69a8b6641fc24a3fc011` (48 of its 227 runs); `0x62a4a8f9f5f3aae9ee9cee780285a0d501c12d09` to `0x1ff60e85852ac73cd05b69a8b6641fc24a3fc011` (3 of its 227 runs); `0xad3d0a6868124f3f28fc746132bc32608f0e6a60` to `0x1ff60e85852ac73cd05b69a8b6641fc24a3fc011` (43 of its 227 runs); `0xc04f84a02cc65f14f4e8c982a7a467ee88c5311e` to `0x1ff60e85852ac73cd05b69a8b6641fc24a3fc011` (24 of its 227 runs); `0x6d64874a768607ed847fb7dd6f522b3dc52024bc` to `0xe153437bc974cfe3e06c21c08aebbf30abaefa2e` (4 of its 21 runs); `0x8699df7a6cc9370472d8f16e6471cedbc3de3df3` to `0x0306a7dca84353bd9b2e6e433602eb9bdf427a70` (1 of its 12 runs); `0x7776421dd146dfd6ea947cbf29b69c519807d259` to `0x9b8b04b6f82cd5e1dae58ca3614d445f93defc5c` (27 of its 177 runs); `0x1ff60e85852ac73cd05b69a8b6641fc24a3fc011` to `0x9b8b04b6f82cd5e1dae58ca3614d445f93defc5c` (6 of its 177 runs).

Not the owners', by the first count: `0xe1f03b7b0ebf84e9b9f62a1db40f1efb8faa7d22` $5,883,915, `0x2ebeb5cd45b869050345b1bd13c56f839741798a` $1,731,922, `0xca7c1b5aa5924e6b5d74768a9d197ca0f9cccbe2` $859,777, `0xe8e8041cb5e3158a0829a19e014ca1cf91098554` $547,279, `0x8f7289d220aa396e6bdf34fb7c4c3c84ad19ae67` $134,258, `0x58ac6b7e711b9abca328542ed1fe2720a9b30293` $74,981, `0xe92e65049b3c2ca12806e9567b08895118c5a03f` $26,117, `0x19f0a60f4635d3e2c48647822eda5332ba094fd3` $23,806.

## 0xbf7acbd0d2dd933bced50aa10ad4af6a965b44ff

Holds $1,860,822 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x574c66bcf4a2213a5e990ee017622c586f1983b3, 0xd1e38ffd7510a7f43034b05e67145aafb6a77bf2, 0x09e94c852bdbe89c3e16fb132a60a795de05b354, 0x610313aea341dd2601b413f4b2023b0c6ca39267, 0xed10ef18ae8fdbe551a97e9d2dd170a10ff6b56b, 0x2ec91fd89a482252b2c66bde1f97c2b77d648917, 0x4d494c5f61b60752d3a10062276a0efc22596151.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $1,643,657 | $0 | 0 |
| `0xc343ca7c994140f10adf0266a2c57af82aa560fb` | owner side | $999,753 | $0 | 0 |
| `0x55d9cc53d48588541f73195a8aa22a2a83bf09e9` |  | $867,086 | $0 | 0 |
| `0x79fb350aa6f2a8b0a5e6b21548d00c064a64b629` |  | $0 | $670,329 | 61 |
| `0xf0a8675429323b2e03cf31c13a7e5c245bb2c45f` |  | $0 | $649,932 | 23 |
| `0x81f03983626e528f30da9776774e413f3e2b1e7c` |  | $0 | $149,961 | 0 |
| `0xd3c16b5c9593627a774d08fa0f71d90070403dba` |  | $0 | $69,493 | 0 |
| `0xe5e0ca5bd6cf098c76444f8d4943bd9b74702a6a` |  | $0 | $59,984 | 0 |
| `0x057b4f9a55890bde848b59d35d63445aa815868c` |  | $0 | $49,987 | 0 |

Gave an owner most of its ETH: `0x7f197850223144ff2464f3235472ea1e7a7f1f82` to `0xd1e38ffd7510a7f43034b05e67145aafb6a77bf2` (5 of its 5 runs); `0xc343ca7c994140f10adf0266a2c57af82aa560fb` to `0x610313aea341dd2601b413f4b2023b0c6ca39267` (6 of its 6 runs).

Not the owners', by the first count: `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` $1,643,647, `0x55d9cc53d48588541f73195a8aa22a2a83bf09e9` $867,086.

## 0x60247492f1538ed4520e61ae41ca2a8447592ff5

Holds $1,818,530 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x77eba70fe27ac8ba1f292bda9108555e9a065e3b, 0x139419f3181fcdb1b11f8fd7a37cb06ea68b134a, 0x4c7378155b6ca56bf4967dd2a2d961bffb1813c1, 0x07cce290ba1c3a7b144f72ee5b50a87ce0add225, 0x847f6c5adb5b12ceee3622d1739a8e4d535f5601, 0xccd54bae0dfada083f590f9aa16285f3ee4b5325, 0xd91c0c2fc065a2e094129066d2683ef16e6f6032.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x4b0b3c9506d5008fccfb458361e06d28d4d3bcad` |  | $5,420,452 | $0 | 9021 |
| `0xa2e3a2ca689c00f08f34b62ccc73b1477ef1f658` |  | $1,403,020 | $705,562 | 100 |
| `0x2942aa4356783892c624125acfbbb80d29629a9d` |  | $241,407 | $368,709 | 45 |
| `0x1e54f1839893eb7e5783eebbc2753af5315d42cc` |  | $0 | $563,369 | 9021 |
| `0xe5bdbcc949da1c41df8a5e58136f9cd8059519cd` |  | $0 | $563,369 | 100 |
| `0xe8bb3854a546d2c26d0791b59d34f4111b6cd0ad` |  | $0 | $480,925 | 0 |
| `0xf39136ed9254a46dc727ca1ae3927fd5b7860f9d` |  | $0 | $480,925 | 0 |
| `0x48381609a2f1bfe30b465e106bf8324342abe107` |  | $263,253 | $192,370 | 45 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $385,163 | $0 | 0 |
| `0x440d4bc1f4bf8468c370ffbefa471fdea0a1f838` |  | $179,252 | $160,308 | 45 |
| `0x3cf587161d893e31fb38caf749eabbe9c2c1f01a` |  | $267,181 | $0 | 0 |
| `0x7d20446d72722f100e9e20ee8d9ac535c7bce107` |  | $0 | $260,679 | 45 |
| `0xc914d2e6bca60eabcae704f3aa8c2cdf64741ab4` |  | $0 | $249,369 | 0 |
| `0x7e7538d2c5e5bbe9d931a5e934f1c42e13611c29` |  | $0 | $249,369 | 0 |
| `0x85742ca9ae53df8cd9b8c8ea1ea51f0e4545fd84` |  | $0 | $240,462 | 0 |
| `0x8f57ae7ddde63412509e71997b2438a3e6dcb763` |  | $16,112 | $152,293 | 45 |
| `0xbb79d9c375e8ef9278103d1da0f4777eb6b2db12` |  | $85,615 | $72,139 | 45 |
| `0xa7f050efa20ffa7d9831573af0ad31b0c59f0c93` |  | $0 | $152,293 | 45 |
| `0xd424c94645ea33658ceae51b94072e06c85a48e1` |  | $79,501 | $72,139 | 45 |
| `0xb84d5db46ecaaadeedc6da8e0d67c9fcb0873300` |  | $73,589 | $72,139 | 45 |
| `0x3877b8398cb4ca06f9001a9af712ab327ed261a6` |  | $0 | $137,407 | 0 |
| `0x32fcb62a5af7f327889658ba16cf83693a0ccca6` |  | $0 | $137,407 | 0 |
| `0xc9c17c17445a1c2b88485e15779f753c524f6e80` |  | $0 | $120,231 | 0 |
| `0xb08ecd5b9fa33fba2cb27a6279d4391481b54ff7` |  | $0 | $109,926 | 0 |
| `0x6aa470899aae0382bf37a0cae413676188158dd0` |  | $0 | $106,872 | 0 |
| `0x863f4364939c59deb132a47cd56759932654a530` |  | $0 | $91,605 | 0 |
| `0xc826d6061b5c62237932c834b60a5eff04d80f30` | owner | $0 | $91,369 | 0 |
| `0x6c73b1ca08bbc3f44340603b1fb9e331c2abaca7` |  | $0 | $80,154 | 0 |
| `0x87362f10ffe2787e4382f868ccd06d81109400f8` |  | $0 | $77,815 | 0 |
| `0x8748dbacd83830352ab76a4de138c9d77034acd9` |  | $0 | $74,041 | 0 |

Gave an owner most of its ETH: `0xd91c0c2fc065a2e094129066d2683ef16e6f6032` to `0xbf7ad6e9704cc29084e5c3e0ef0f6c67566a3bdd` (3 of its 3 runs); `0x4c7378155b6ca56bf4967dd2a2d961bffb1813c1` to `0x53cfae10bb087bd67288eca9e7d58e216aebd961` (5 of its 5 runs); `0x07cce290ba1c3a7b144f72ee5b50a87ce0add225` to `0xa7dd0a6af60ae9accc7533d016dc7b68db3324b1` (12 of its 12 runs); `0x68b6371484720049dc5fad8e20631134bd4df98e` to `0xc826d6061b5c62237932c834b60a5eff04d80f30` (5 of its 56 runs); `0xa2e3a2ca689c00f08f34b62ccc73b1477ef1f658` to `0x77eba70fe27ac8ba1f292bda9108555e9a065e3b` (17 of its 25 runs); `0xbf445f00225e3001e1f7af6679698af7a5896568` to `0x847f6c5adb5b12ceee3622d1739a8e4d535f5601` (28 of its 39 runs); `0x139419f3181fcdb1b11f8fd7a37cb06ea68b134a` to `0x847f6c5adb5b12ceee3622d1739a8e4d535f5601` (9 of its 39 runs); `0xdc13dd26a816f966f2167e60c3a6959019ccf294` to `0xd91c0c2fc065a2e094129066d2683ef16e6f6032` (8 of its 55 runs).

Not the owners', by the first count: `0x4b0b3c9506d5008fccfb458361e06d28d4d3bcad` $4,335,677, `0xa2e3a2ca689c00f08f34b62ccc73b1477ef1f658` $1,402,914, `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $385,163, `0x3cf587161d893e31fb38caf749eabbe9c2c1f01a` $267,181, `0x440d4bc1f4bf8468c370ffbefa471fdea0a1f838` $104,559, `0x48381609a2f1bfe30b465e106bf8324342abe107` $70,883, `0x2942aa4356783892c624125acfbbb80d29629a9d` $33,006, `0xd424c94645ea33658ceae51b94072e06c85a48e1` $7,362.

## 0xce6827bf7bd704358bbbf8224d466d6c7d3be482

Holds $1,797,698 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd8ecd7cb0dedbdee61ae060b9bc7833b571ab9f9` |  | $1,869,406 | $50 | 0 |
| `0xab8f50928d0d131fe73c0cd04fe3c3774cdd3a78` |  | $231,276 | $0 | 0 |
| `0xa3fc1eb1f2f8cfa613c9aa8896e3ee0a17ba0ef8` |  | $0 | $199,948 | 100 |
| `0xb96d8d641a6d0537ab0bd926c9c07837ebb9d3aa` |  | $0 | $99,974 | 100 |
| `0x12295abad05cc1d1ae89aeb37e800a2963751ae9` |  | $1,032 | $3,999 | 100 |

Not the owners', by the first count: `0xd8ecd7cb0dedbdee61ae060b9bc7833b571ab9f9` $1,869,356, `0xab8f50928d0d131fe73c0cd04fe3c3774cdd3a78` $231,276.

## 0x60e0cf4bb4c5cd8e7a03e5b886d7c4681eb975d8

Holds $1,770,003 in priced tokens. Owners' share: 88.0%, 93.7%, 88.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0361ad5fb51fbe4c06add43a305fbfb814730959` |  | $1,283,313 | $2,717,032 | 2172 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,082,397 | $1,390,660 | 16165 |
| `0x144f3ffb74a8f697040cb6f80df9a50b52df5edf` | owner | $2,359,805 | $0 | 0 |
| `0x50894716e9a824c77990bbe96df37f4c6d796dd6` |  | $0 | $869,218 | 0 |
| minted or burned |  | $694,737 | $0 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $7,697 | $460,306 | 3124 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $451,792 | $0 | 2400 |
| `0xbcca60bb61934080951369a648fb03df4f96263c` |  | $211,947 | $0 | 1779 |
| `0xdea55eddda28c1ada408caecb00463281a930cd1` |  | $0 | $200,125 | 45 |
| `0xa08e0125baed9254b4fe8e861fa4cc772760bfd3` |  | $0 | $194,916 | 45 |
| `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` |  | $159,440 | $0 | 0 |
| `0x00000000219ab540356cbb839cbe05303d7705fa` |  | $0 | $98,527 | 6358 |
| `0x3ed0abc49569dce331ba7d3706b462d194246cf4` |  | $0 | $61,579 | 1000 |
| `0xe471cafe14442656f32ff45e9743a2295a9de02e` |  | $0 | $40,460 | 0 |
| `0x94dbf04e273d87e6d9bed68c616f43bf86560c74` |  | $40,456 | $0 | 0 |
| `0x4f845c5ccf059002894d4e05cad5735ceceed68b` |  | $36,180 | $0 | 22142 |
| `0xb349ee9a271921d6606b0fa7748a15b1b93790b9` |  | $7,682 | $0 | 0 |
| `0xa38da4974b594204b73581ac5fbc1ebee54ca4e0` |  | $7,439 | $0 | 0 |
| `0x60594a405d53811d3bc4766596efd80fd545a270` |  | $3,652 | $0 | 22142 |
| `0xc2e9f25be6257c210d7adf0d4cd6e3e881ba25f8` |  | $3,596 | $0 | 22142 |

Not the owners', by the first count: `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` $159,440, `0x94dbf04e273d87e6d9bed68c616f43bf86560c74` $40,456, `0xb349ee9a271921d6606b0fa7748a15b1b93790b9` $7,682, `0xa38da4974b594204b73581ac5fbc1ebee54ca4e0` $7,439.

## 0xfcf069d51559c68e34ed47e3cc15cb18792f115e

Holds $1,724,179 in priced tokens. Owners' share: 72.5%, 82.5%, 70.8%. Former owners: 0x8673c68b17f47f6ab281e1be81e75cfcede9942d.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x31373595f40ea48a7aab6cbcb0d377c6066e2dca` |  | $4,649,875 | $4,564,868 | 21688 |
| `0x5b6a0771c752e35b2ca2aff4f22a66b1598a2bc5` |  | $2,121,351 | $2,128,795 | 21688 |
| `0x2ed2c72292ce22b0e9f2903d3637b43b0d1797e4` | owner | $2,489,613 | $120,242 | 0 |
| `0xeb1da432d5c1a9fdf52aa5d37698f34706f91397` |  | $970,953 | $1,262,412 | 21688 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $1,271,237 | $0 | 209 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $1,185,297 | $0 | 24294 |
| `0xe37e799d5077682fa0a244d46e5649f71457bd09` |  | $0 | $1,098,188 | 19638 |
| `0x8f194e4f826d3944525ccbf12fd69cca2d18cc73` |  | $0 | $899,109 | 0 |
| `0xba589328f8b52cf18aaa0785958393fd0a38d442` |  | $0 | $839,601 | 0 |
| `0x8f638e3181dfce70b19c777ea999388d79b79539` |  | $0 | $649,832 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $321,386 | $319,876 | 16165 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $389,610 | $0 | 0 |
| `0x944cd6142d2834be243c773e1da7d40a2e25d0ea` |  | $176,691 | $176,594 | 21688 |
| `0xa31da00017f0f1c5d057a321027a0c57c1637c4d` |  | $0 | $309,920 | 0 |
| `0xc0c3bc532690af8922a2f260c6e1deb6cfab45a0` |  | $18,015 | $269,152 | 22108 |
| `0x6d95510b4a18ed52c4caf0c200f6079a9a48051a` | owner | $200,581 | $23,392 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $201,243 | $0 | 0 |
| `0xa43fa1228c2ca3080ef07dba20ea4429d18b027a` |  | $174,230 | $0 | 100 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $171,467 | $0 | 0 |
| `0xd5e74de4385ef0eb1bb4db05a6a504f04d92e79d` |  | $84,443 | $84,448 | 9924 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $158,942 | $0 | 0 |
| `0xcf5540fffcdc3d510b18bfca6d2b9987b0772559` |  | $114,768 | $0 | 14721 |
| `0xb28ca7e465c452ce4252598e0bc96aeba553cf82` |  | $0 | $101,894 | 23868 |
| `0x5141b82f5ffda4c6fe1e372978f1c5427640a190` |  | $0 | $84,935 | 17346 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $48,278 | $16,165 | 3124 |
| `0x94f7ae4b46bf3c357ccee495f29712c361236dc1` |  | $48,340 | $0 | 0 |
| `0xd0b2f5018b5d22759724af6d4281ac0b13266360` |  | $19,986 | $19,995 | 23074 |
| `0x4c405bc9dc26435a48fe6a637b6b08ebe78b9da5` |  | $14,974 | $14,996 | 13794 |
| `0xab0870fe24f22fd641463535a9af846a73dff08f` |  | $4 | $23,682 | 22108 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $21,514 | $0 | 0 |

Gave an owner most of its ETH: `0xa43fa1228c2ca3080ef07dba20ea4429d18b027a` to `0x2ed2c72292ce22b0e9f2903d3637b43b0d1797e4` (3 of its 68 runs); `0x4cc16bf0e76474a58147db49f2dea0d478e879cf` to `0x2ed2c72292ce22b0e9f2903d3637b43b0d1797e4` (1 of its 68 runs).

Not the owners', by the first count: `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $1,271,237, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $389,610, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $201,243, `0xa43fa1228c2ca3080ef07dba20ea4429d18b027a` $174,230, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $171,467, `0x28c6c06298d514db089934071355e5743bf21d60` $158,942, `0x94f7ae4b46bf3c357ccee495f29712c361236dc1` $48,340, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $21,514.

## 0xc24f0e54648fa1424a15bbeaca14551e9a8b5c2c

Holds $1,731,476 in priced tokens. Owners' share: 0.7%, 0.0%, 0.7%. Former owners: 0x705f44d3df6feb61b95bc1a6cbd706c9c59766d1.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $3,269,634 | $1,004,851 | 0 |
| `0xa42613c243b67bf6194ac327795b926b4b491f15` |  | $1,212,976 | $2,462,205 | 15400 |
| `0x599b92a0bc383be46f99b72051ced851a133c024` |  | $1,212,529 | $1,212,529 | 2827 |
| `0x7f49a388c6884c0d1706f7774e9a5575d100aa63` |  | $0 | $1,000,000 | 16134 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $999,747 | $0 | 209 |
| `0x47f98f732f7f72529099b46286b598c232dbcd08` |  | $0 | $999,742 | 0 |
| `0x6bed3f0000abce755f39ca578dddddf85128e3f5` |  | $917,165 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $902,464 | $0 | 6889 |
| `0x4725b2643db5077a3f424e30c3a99495c86062c1` |  | $0 | $803,718 | 0 |
| `0xbd745fb0335388652272d37c6386a4a8fcfc9026` |  | $202,108 | $0 | 0 |
| `0x8d54f6f67897b1fb670a610c9cfff9f7f8c15dc8` |  | $151,673 | $0 | 0 |
| `0x05822d7fccb8e2d6291db3701a1c22a5df262aee` |  | $96,741 | $49,991 | 23 |
| `0xb335fcba324dc44ee65e70e7f81a597e8493e3c7` |  | $116,031 | $0 | 0 |
| `0x2b9b7fe8afb04840452a8737f3674991f1694656` |  | $66,507 | $0 | 100 |
| `0x53786e4cd6bc36cf20d55da59bcff60caf69c6b0` |  | $57,006 | $0 | 0 |
| `0x259f15b953165c17a8a05319eadf8eb3bd99de06` |  | $35,891 | $0 | 0 |
| `0x981e415e72dc01f78e463cb9a82cf9cd0536616b` |  | $1 | $19,995 | 0 |
| `0xee16e20ff43bb67408d5ddb6ba411972d359c29a` | owner side | $18,827 | $0 | 0 |
| `0xdd655969e158efedd57a4c483b420af51f357c79` |  | $12,565 | $0 | 0 |
| `0x043aa239e1f3d25b8c02c9437a82be99b6f6693d` |  | $8,371 | $0 | 0 |
| `0xbe97c7f79055cfa827ebf0c850dbc4f757cc7672` |  | $5,232 | $0 | 0 |
| `0x83926904a43d9a5f4a261f83f7bdcfebb5db1b0b` |  | $0 | $4,850 | 9195 |
| `0xd14b2bf2fc651309b423b1061e17706da94ce086` |  | $2,643 | $0 | 0 |
| `0xe17f8e501bf5e968e39d8702b30c3a8b955d8f52` |  | $1,452 | $0 | 4843 |

Gave an owner most of its ETH: `0x8cfee31bf3a57ec2c86d9e0f476bd36aca611fa5` to `0x0b29e5c7a2d37237f9e05074ea58466bed4d2cc2` (13 of its 13 runs); `0x243e80d6a66dd78d731e99d3b6f852b8b39638b3` to `0xe9ed3bbac9884ca6f080a2dd7ef95c6c3c592f6d` (2 of its 5 runs); `0xee16e20ff43bb67408d5ddb6ba411972d359c29a` to `0x4976b809f880a0c020f79889a0236d161116d248` (12 of its 12 runs).

Not the owners', by the first count: `mint` $1,000,000, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $999,747, `0x6bed3f0000abce755f39ca578dddddf85128e3f5` $917,165, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $902,464, `0xbd745fb0335388652272d37c6386a4a8fcfc9026` $202,108, `0x8d54f6f67897b1fb670a610c9cfff9f7f8c15dc8` $151,673, `0xb335fcba324dc44ee65e70e7f81a597e8493e3c7` $116,031, `0x2b9b7fe8afb04840452a8737f3674991f1694656` $66,507.

## 0x6a6830451cca618d5709e802bed1b2129a0ee5fc

Holds $1,711,763 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: 0xc517131adcd93738666fa116306b9bbd67456f89.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcf8a7fe945a81d5b867eaa1a67d5f04d9dccb758` | owner side | $1,711,762 | $0 | 0 |

Gave an owner most of its ETH: `0xcf8a7fe945a81d5b867eaa1a67d5f04d9dccb758` to `0x235e138a7e55958d087ebf09d45e46148af2596e` (6 of its 6 runs).

Not the owners', by the first count: none.

## 0x709fcd79d0b295ee9517d26ab4adaae80b6a8143

Holds $1,695,032 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $999,010 | $0 | 0 |
| `0x6d14645f47ac4850dcf02cddc325a6b693000120` |  | $0 | $738,542 | 0 |
| `0x816f722424b49cf1275cc86da9840fbd5a6167e9` |  | $588,586 | $0 | 2429 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $499,870 | $0 | 209 |
| `0x916de030b33be25f417f333aec984fea06b2ac46` |  | $0 | $300,362 | 0 |
| `0xf344213d38a099bb271783b16290dfe6dd9581ea` |  | $0 | $299,703 | 0 |
| `0xb8001c3ec9aa1985f6c747e25c28324e4a361ec1` |  | $299,703 | $0 | 0 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $299,703 | $0 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $119,882 | $0 | 0 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $99,974 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $99,901 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $99,901 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $99,801 | $0 | 0 |
| `0xfddab8fb73e77e0a534ed47e484099a49261b280` |  | $0 | $69,931 | 0 |
| `0x2e04564266197b0198f66cda0946295120b55985` |  | $0 | $38,490 | 0 |
| `0x5847dfd769568996148865d44369042225d8f8f2` |  | $0 | $23,394 | 0 |
| `0xfaf662aec46b1453e43a43dfcfc3867f07fb509a` |  | $0 | $15,984 | 0 |
| `0x114a59ba034d33f5654765afdf2080c15a978f83` |  | $0 | $14,996 | 0 |
| `0xd2647fc4c4bf7cc032c0d40240265818b744b550` |  | $0 | $9,997 | 0 |

Not the owners', by the first count: `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $999,010, `0xce43851485f437005ef3c1821e250c4d3c53b946` $499,870, `0x816f722424b49cf1275cc86da9840fbd5a6167e9` $444,626, `0xb8001c3ec9aa1985f6c747e25c28324e4a361ec1` $299,703, `0x83c41363cbee0081dab75cb841fa24f3db46627e` $299,703, `0x18e296053cbdf986196903e889b7dca7a73882f6` $119,882, `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $99,974, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $99,901.

## 0x1d7dda2fc86f0faa9e0577b3f013a7329882753e

Holds $1,646,054 in priced tokens. Owners' share: 39.5%, 39.5%, 39.5%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x32e142c21cf316b6c4f2910fc2f1e5d6f916855a` | owner | $554,801 | $2,028,291 | 0 |
| `0x1022a6b83542808921a21f4c548b2aba1ed2761d` |  | $2,028,290 | $77 | 0 |
| `0xa0b7dad2520109f2034a59e172a208dbfd0fb8a3` |  | $993,073 | $1 | 100 |
| minted or burned |  | $340,934 | $340,934 | 0 |
| `0xee9864abd8a0870b3812daf354014662c7c271aa` |  | $331,859 | $328,802 | 283 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $331,859 | 17575 |
| `0xd63070114470f685b75b74d60eec7c1113d33a3d` |  | $325,120 | $0 | 19340 |
| `0xa8020477c90dd0b28b962f8828afe92f41443df1` | owner | $101,864 | $0 | 0 |

Not the owners', by the first count: `0x1022a6b83542808921a21f4c548b2aba1ed2761d` $2,028,213, `0xa0b7dad2520109f2034a59e172a208dbfd0fb8a3` $993,072, `0xee9864abd8a0870b3812daf354014662c7c271aa` $3,057.

## 0xc3bfc8c27e69ade0b852de1524ae1e9d2019303c

Holds $2,435,141 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x96e2f6099860731cfdc0af700de862cf6eba4407` |  | $1,503,670 | $0 | 100 |
| `0x89214c8ca9a49e60a3bfa8e00544f384c93719b1` |  | $929,112 | $0 | 100 |
| minted or burned |  | $744,230 | $0 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $523,223 | 1035 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $523,145 | $0 | 3124 |
| `0x02912516d49de997db75b9d7858faae59209650b` |  | $0 | $221,563 | 6781 |

Not the owners', by the first count: `0x96e2f6099860731cfdc0af700de862cf6eba4407` $1,503,670, `0x89214c8ca9a49e60a3bfa8e00544f384c93719b1` $929,112.

## 0x5e8c9735a3eb81b3b6c2d40567c0eb1316025d6d

Holds $1,482,545 in priced tokens. Owners' share: 46.2%, 46.2%, 13.8%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3b9e71efa793288be73c5ebef9735d294256e72f` |  | $1,277,380 | $1,040,348 | 0 |
| `0xf786219ceb75fd2bb7bbffa859a6061a5d77df98` |  | $925,217 | $0 | 0 |
| `0x50db63002d387520bc427c767f492f31439aafa7` | owner side | $690,041 | $4,818 | 0 |
| `0xaa965eadb8a10129dbe20878f099e29834753e8e` | owner | $0 | $480,058 | 0 |
| `0x7ea2be2df7ba6e54b1a9c70676f668455e329d29` |  | $159,927 | $0 | 10660 |
| `0xbe51ddd7e3abd220507387ed6cdd92072a867d8f` |  | $0 | $49,987 | 0 |
| `0xdf0770df86a8034b3efef0a1bb3c889b8332ff56` |  | $5,191 | $0 | 17626 |

Gave an owner most of its ETH: `0x50db63002d387520bc427c767f492f31439aafa7` to `0xaa965eadb8a10129dbe20878f099e29834753e8e` (4 of its 4 runs).

Not the owners', by the first count: `0xf786219ceb75fd2bb7bbffa859a6061a5d77df98` $925,217, `0x3b9e71efa793288be73c5ebef9735d294256e72f` $237,032, `0x7ea2be2df7ba6e54b1a9c70676f668455e329d29` $159,927, `0xdf0770df86a8034b3efef0a1bb3c889b8332ff56` $5,191.

## 0xe79718fe76c718fe98a9a3d106fca773a40861a3

Holds $1,530,685 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x5f39524ed45091abdf3caff7399c426d7c5f7f04, 0x70e755e15ac5c6f8b2612f318a5cede11d77bede, 0x79b998ded1f4503ce3a0a76993c72a65449f4590, 0xf923b55f4f88d948b796c4e2fa7b4db8d06a4d02.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x59a0f98345f54bab245a043488ece7fcecd7b596` |  | $198,961,391 | $2,999,223 | 100 |
| `0x385754eb0149d73900de6f218dd42817de9d269e` |  | $0 | $25,046,927 | 100 |
| `0xd4295f13e6d74fa17cfd3124ad3d4991c61e12fb` |  | $0 | $22,903,053 | 0 |
| `0x39a88b066885029f42dcfaae332031d54c50f27e` |  | $0 | $20,383,918 | 0 |
| `0x0bf232a6f953b398a07e1b842ad808cdcbd9f5a9` |  | $399,896 | $12,857,761 | 0 |
| `0x470458c91978d2d929704489ad730dc3e3001113` |  | $0 | $13,032,936 | 2472 |
| `0x44cc287edf31497166353fb795dfc8491d98a3c3` |  | $0 | $12,762,006 | 0 |
| `0x2fbcfc95988f522e12c19455425035a1e1065ab6` |  | $10 | $12,216,510 | 0 |
| `0xb25306bff0aca07e1287172275f5424c6045cf38` |  | $0 | $8,647,153 | 0 |
| `0x98f8d14cd388eb4c8e6790de37193c20be45b6bf` |  | $0 | $7,694,908 | 0 |
| `0x5dd849d3cdeccac32a2f6a86b44bd0d6234f58c1` |  | $0 | $6,535,464 | 45 |
| `0x5cf3a9566747b8ffedbc7f98facc19e30a87c3a9` |  | $0 | $4,734,858 | 0 |
| `0x17869a1dfaf175f1ae0de1e9710d939690b3ada5` |  | $0 | $4,476,049 | 0 |
| `0x56ca462182fb97ed8ada8f4ad835cb6baeeab972` |  | $0 | $4,417,447 | 0 |
| `0x85464b207d7c1fce8da13d2f3d950c796e399a9c` |  | $0 | $4,417,447 | 0 |
| `0x2a33d2ded69f3170356adc979f45bb42b81cd6f7` |  | $0 | $4,395,361 | 0 |
| `0xfea362fc6c569392f75c0f208208092f08e087ae` |  | $0 | $4,056,495 | 3034 |
| `0x1fc0a4550a40364690584433350ffbb8d7798688` |  | $0 | $3,588,072 | 0 |
| `0x6c94e4fe289c70d60ba5f4e50bebd5b96c933d35` |  | $0 | $3,031,032 | 0 |
| `0x3c330d86adfc8511eeef4abf4a3ef0a8b2b3a82d` |  | $199,948 | $2,513,807 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,187,044 | $1,439,089 | 16165 |
| `0x12963418150e259068620f2889beacac7c990569` |  | $0 | $2,385,422 | 45 |
| `0x5d5f31971a0aac6b27fb03b431ad5acc860d2e8d` |  | $0 | $2,242,297 | 0 |
| `0x97db11b279b14201324aab547d5fe486934cc75b` |  | $0 | $2,020,688 | 0 |
| `0xedd5e2dcb9ec81bda9e2dfbdf5f08329b0768973` |  | $477,084 | $1,407,399 | 0 |
| `0x4c19290275672cd0a2f5e17f50e45fd54119e57a` |  | $1,618,899 | $126,548 | 100 |
| `0x32ae39328a08d7e443b54a7274491b394213a315` |  | $0 | $1,381,557 | 0 |
| `0x929b4cc29a8e7edfe9ef8b6d4dc7920804f1d135` |  | $0 | $1,126,804 | 3034 |
| `0xc4151dd19a38e7224793f5ad8fbdd912750e3565` |  | $1,096,226 | $0 | 100 |
| `0x8180d59b7175d4064bdfa8138a58e9babffda44a` |  | $0 | $954,169 | 100 |

Gave an owner most of its ETH: `0x4c19290275672cd0a2f5e17f50e45fd54119e57a` to `0x27425aa86c84d310864c2e03a564bea3e549fa92` (75 of its 75 runs); `0xb6d1621b770a088c16bfec22bad00f77d874d011` to `0xf923b55f4f88d948b796c4e2fa7b4db8d06a4d02` (31 of its 148 runs).

Not the owners', by the first count: `0x59a0f98345f54bab245a043488ece7fcecd7b596` $195,962,168, `0x4c19290275672cd0a2f5e17f50e45fd54119e57a` $1,547,337, `0xc4151dd19a38e7224793f5ad8fbdd912750e3565` $1,096,226, `0x1b352e02986b1f8fa870b28fc1ae51f035a04c55` $232,725, `0xdbf5e9c5206d0db70a90108bf936da60221dc080` $199,938, `0xef5276b4291af759808b4289b757d57a37a31995` $58,740, `0xf8191d98ae98d2f7abdfb63a9b0b812b93c873aa` $30,037, `0x70608b1809c93ec57160c266a38322144e9a9d28` $13,518.

## 0x9b39f671bad9208534ac93e73645f98d2dd2f57f

Holds $1,507,885 in priced tokens. Owners' share: 3.4%, 5.7%, 3.4%. Former owners: 0x0003ee8bd2b7eaa8ddb2be2366c793d44845fe93.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9a6e22aaee298f9c56965bb91d1d930daaa2b297` |  | $3,296,451 | $12,509 | 100 |
| `0xdadc837768f4281ea6627fd6217d0aa7551552ce` |  | $0 | $2,944,696 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $665,159 | $934,102 | 16165 |
| minted or burned |  | $988,850 | $99,985 | 0 |
| `0xeafff8d9faf9ad61a89bcd42d9fd69d588d09ad8` |  | $0 | $327,303 | 45 |
| `0x4e887a3b4ea21e0e55a1e0c45a5dc139ca092c68` |  | $101,130 | $169,957 | 0 |
| `0x56a080fbb34c916054737ffca1fe9bf1c44ca3bc` |  | $248,686 | $0 | 3299 |
| `0xbbb56e071f33e020daeb0a1dd2249b8bbdb69fb8` |  | $0 | $246,318 | 23342 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $108,435 | $99,974 | 2400 |
| `0x10a1fdadff2e8432e13c912e51bdc336cf2ffd7d` | owner | $199,420 | $0 | 0 |
| `0x0528a3714041ccc0b33ab7945ae46278e31d2a0d` |  | $0 | $170,956 | 0 |
| `0xd1dfcdbf18d8e2e564c05261d1dbed4dfd335b95` |  | $160,039 | $0 | 100 |
| `0xcd4e76de5dd1af5c9f7a8e054ba522f22a3d4870` |  | $140,963 | $0 | 100 |
| `0x8c1c499b1796d7f3c2521ac37186b52de024e58c` |  | $123,726 | $3,996 | 11293 |
| `0x226092b6c1aacb517bfca1ba4f86653589bf5bcc` | owner side | $126,967 | $0 | 0 |
| `0x9f76d2b000535d84c15e45306377a1f88b3d8ef9` |  | $96,258 | $0 | 100 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $87,378 | $0 | 6889 |
| `0xfa3811e5c92358133330f9f787980ba1e8e0d99a` |  | $81,979 | $0 | 100 |
| `0x973d39618dc5164964f779fd467c4f4e4e75c50f` |  | $67,233 | $0 | 0 |
| `0xf732f289fa4f8e9904786381d8f3ac6531a69586` |  | $0 | $49,987 | 100 |
| `0x9ae9bc5b4344a99c3faebbbf617604fed59b12d5` |  | $37,890 | $0 | 100 |
| `0x26be912e14ded267e70f38d5d496349a61487481` |  | $29,442 | $0 | 0 |
| `0xc8af09e244cb6fb8da133eccf8abc06c3a610c95` |  | $2,999 | $19,995 | 100 |
| `0x845b10c0de53f0023b08d51ba0b7f0c89e145d67` |  | $19,745 | $0 | 0 |
| `0x46ba4b5d765e0541b3cbb00a699faf66c125adbc` |  | $19,495 | $0 | 0 |
| `0xb06265ed978209652ead4b532417a7b1490eb81c` |  | $0 | $19,245 | 0 |
| `0xa6e539bd82aa834c588d66c8bcb5c0905c466515` |  | $17,183 | $0 | 100 |
| `0x2e433cc359ac7063c2729709524c1780dc005c4d` |  | $15,396 | $0 | 0 |
| `0x5f5db83dcc574bbc688520bfe4819b7641168dfd` |  | $0 | $14,996 | 0 |
| `0x5e86760f7b2264ec3f1b4a49674cd93746b4c033` |  | $0 | $14,996 | 100 |

Gave an owner most of its ETH: `0x6d91fe2446153875a4c43f4126f576ef7e2f7b5f` to `0xc334268e52162c71a2168a5ec357122ab2435e56` (14 of its 14 runs); `0x885fe0722ebaa70c5b4194b3549b0e7447930d7a` to `0x5d355b008de11cbcaf5ed4825672f2bb4a73953a` (18 of its 48 runs); `0x226092b6c1aacb517bfca1ba4f86653589bf5bcc` to `0x5d355b008de11cbcaf5ed4825672f2bb4a73953a` (16 of its 48 runs); `0x096a8465e1c2c509499811ced7046cdcad5c892f` to `0x5d355b008de11cbcaf5ed4825672f2bb4a73953a` (4 of its 48 runs); `0xbe8e4f6073c2b88b869eb502571310e86bfcce85` to `0xffa91aecf70a0c988d2c0fd9808f8416e7700166` (3 of its 27 runs); `0xfe85a812ff2c4118580cbbd81a1d388735886f77` to `0xffa91aecf70a0c988d2c0fd9808f8416e7700166` (4 of its 27 runs); `0xf27102610a0997e22fa35246830c9ced661525eb` to `0xffa91aecf70a0c988d2c0fd9808f8416e7700166` (20 of its 27 runs).

Not the owners', by the first count: `0x9a6e22aaee298f9c56965bb91d1d930daaa2b297` $3,283,942, `0x60acdad3da86232913c9897083ac1e1f6c4d86c0` $356,607, `0x5bd13f343ac1b2ce4001ce5ec98757adda91f0f1` $241,135, `0xb3fa262d0fb521cc93be83d87b322b8a23daf3f0` $195,784, `0xd1dfcdbf18d8e2e564c05261d1dbed4dfd335b95` $160,039, `0xcd4e76de5dd1af5c9f7a8e054ba522f22a3d4870` $140,963, `0x9f76d2b000535d84c15e45306377a1f88b3d8ef9` $96,258, `0xa197eb1a9bfe6143b2d6499897fc1e3c1cfacbb2` $94,956.

## 0xde3de0eb11bfd28a97a9966770a940351622ea6c

Holds $1,498,862 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd2b7667f2b927da879b11319a1bcc4a4b623237a` |  | $600,400 | $0 | 100 |
| `0xdd5c6b82354cab4f6fab08630bc6dbc838408e5c` |  | $499,870 | $0 | 0 |
| `0x960c2048db394575e30498415ea590666a17aaee` |  | $199,948 | $0 | 0 |
| `0xac8e9305dc7ac95685c7d52e759c35acd9eb90ff` | owner | $169 | $150,038 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $112,557 | $3,247 | 16165 |
| `0xa9460e265e7a81bcd0bd15cca071490e2cbd9089` |  | $0 | $84,978 | 0 |
| `0x2faf487a4414fe77e2327f0bf4ae2a264a776ad2` |  | $74,981 | $0 | 0 |
| `0x75afaece8cf2a7974b1e541648923afd9339b3f8` |  | $74,981 | $0 | 0 |
| `0x32b21cf35bb38b2304914bb256da77f12b9ae825` |  | $49,987 | $0 | 0 |
| `0xbbb6e8eabfbf4d1a6ebf16801b62cf7bdf70ce57` |  | $49,987 | $0 | 0 |
| `0x5c985e89dde482efe97ea9f1950ad149eb73829b` |  | $49,987 | $0 | 0 |
| `0x564286362092d8e7936f0549571a803b203aaced` |  | $49,887 | $0 | 0 |
| `0x14726f1da3dd62f88c4b2a206a0a913a5195b94a` |  | $0 | $41,989 | 100 |
| `0x5e8e586847a355448eed4a05b099611ad858273e` |  | $24,994 | $0 | 0 |
| `0x76d610b7bf471f55280641b073fc0d2701731912` |  | $0 | $19,995 | 0 |
| `0x2eb316b5674a633e77861373316b432f2181b76a` | owner | $0 | $11,997 | 0 |
| `0x3b7b918f138f558a311757eb4a249536424ac873` |  | $9,997 | $0 | 0 |
| `0x5da7351a4cb03c33e11f51841bc614d985812821` |  | $7,539 | $0 | 0 |
| `0xa105c3abedbaf4295ac6149bf24d5311f629934c` |  | $6,494 | $0 | 4137 |
| `0x6d70fdecf52142a76f07d586cfcbf3b14f12586d` |  | $2,999 | $0 | 100 |
| `0x253d9742f4f93e646292e13a970c66f96408043b` |  | $0 | $2,299 | 0 |
| `0x5ce95bff1297dadbdcf9929a10bd02bdfab0dcc6` |  | $0 | $1,999 | 100 |

Gave an owner most of its ETH: `0xce4b4125c669f5a18820df4370fa7ac0612f2b61` to `0xac8e9305dc7ac95685c7d52e759c35acd9eb90ff` (3 of its 17 runs).

Not the owners', by the first count: `0xd2b7667f2b927da879b11319a1bcc4a4b623237a` $600,400, `0xdd5c6b82354cab4f6fab08630bc6dbc838408e5c` $499,870, `0x960c2048db394575e30498415ea590666a17aaee` $199,948, `0x2faf487a4414fe77e2327f0bf4ae2a264a776ad2` $74,981, `0x75afaece8cf2a7974b1e541648923afd9339b3f8` $74,981, `0x32b21cf35bb38b2304914bb256da77f12b9ae825` $49,987, `0xbbb6e8eabfbf4d1a6ebf16801b62cf7bdf70ce57` $49,987, `0x5c985e89dde482efe97ea9f1950ad149eb73829b` $49,987.

## 0xd025f68829986a4d328c7934b8440ee75867a902

Holds $1,573,296 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x288fe4990c40fd728cb41d78fc084e2cab3be77d` |  | $0 | $1,598,855 | 23 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $1,422,590 | $0 | 0 |
| `0x4567c5b5b0899cf676a019507cb0671543438bae` |  | $749,806 | $0 | 100 |
| `0xab1e737f13817147a74f6642001f28d6dd7de242` |  | $544,085 | $15,531 | 0 |
| `0x4dba16cd4e26e73dfd1ad4e2d3544790be990b42` |  | $0 | $499,870 | 100 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $359,907 | $0 | 209 |
| `0xc876d8d502db161cd2b1eb96cdf574aaa30b6492` |  | $304,592 | $1,972 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $273,145 | $0 | 0 |
| `0x9706128269f3476a1bd1a511c75bea75422a1edb` |  | $196,182 | $0 | 2739 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $125,898 | $0 | 0 |
| `0xcabad6341f9eb98bd17138d462068cb3cda8780c` |  | $0 | $122,614 | 0 |
| `0x60fa3cff7e3bea8748dfcd8313882ff58ccee0cd` |  | $0 | $119,969 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $114,323 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $100,679 | $0 | 0 |
| `0xddc328d94a3d0b36b9e022d26a27d14b99b86cd0` |  | $0 | $79,979 | 0 |
| `0x51ce697b639a76e10a507f4861f23f984e47eaf6` |  | $0 | $74,981 | 0 |
| `0x49aafab0f6151fdc186dbeb1c4458d9e96e61141` |  | $0 | $62,751 | 0 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $55,463 | $0 | 0 |
| `0x535b29854fb2d22ed3739aada06598e0fde6d0f5` |  | $0 | $39,990 | 0 |
| `0x33ba2d47d9f27d9c71c13c58d0d2e567070b0a38` |  | $0 | $39,990 | 0 |
| `0x07e0d811f266b7f65fd022ba4bdab562ce067420` |  | $0 | $39,990 | 0 |
| `0xf7845cc3d24a511e15a0368871465f0dc5ae4fb1` |  | $31,061 | $0 | 23 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $29,374 | $0 | 0 |
| `0x1a279ee7776f2797f0a1759d5a681e79e726c935` |  | $0 | $24,994 | 0 |
| `0x3b98b9e9cb75c1cb1729aab8f09ced2936505e4f` |  | $23,741 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $22,858 | $0 | 6889 |
| `0xc9ea8dd7879b2588365b2438d9df49664b2fdc0c` |  | $0 | $19,995 | 45 |
| `0x890779f543901aba4a0cb2645d562a1e3f1b4694` |  | $0 | $19,995 | 0 |
| `0x3c6490197e222e3db9a50ff86b7a4f5d9e90649c` |  | $0 | $19,995 | 0 |
| `0x6cbb03959d747dc539db07204c31b829353c13e9` |  | $0 | $19,995 | 45 |

Gave an owner most of its ETH: `0x75ff9be7d140a527597ad17600d874ef4d5f6bee` to `0xf1b2efaed226237999235b816ac98919382231e0` (52 of its 52 runs); `0x7e982d89f10b60ccd0614ffa0f0e4f93a5b2b102` to `0x0b7c95abeeed6a56ff38e81e3842a1507838ba9c` (1 of its 1 runs).

Not the owners', by the first count: `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $1,422,590, `0x4567c5b5b0899cf676a019507cb0671543438bae` $749,806, `0xab1e737f13817147a74f6642001f28d6dd7de242` $544,085, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $359,907, `0xc876d8d502db161cd2b1eb96cdf574aaa30b6492` $303,167, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $273,145, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $125,898, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $114,323.

## 0xaa70023e9d8c10cc96a577954c555dea9557a203

Holds $1,452,398 in priced tokens. Owners' share: 1.3%, 1.8%, 0.9%. Former owners: 0xb260f6dba23f2d440f526ecfcd459f8dbed82cda, 0x67f118166ba2745656f99ea58d62c002c26cca18.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf6b6f07862a02c85628b3a9688beae07fea9c863` |  | $999,741 | $0 | 0 |
| `0x6c42a0b5d13059fa36d5567ab04f83bab57bbf0e` |  | $501,285 | $448,356 | 0 |
| `0x52f8592baaf3b90bc94cb52f06c086080858e4d7` | owner side | $504,832 | $262,346 | 0 |
| `0x54d250405d22e858d125ce2c1affc7d73afe6029` |  | $502,590 | $0 | 23 |
| `0x67f118166ba2745656f99ea58d62c002c26cca18` | former owner | $7 | $486,715 | 0 |
| `0xefba1294a1617df4c83b60260955418e50c8537e` |  | $0 | $484,387 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $280,516 | $169,097 | 16165 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $352,425 | $0 | 6889 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $250,136 | 3124 |
| `0xfa103c21ea2df71dfb92b0652f8b1d795e51cdef` |  | $201,435 | $0 | 4295 |
| `0xfe86f124905fd3674d0a0e091a28830a0c34aa59` |  | $0 | $122,068 | 0 |
| `0xe6b1de575e7e610889ea21024834e120f92033a3` |  | $55,474 | $52,343 | 9746 |
| `0x3e4b5edc6cbdb741f3836501de7f6507c9f55f59` |  | $0 | $98,260 | 0 |
| `0x397b28d85d77fef1576e129bb35b322c2bee1ba1` |  | $97,408 | $0 | 100 |
| `0x286f2913efba44727c5e9a75dfa93a0eb15f230e` |  | $67,884 | $92 | 100 |
| `0xc0f1b5c217adf2c93ee06af152b999c8783ac411` |  | $0 | $67,960 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $58,885 | $0 | 0 |
| `0x0c9b2ae5692d29291e96f994a0cef46364a14c23` |  | $0 | $49,250 | 0 |
| `0xceb69f6342ece283b2f5c9088ff249b5d0ae66ea` |  | $49,110 | $0 | 0 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $29,724 | $17,156 | 5686 |
| `0xc15e696e579104635a56d6e29904455513f6fad0` | owner side | $0 | $32,635 | 0 |
| `0x0f4a1d7fdf4890be35e71f3e0bbc4a0ec377eca3` |  | $19,995 | $11,540 | 14424 |
| `0xa489faf6e337d997b8a23e2b6f3a8880b1b61e19` |  | $30,596 | $0 | 100 |
| `0xea9dd5dd36b4cff89be3a5ac650d774e89f36995` |  | $0 | $30,492 | 0 |
| `0x62e0d4107c483ea59e78cccfe5f385effcf29c54` |  | $0 | $28,034 | 0 |
| `0xdef9e3b9e082b7e520bef848e72edc3bec0f1b8d` |  | $0 | $23,850 | 0 |
| `0x2b30ae7201fa3bb9b6155765cab22b767f1e87ab` |  | $0 | $22,890 | 0 |
| minted or burned |  | $21,926 | $0 | 0 |
| `0xdbf5e9c5206d0db70a90108bf936da60221dc080` |  | $21,277 | $0 | 0 |
| `0x4c18fff6c7845adeec708d771f41cba64cc6f215` |  | $16,663 | $0 | 100 |

Gave an owner most of its ETH: `0xefba1294a1617df4c83b60260955418e50c8537e` to `0xd062298ce5bb55618a7f51d6b1a04133549655e9` (2 of its 2 runs); `0x67f118166ba2745656f99ea58d62c002c26cca18` to `0xc07b498ccef000eb13b590dcb0e976951c145ff3` (5 of its 5 runs); `0xc15e696e579104635a56d6e29904455513f6fad0` to `0xb260f6dba23f2d440f526ecfcd459f8dbed82cda` (2 of its 58 runs); `0x52f8592baaf3b90bc94cb52f06c086080858e4d7` to `0x67f118166ba2745656f99ea58d62c002c26cca18` (9 of its 45 runs).

Not the owners', by the first count: `0xf6b6f07862a02c85628b3a9688beae07fea9c863` $999,741, `0x54d250405d22e858d125ce2c1affc7d73afe6029` $502,590, `0x6c42a0b5d13059fa36d5567ab04f83bab57bbf0e` $402,392, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $296,676, `0xfa103c21ea2df71dfb92b0652f8b1d795e51cdef` $158,498, `0x397b28d85d77fef1576e129bb35b322c2bee1ba1` $97,408, `0x286f2913efba44727c5e9a75dfa93a0eb15f230e` $67,791, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $58,885.

## 0x0eb28da5aa4e42491cbbb5128778cff8c2db627c

Holds $1,435,691 in priced tokens. Owners' share: 2.4%, 2.4%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2be5236a81164db698463109974be017dec9b7d8` |  | $1,436,055 | $199,950 | 0 |
| `0xc6fe7b7fbc7ef114284896a6631251cf54a8c304` |  | $599,406 | $0 | 0 |
| `0xbc3e3616c434f26f0af4641f28a6d38d9d72a420` |  | $0 | $394,247 | 45 |
| `0xad3b757366b290311391a30bac301c4330a8b055` | owner side | $34,408 | $39,990 | 0 |

Gave an owner most of its ETH: `0xad3b757366b290311391a30bac301c4330a8b055` to `0x7447acaf440b605e9adfb2c8b7f5a53feff53495` (2 of its 4 runs).

Not the owners', by the first count: `0x2be5236a81164db698463109974be017dec9b7d8` $1,436,053, `0xc6fe7b7fbc7ef114284896a6631251cf54a8c304` $599,406.

## 0xab7ca711b0f5d0c6389679d68a4ca4aa4c736316

Holds $1,431,305 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x7b0029af59edafb200c2c8dafbea50f11e873941, 0x9e67adffdfaca157efbc1f0a1785d4d873c20e22.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,843,306 | $915,994 | 16165 |
| `0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101` |  | $1,174,238 | $0 | 23406 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $257,094 | $0 | 3124 |
| `0x65eca235e51a71c850f91af2852c00596073f649` |  | $0 | $235,282 | 0 |
| `0x42a14a8f24e05c6b2d6969bd96d4f32986f97fe0` |  | $0 | $143,963 | 0 |
| `0x1deb64680044b126e20504302fb05b3fed588ccf` |  | $99,974 | $0 | 100 |
| `0x1482bb6ec6face39ab5dd0f9655e5ebb8a964cea` |  | $0 | $93,102 | 0 |
| `0x0952e76033dd44c6a6bcbd361eed1012bea4c7cf` | owner side | $0 | $76,483 | 0 |
| `0xc36442b4a4522e871399cd717abdd847ab11fe88` |  | $6,603 | $61,579 | 24384 |
| `0x930a88b2c184148fd25b2c6ae78fdb82905f00d4` |  | $0 | $37,459 | 0 |
| `0xfbef461b0517f1026f35259d90d9d7bc8e0a4c77` |  | $0 | $29,992 | 0 |
| `0x07ffe016bb04ae822b4a1e38a644f56653ef020e` |  | $0 | $23,092 | 0 |
| `0x3a12fe5e0477efb4ffb1a656570cd4ce6ecbf390` |  | $2,489 | $16,559 | 0 |
| `0x7da54034a82975f7bd28b10365e954ab82deadba` |  | $15,178 | $0 | 0 |
| `0xdf1b084bd3b90370a66ebcfaa0224fa073cc529e` |  | $0 | $12,997 | 0 |
| `0x2691c3e8eaeb0e09492398d2a563cf78f25761c5` |  | $0 | $11,648 | 0 |
| `0x9741aeec69aae9a1582c46804cf1203064fe4f3c` |  | $0 | $7,161 | 0 |
| `0xe356076f2ab4fff95ead7cbae1fe4f55d6d8b7e6` |  | $0 | $5,720 | 0 |
| `0xc4830bfd1cce5af7b92de2b05c528e79d61cf6c2` |  | $0 | $5,572 | 0 |
| `0x5b8b53c84f2fff4d1cd7c4445ad5aba0f2251b5a` |  | $0 | $4,009 | 100 |
| `0xb27098da73c02b90e83d4f7dd8ca8444f6a497b8` |  | $0 | $4,003 | 0 |
| `0x200b8a3d56c5599bffc077b4870211e05f69bc59` |  | $0 | $3,079 | 23 |
| `0x36fbaaef39a4cce072ba4aba80e47eb86a721e79` |  | $0 | $2,771 | 0 |
| `0x5e536919abc2b0df86de137d4ba17ab95021509d` |  | $0 | $2,499 | 0 |
| `0xc693d87ea43656cd5494065a531381338e6d56a3` |  | $0 | $2,239 | 0 |
| `0xad897f9e1adeaf1d13805355c2d7e612ff6c8a54` |  | $0 | $2,001 | 0 |
| `0x408c50538839d370b183d9cce635e6ab333db80c` |  | $0 | $1,710 | 0 |
| `0x38a0e202fe1f2e1b08cd27695aab3c98fa1409fe` |  | $0 | $1,616 | 0 |
| `0x27e9f3d1354a735a37a564fd2a9dd905c944a08e` |  | $0 | $1,555 | 0 |
| `0xf13ccd4013da3dc7b2dfbb2397dc9f5db8c1a44d` |  | $0 | $1,539 | 0 |

Gave an owner most of its ETH: `0xad14397e31fb8e262eb69685a9c0cadd99a6ac7a` to `0xc8a682f0991323777253ffa5fa6f19035685e723` (2 of its 2 runs); `0x9509bab3cb1f7416ed899b2ed95c712c64eb9083` to `0x07f878668a335bbd7c0f8c94278ddbfdc7667b0a` (22 of its 22 runs); `0x9fbad90a45b24c73a8d9fbd2eda59f295a5c080c` to `0x9509bab3cb1f7416ed899b2ed95c712c64eb9083` (6 of its 57 runs); `0x0952e76033dd44c6a6bcbd361eed1012bea4c7cf` to `0x9509bab3cb1f7416ed899b2ed95c712c64eb9083` (16 of its 57 runs); `0x0d39958af22d7404e463cbebc1d6508a3164e3cd` to `0x7b0029af59edafb200c2c8dafbea50f11e873941` (9 of its 20 runs); `0xd9c6ee1547fd6d48f8872dd866473893bbe8a1ab` to `0x9e67adffdfaca157efbc1f0a1785d4d873c20e22` (7 of its 7 runs).

Not the owners', by the first count: `0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101` $1,174,238, `0x1deb64680044b126e20504302fb05b3fed588ccf` $99,974, `0x7da54034a82975f7bd28b10365e954ab82deadba` $15,178, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $1,500.

## 0xaa2461f0f0a3de5feaf3273eae16def861cf594e

Holds $1,893,338 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xba037e4746ff58c55dc8f27a328c428f258ddacb, 0x5d49dbcdd300aecc2c311cfb56593e71c445d60d, 0xcac616fffb687cbddd250b2ae6f672449462985c, 0x329c54289ff5d6b7b7dae13592c6b1eda1543ed4, 0x45d11217458aee68a4d976a8f17e2e24fc5898a1, 0xb647055a9915bf9c8021a684e175a353525b9890, 0xa2dcdd6e0b5e0d118e2fa8922552ac0fe26efe58.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $64,755,562 | $39,981,710 | 0 |
| `0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c` |  | $81,877,613 | $0 | 2309 |
| `0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8` |  | $20,974,993 | $57,037,842 | 2400 |
| `0x53cb4bb8f61fa45405dc75f476fadad801e653d9` |  | $0 | $65,257,287 | 100 |
| `0x02dacf22dab18a5030b07aa29470f6666c9204f8` |  | $0 | $26,171,261 | 100 |
| `0x00907f9921424583e7ffbfedf84f92b7b2be4977` |  | $11,448,143 | $11,591,542 | 2400 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $8,316,726 | $8,506,483 | 16165 |
| `0x18efe565a5373f430e2f809b97de30335b3ad96a` |  | $8,508,888 | $3,522,116 | 1853 |
| `0x6c96de32cea08842dcc4058c14d3aaad7fa41dee` |  | $3,592,260 | $7,992,080 | 2739 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $4,733,129 | $4,014,821 | 2400 |
| `0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0` |  | $3,998,558 | $3,997,501 | 22786 |
| `0x06179f7c1be40863405f374e7f5f8806c728660a` |  | $1,523,372 | $6,396,001 | 1166 |
| `0xfa1fdbbd71b0aa16162d76914d69cd8cb3ef92da` |  | $7,855,301 | $0 | 1909 |
| `0x6a000f20005980200259b80c5102003040001068` |  | $7,163,223 | $0 | 24562 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $4,224,523 | $2,112,261 | 2400 |
| `0x22740deba78d5a0c24c58c740e3715ec29de1bfa` |  | $5,518,536 | $730,969 | 100 |
| `0x365084b05fa7d5028346bd21d842ed0601bab5b8` |  | $0 | $5,917,297 | 21498 |
| `0xdeadd8ab03075b7fba81864202a2f59ee25b312b` |  | $5,382,980 | $0 | 100 |
| `0x4ad8bf8e4fbaf415d51eb394a2e097ff150353c2` |  | $4,545,453 | $0 | 0 |
| `0xfd78ee919681417d192449715b2594ab58f5d002` |  | $0 | $4,168,920 | 9295 |
| `0x0d05a7d3448512b78fa8a9e46c4872c88c4a0d05` |  | $4,013,627 | $0 | 17084 |
| `0xcdb4fa6ba08bf1fb7aa9fdf6002e78edc431a642` |  | $3,342,363 | $0 | 100 |
| `0x082738d007001080a00099a000004f3006152085` |  | $0 | $3,083,072 | 5139 |
| `0x000010036c0190e009a000d0fc3541100a07380a` |  | $0 | $2,996,530 | 4431 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $2,137,225 | $0 | 2400 |
| `0xcf5540fffcdc3d510b18bfca6d2b9987b0772559` |  | $1,900,401 | $0 | 14721 |
| `0x3167c452fa3fa1e5c16bb83bc0fde4519c464299` |  | $881,028 | $877,727 | 5428 |
| `0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5` |  | $1,599,652 | $0 | 680 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $1,327,808 | 3124 |
| `0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34` |  | $1,263,613 | $0 | 12470 |

Gave an owner most of its ETH: `0xe26acd332dab8c64b70dc95da74b07a5265f3387` to `0x5d49dbcdd300aecc2c311cfb56593e71c445d60d` (10 of its 10 runs); `0x9118964074e2aa11393ce0797264759db2f2ef69` to `0xcac616fffb687cbddd250b2ae6f672449462985c` (4 of its 7 runs); `0xaa088dff3dcf619664094945028d44e779f19894` to `0x45d11217458aee68a4d976a8f17e2e24fc5898a1` (1 of its 47 runs); `0xe1d06a2376b3f49259b70c5ffd59996dde9872e6` to `0x45d11217458aee68a4d976a8f17e2e24fc5898a1` (1 of its 47 runs); `0x3e4a9f478c0c13a15137fc81e9d8269f127b4b40` to `0xb647055a9915bf9c8021a684e175a353525b9890` (4 of its 16 runs).

Not the owners', by the first count: `0x22740deba78d5a0c24c58c740e3715ec29de1bfa` $5,861,436, `0xdeadd8ab03075b7fba81864202a2f59ee25b312b` $5,382,980, `0x4ad8bf8e4fbaf415d51eb394a2e097ff150353c2` $4,545,453, `0xcdb4fa6ba08bf1fb7aa9fdf6002e78edc431a642` $3,342,363, `0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c` $2,035,939, `0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5` $1,437,077, `0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34` $1,263,613, `0xc71ea051a5f82c67adcf634c36ffe6334793d24c` $246,045.

## 0x9e902766d3e2e33aa07c4433919cca6a2c6b96d0

Holds $1,387,766 in priced tokens. Owners' share: 81.9%, 79.3%, 81.9%. Former owners: 0xad98cf85468aa302b9ed220bc6ebff10c9a6f093, 0x3a43a5269fd3db8dbc1f92bbe07c21e8ddc383ea, 0xbabe38a9bed1c705bde6df600e49ce710403e856, 0x61136b6f3830a5ff3e225fd95ed2729a39e78ae1, 0x4338159d591cab1b69f779b514e8bfcabc0471a3, 0x4fccd0eeaa2142ab1431d05e3634737b0b5887bf, 0x7240421951e70cdec81c38e5f9da853e6ef1f710, 0xadaf22d0e9c924a7299daff5ee6a74b999e1f21e, 0xfe2b1f7eb806c07c3bbd1c5c4f78b80d4c973c2e.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,399,432 | $2,399,378 | 16165 |
| `0x4338159d591cab1b69f779b514e8bfcabc0471a3` | former owner | $2,133,294 | $2,010,479 | 0 |
| `0x777777c88816da7d5bc4eddca9fc96e0bb1fb9e2` | owner side | $1,697,867 | $2,198,685 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $2,094,967 | $0 | 0 |
| `0x6c7769a2b6babc47e16ee19105bf5d7ce27d81d7` |  | $401,912 | $999,102 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $206,423 | $202,140 | 2400 |
| minted or burned |  | $202,117 | $202,117 | 0 |
| `0xde79aaa2f54160b45ef69e1c4b8fc4c290cd5b88` |  | $4,999 | $296,273 | 23 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $294,478 | $0 | 6889 |
| `0x8fc2f7b12c29e6d16e032bf6ba642441dddf2472` |  | $0 | $241,437 | 0 |
| `0x134e97ba16c3787977e8f8413026d9adf06e2f39` |  | $0 | $230,072 | 0 |
| `0x4105bd1e5345b3fcbef0357753cedb1f90a0152b` |  | $224,952 | $0 | 100 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $224,936 | $0 | 0 |
| `0x83f20f44975d03b1b09e64809b757c47f942beea` |  | $0 | $200,009 | 10925 |
| `0x333345727be2ec482baf99a25cb1765cb7b78de6` |  | $99,974 | $99,901 | 0 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $149,854 | $0 | 0 |
| `0xfc8632e951af4278085486c5cca84793a708063b` |  | $0 | $142,324 | 0 |
| `0x53a393fbc352fad69baedefa46c4c1085bb6d707` |  | $119,969 | $0 | 0 |
| `0xa5e0ecb5d075e86c3bf5d1b1042e154fee9a4798` |  | $0 | $100,024 | 0 |
| `0x4d1b6c2b88923182c328195598ae6a47653dcd7d` |  | $99,974 | $0 | 0 |
| `0xfa4fc4ec2f81a4897743c5b4f45907c02ce06199` |  | $99,974 | $0 | 0 |
| `0x7eb6c83ab7d8d9b8618c0ed973cbef71d1921ef2` |  | $99,974 | $0 | 0 |
| `0x094a39321ad8ccc2450bfba50dc540dae814dc1c` |  | $0 | $67,483 | 45 |
| `0x35ad557587d0a644dde0e43335a32c81fa20c1a9` |  | $0 | $64,983 | 0 |
| `0x61136b6f3830a5ff3e225fd95ed2729a39e78ae1` | former owner | $4,999 | $59,909 | 0 |
| `0x048a8ff47c31b796cc8731ebf9886ddf19e34b9e` |  | $49,987 | $0 | 0 |
| `0x46e333eeae3e678463336df1176d0aaa122e75e1` |  | $0 | $49,987 | 0 |
| `0xc2871d26cecc9796b7d9ee60764d88781fe9eec8` |  | $49,987 | $0 | 0 |
| `0x195cdd482fab5d3876a8e2cb1d293b7828b661a4` |  | $368 | $49,212 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $47,475 | $0 | 0 |

Gave an owner most of its ETH: `0x4fccd0eeaa2142ab1431d05e3634737b0b5887bf` to `0x155581b0e90a0570d8880e3e92203037c22d8803` (4 of its 4 runs); `0xfe2b1f7eb806c07c3bbd1c5c4f78b80d4c973c2e` to `0xbb738c26553ba6e3b388e1a25fa498540596117f` (1 of its 1 runs); `0xa159471718472bec3de677da4b7a8d7678dd71dc` to `0x4f84bdedc33abe86043fb1656b7ce2128213b5c3` (2 of its 2 runs); `0x5e8d5ffb6476ddc023b77572ec84c03fcd45ab71` to `0x3a43a5269fd3db8dbc1f92bbe07c21e8ddc383ea` (2 of its 6 runs); `0x669dcfd6c2c0b267dda08e9478e3e2c9def8b7f2` to `0xbabe38a9bed1c705bde6df600e49ce710403e856` (9 of its 36 runs); `0x4955fa037da47ecbbb3aa7e3e276ed6f6cb76603` to `0xbabe38a9bed1c705bde6df600e49ce710403e856` (13 of its 36 runs); `0x777777c88816da7d5bc4eddca9fc96e0bb1fb9e2` to `0xbabe38a9bed1c705bde6df600e49ce710403e856` (4 of its 36 runs); `0x8417857cf2a3d7879c0e36595db1f9e54565a59f` to `0xbabe38a9bed1c705bde6df600e49ce710403e856` (1 of its 36 runs); `0x000000f636bb0e6b91dd0b296f79dd2d4e5160fd` to `0x61136b6f3830a5ff3e225fd95ed2729a39e78ae1` (2 of its 43 runs); `0x3f0bc0051a30740ddad3f7694e3034a1019963bb` to `0x7240421951e70cdec81c38e5f9da853e6ef1f710` (15 of its 33 runs); `0x61136b6f3830a5ff3e225fd95ed2729a39e78ae1` to `0xfe2b1f7eb806c07c3bbd1c5c4f78b80d4c973c2e` (4 of its 4 runs).

Not the owners', by the first count: `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $2,094,967, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $292,478, `0x4105bd1e5345b3fcbef0357753cedb1f90a0152b` $224,952, `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $224,936, `0x5041ed759dd4afc3a72b8192c143f72f4724081a` $149,854, `0x53a393fbc352fad69baedefa46c4c1085bb6d707` $119,969, `0x4d1b6c2b88923182c328195598ae6a47653dcd7d` $99,974, `0x333345727be2ec482baf99a25cb1765cb7b78de6` $99,974.

## 0xe49fc32e4111578b12555b5d2855a037602ab74b

Holds $1,452,123 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xa1bc166946ca08db0b0d16bea83895a9f567ef92, 0x293cacac70921dcc93cf6986c88c702cea3e5007, 0x402b8881d13e2d650e9b6c147ae329c7f7eaff95, 0x03af12d983a87e37206c8e86afe206e9644e319b, 0x2f33f692c2e97758d1915e735fb76c70a0200711.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xea6fda3bce7000d414d76b1212fab97d9601d0b5` |  | $3,639,344 | $3,584,422 | 132 |
| `0x4a4701eed3fe18ef6f60dd4ae8f523d051211986` |  | $0 | $5,815,352 | 45 |
| `0x6c73b1ca08bbc3f44340603b1fb9e331c2abaca7` |  | $4,437,924 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,412,954 | $1,165,494 | 16165 |
| `0x860a80d33e85e97888f1f0c75c6e5bbd60b48da9` |  | $3,366,445 | $0 | 100 |
| `0xec00c25234b89a0c9b8bba81dd18636b1d5ebceb` |  | $20 | $2,941,643 | 100 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $1,617,691 | $780,299 | 3124 |
| `0x2c9f282067c5962c0a96719400b419add9e7293a` |  | $1,808,362 | $0 | 0 |
| `0x9a7a94ad1b34846b219ef75127054c0e098bba80` |  | $1,222,234 | $0 | 132 |
| `0x65bbad6545b7ac9c30fb0f07e64e25106bf05eec` |  | $0 | $1,213,083 | 4409 |
| `0x5af8f35184129879cf567355dff9f9804d6336da` |  | $0 | $935,428 | 0 |
| `0x6a000f20005980200259b80c5102003040001068` |  | $891,703 | $0 | 24562 |
| `0x90f2b28d0c3f6bdbd0353e69c7d30b67268d59b1` |  | $0 | $639,882 | 0 |
| `0x00c600b30fb0400701010f4b080409018b9006e0` |  | $0 | $383,332 | 4800 |
| `0xd90f50ae3caacbcd1eb9660a814ab184444175d4` |  | $274,925 | $0 | 0 |
| `0x94de7e2c73529ebf3206aa3459e699fbcdfcd49b` |  | $101,047 | $99,730 | 23 |
| `0x3e4e664212e519c494eac538d2fc98ff7f6ad156` |  | $0 | $170,117 | 45 |
| `0xd8d6ffe342210057bf4dcc31da28d006f253cef0` |  | $98,176 | $0 | 0 |
| `0xb6be324bb8d75a8275f0f21fef66c9b4ad2304af` |  | $91,813 | $0 | 100 |
| `0x26acdcb807aacb74afe07a58c9ae0e47e4a15e72` |  | $50,089 | $0 | 3402 |
| `0x2e06788c4df0c7b926a85917c8c1659170861240` |  | $31,629 | $0 | 0 |
| `0xb18677957ce484fd7eb8f6543f5f9a2b56a8d3f6` |  | $0 | $22,853 | 0 |
| `0xd99257c37e39bda52557087493b28bdb6dfe8cc1` |  | $0 | $20,995 | 0 |
| `0x3957938b85872c775b44868b539f0ff7d70a7411` |  | $20,511 | $0 | 100 |
| `0x7cd320fa4e4c27fab86d3da57c4112594e43181f` |  | $0 | $1,839 | 0 |

Gave an owner most of its ETH: `0xc57c900d39d141ec70af70463aa69000429564fc` to `0x4465d6a6eea67ef0ff924a4c15f9ef38b2b49a3e` (1 of its 2 runs); `0x335e19b3f5dcfa2e398ee7d5ff430a1f8ccc88b2` to `0x4465d6a6eea67ef0ff924a4c15f9ef38b2b49a3e` (1 of its 2 runs); `0x72e7bb93e73b2885a22ca29c34759361399a5c0e` to `0x402b8881d13e2d650e9b6c147ae329c7f7eaff95` (11 of its 12 runs); `0xf75a212a5d5c3e208b9694bc854dea7a942908ec` to `0x402b8881d13e2d650e9b6c147ae329c7f7eaff95` (1 of its 12 runs); `0xec00c25234b89a0c9b8bba81dd18636b1d5ebceb` to `0x2f33f692c2e97758d1915e735fb76c70a0200711` (4 of its 4 runs).

Not the owners', by the first count: `0x6c73b1ca08bbc3f44340603b1fb9e331c2abaca7` $4,437,924, `0x860a80d33e85e97888f1f0c75c6e5bbd60b48da9` $3,366,445, `0x2c9f282067c5962c0a96719400b419add9e7293a` $1,808,362, `0x9a7a94ad1b34846b219ef75127054c0e098bba80` $1,222,234, `0xd90f50ae3caacbcd1eb9660a814ab184444175d4` $274,925, `0xd8d6ffe342210057bf4dcc31da28d006f253cef0` $98,176, `0xb6be324bb8d75a8275f0f21fef66c9b4ad2304af` $91,813, `0xea6fda3bce7000d414d76b1212fab97d9601d0b5` $54,922.

## 0x93b5f68cb949ab176c153f6ecffd5808701c03d3

Holds $1,368,449 in priced tokens. Owners' share: 21.0%, 24.4%, 0.8%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,733,334 | $1,435,717 | 16165 |
| `0xaef00a84d901e3090abf3ca744153d0fedbc47df` |  | $1,561,307 | $1,941,380 | 100 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $404,675 | $399,896 | 2400 |
| minted or burned |  | $400,662 | $400,662 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $678,050 | 3124 |
| `0x943c050f810b1d87c883264e4385d971be7b4bfb` | owner | $80,520 | $387,936 | 0 |
| `0x160db2a5c6d1aefbcca1e36850bff0afbfabe221` |  | $330,126 | $13,855 | 23 |
| `0xa07808d4cd60d3ca5512474a6c9eeb8818c47d66` | owner | $189,189 | $154,539 | 0 |
| `0xfb0682d96a06bf53e0b34ec917c6e672b33eb315` |  | $228,029 | $0 | 0 |
| `0xfefbc45f6bd1b8baeb2549267f5e906f8a3b42f1` |  | $86,211 | $0 | 0 |
| `0xdf2968383a3872e5036cd73fb411d0dabb224253` | owner side | $46,292 | $16,368 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $61,577 | $0 | 0 |
| `0xb8f078dcbc0235d101d443f24806a981baf78dc9` |  | $0 | $9,237 | 0 |
| `0xe8f28cf3e0cc4879968e55856f8efc190dfc4dff` |  | $6,161 | $0 | 0 |

Gave an owner most of its ETH: `0xdf2968383a3872e5036cd73fb411d0dabb224253` to `0xa07808d4cd60d3ca5512474a6c9eeb8818c47d66` (1 of its 22 runs); `0xb60b0ada4c9ac97cffc84c46d49a0f423c7d181a` to `0x72fb85eb3b20a5b7b0c0444d3f2fcf8a9002ac5e` (4 of its 20 runs); `0xa07808d4cd60d3ca5512474a6c9eeb8818c47d66` to `0x943c050f810b1d87c883264e4385d971be7b4bfb` (4 of its 42 runs); `0xf4e4cda2c75040fbf5a6c6175e7276ee4f9df7ea` to `0x943c050f810b1d87c883264e4385d971be7b4bfb` (4 of its 42 runs).

Not the owners', by the first count: `0x160db2a5c6d1aefbcca1e36850bff0afbfabe221` $329,450, `0xfb0682d96a06bf53e0b34ec917c6e672b33eb315` $228,029, `0xfefbc45f6bd1b8baeb2549267f5e906f8a3b42f1` $86,211, `0x28c6c06298d514db089934071355e5743bf21d60` $61,577, `0xe8f28cf3e0cc4879968e55856f8efc190dfc4dff` $6,161.

## 0x42ad911c75d25e21727e45eca2a9d999d5a7f94c

Holds $1,698,168 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x8f007f1ae7035accbb4fc970e9f37b3e3dd12c66.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` |  | $4,400,107 | $1 | 100 |
| `0x210cfcf53d1f9648c1c4dcaee677f0cb06914364` |  | $4,379,156 | $0 | 100 |
| minted or burned |  | $3,367,873 | $0 | 0 |
| `0xbe8e3e3618f7474f8cb1d074a26affef007e98fb` |  | $2,695,289 | $0 | 1068 |
| `0x62dad9169cd0d553fe876b6aa6566ebb6ccdb8b2` |  | $0 | $2,100,565 | 0 |
| `0xc7b99674643d07fdb83304ad140dd559882e8c8b` |  | $0 | $1,246,246 | 0 |
| `0x8c822441fbd08f4fe36597f30f3725bffab09dab` |  | $1,244,004 | $0 | 100 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $0 | $1,057,796 | 170 |
| `0xfa22c2acfee6221829510d98d57ace29ec497009` |  | $824,841 | $0 | 100 |
| `0x0151e1d6a8d6d49b12ec46bcc94448d71015ad76` |  | $0 | $794,214 | 0 |
| `0x7428572b0febdb285adb82c2a541069fb88280f8` |  | $0 | $735,997 | 0 |
| `0x81f7f4992e11a5de8b83e486319f5ee22e0253c1` |  | $0 | $729,683 | 0 |
| `0xb6f76017b56e84e22b8c1c0147f3aaf547b13b8d` |  | $0 | $701,246 | 0 |
| `0x27f06ff86e0201eff770cebd56ec7fca37723f15` |  | $0 | $677,288 | 0 |
| `0x48b8753536fa632546f6283fee9fcac49e41b06c` |  | $28,452 | $639,501 | 0 |
| `0x2cd7a842d1e1a596edcbc90d0d74ad470f0f4214` |  | $0 | $609,898 | 0 |
| `0x6559adbd90fc947fc7de233a243b082004b77d42` |  | $37,904 | $529,159 | 0 |
| `0x135073e67d8d8ed99f280183674b8c1436257340` |  | $0 | $531,375 | 0 |
| `0x6ad977aa58ebca43ee1be688274c037be7a7a0e5` |  | $0 | $517,102 | 0 |
| `0xee5d366988a80de898b6109c99f566f3b4001466` |  | $0 | $469,986 | 0 |
| `0x8053db12a02f37ef783f90c09dd948b562463b7f` |  | $0 | $468,660 | 0 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $445,914 | 2972 |
| `0x9b7e56efb2852c2c11c63da5bb0546c3dcbfc607` |  | $0 | $430,123 | 0 |
| `0x158277daa6cb2aba7a5b694dc769d7af22dcca81` |  | $0 | $421,505 | 0 |
| `0xf27ccba719b11730fee76918fb61a4ab13acc948` |  | $0 | $397,573 | 0 |
| `0x3225737a9bbb6473cb4a45b7244aca2befdb276a` |  | $0 | $383,486 | 1428 |
| `0x0bb2a39bf84f8f857c1ed4029c0206705ddfadef` |  | $0 | $360,353 | 0 |
| `0xa1ea1ba18e88c381c724a75f23a130420c403f9a` |  | $224,603 | $0 | 2386 |
| `0x3f7b99b90eb4559f5302afb528f6b0f373487f53` |  | $0 | $220,723 | 0 |
| `0x05adbafe18fcbf8c6671e094aadd9bcba4dd91e8` |  | $0 | $196,679 | 0 |

Gave an owner most of its ETH: `0xa648640060d5d00914c05c10bde3e0cba5c88cd2` to `0xc4129173cc4b2116d206d7748524c90b4b77f4d9` (31 of its 31 runs); `0xc4129173cc4b2116d206d7748524c90b4b77f4d9` to `0xe2dac6420a94210f1f2a0fe612c1cb6268c9a5ca` (24 of its 33 runs).

Not the owners', by the first count: `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` $4,400,106, `0x210cfcf53d1f9648c1c4dcaee677f0cb06914364` $4,379,156, `0xfa22c2acfee6221829510d98d57ace29ec497009` $824,841, `0x8c822441fbd08f4fe36597f30f3725bffab09dab` $226,926.

## 0x1b4c87add7a98d28910a0e1ab616d71aa4b4ce8b

Holds $1,379,901 in priced tokens. Owners' share: 29.2%, 49.4%, 11.1%. Former owners: 0x0cfd8d55edd81e8ecf9344ec40327f8faf50f4c7, 0x8f22402bf0084184f9268e84aef16fa43fe16311, 0x0e65e100551e9aed7317f542e0e04e3c10533e36, 0x7793ca9b3c0b376ce9ddf755d1bf5b417195ba3d, 0x5e26c93001e21506bc15fa6139a22c9dec5b79ac, 0x2cc01c8a3da6e230ea4d4168622b3f0074b6f8f4.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x27158157136384c713bc09a0a7ae81c8391d7f11` |  | $73,547,131 | $0 | 0 |
| `0x17e4a93940ab441e20c6bdb7624b2fc1979afe04` |  | $0 | $21,366,184 | 0 |
| `0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157` |  | $1,778,897 | $18,782,803 | 100 |
| `0xa9e5c25af507aaa3ee7c4c625f9ed17423b42f4c` | owner side | $11,085,838 | $0 | 0 |
| `0xbea6c5de53aca1a3dffcfdd817821ba42a33cfa6` |  | $11,007,753 | $0 | 100 |
| `0xc3f988844bbace6eed31541df89faa93e4ab2c40` | owner side | $2,430,920 | $7,275,279 | 0 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $9,422,107 | $0 | 0 |
| `0x4176586afbe44c6eddfc9f7d3028797e977dea87` |  | $5,560,623 | $2,541,691 | 100 |
| `0x2532dc2dff57707d531e8dac6ddbb53304c685f0` |  | $6,130,033 | $0 | 100 |
| `0xa7efae728d2936e78bda97dc267687568dd593f3` |  | $5,603,727 | $0 | 0 |
| `0xd8aa8f3be2fb0c790d3579dcf68a04701c1e33db` |  | $20,315 | $4,464,509 | 0 |
| `0x7eb6c83ab7d8d9b8618c0ed973cbef71d1921ef2` |  | $4,185,811 | $0 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $3,719,190 | $0 | 0 |
| `0xce9b9ecb3e702abb38dc42341331132c9d85e10a` | owner side | $2,442,216 | $1,265,780 | 0 |
| `0x2463c0303e2869e7295443932efeeacd6ce3bd65` |  | $3,646,912 | $0 | 0 |
| `0xc5a8859c44ac8aa2169afacf45b87c08593bec10` |  | $3,333,508 | $0 | 0 |
| `0x14431613a6383f2b69f6ef1e12756c5ff65d6117` |  | $3,059,731 | $0 | 100 |
| `0xbb0ed9d5d8a34a319e9fe9995e87e6ccca68a288` |  | $579,850 | $2,418,252 | 100 |
| `0xb7b271238831a3acc2c450d2ac96e424d7cdada7` |  | $63,783 | $2,569,736 | 100 |
| `0xe25a329d385f77df5d4ed56265babe2b99a5436e` |  | $2,463,176 | $0 | 2585 |
| `0xb65d26da8335fcf198b309aa017d228240fb3627` | owner side | $1,315,352 | $990,963 | 0 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $2,240,569 | $0 | 0 |
| `0xdb91f52eefe537e5256b8043e5f7c7f44d81f5aa` |  | $1,999,482 | $0 | 0 |
| `0x6781a24ccc819941b7a4c9cc7b0dc32666e587e4` |  | $751,894 | $1,231,630 | 100 |
| `0xd05132902c84eaefb862d3ebd36294936282ce86` |  | $1,945,933 | $0 | 100 |
| `0x18597c06e70f345cf92410382ac7ced75327c788` | owner side | $615,794 | $1,215,321 | 0 |
| `0xce48b10782b36306dfabb795b81c6a1aaa23dab4` |  | $0 | $1,778,897 | 0 |
| `0x40c315476523f60463449e9305a47d28909f6681` |  | $0 | $1,450,058 | 100 |
| `0xbc3a41450c273c9e4e416f79640080001c31d8f3` |  | $1,362,325 | $0 | 100 |
| `0xa9b195eab94c3877b67fba9b6cdc68558d1fc83b` | owner side | $257,008 | $1,061,590 | 0 |

Gave an owner most of its ETH: `0xbd9e6ab2d9046d2ec8d609c974a8cde841b354ec` to `0x44188677d0de796c5996a73f6353bb32d3f9d7ed` (1 of its 1 runs); `0xa9b195eab94c3877b67fba9b6cdc68558d1fc83b` to `0xbd9e6ab2d9046d2ec8d609c974a8cde841b354ec` (9 of its 73 runs); `0xce9b9ecb3e702abb38dc42341331132c9d85e10a` to `0xbd9e6ab2d9046d2ec8d609c974a8cde841b354ec` (16 of its 73 runs); `0x723b030ea11dc3bf01f4cc3ee10a8a1c54d35776` to `0xf1b72c5b67ad4f92e441e3b73b1bf10fa820327b` (23 of its 250 runs); `0xc3f988844bbace6eed31541df89faa93e4ab2c40` to `0x4ae960e66d07fee9e6b48450d211e3a7c3edacd3` (216 of its 322 runs); `0xff51d2f36743e59a9016a2ffbfcf66ec61fdeca2` to `0x4ae960e66d07fee9e6b48450d211e3a7c3edacd3` (11 of its 322 runs); `0xa9e5c25af507aaa3ee7c4c625f9ed17423b42f4c` to `0x63d1685a3bd7557ef4c134d7a38050c83f53db61` (70 of its 474 runs); `0xb65d26da8335fcf198b309aa017d228240fb3627` to `0x63d1685a3bd7557ef4c134d7a38050c83f53db61` (96 of its 474 runs); `0x18597c06e70f345cf92410382ac7ced75327c788` to `0x63d1685a3bd7557ef4c134d7a38050c83f53db61` (233 of its 474 runs); `0x161cdd891e04a77e0458a3ef65c563c4d2064cd6` to `0x0cfd8d55edd81e8ecf9344ec40327f8faf50f4c7` (227 of its 1205 runs); `0xc8c30fa803833dd1fd6dbcdd91ed0b301eff87cf` to `0x0cfd8d55edd81e8ecf9344ec40327f8faf50f4c7` (106 of its 1205 runs); `0xc51d3470693bc049809a1c515606124c7c75908d` to `0x0cfd8d55edd81e8ecf9344ec40327f8faf50f4c7` (49 of its 1205 runs); `0x4ae960e66d07fee9e6b48450d211e3a7c3edacd3` to `0x8f22402bf0084184f9268e84aef16fa43fe16311` (17 of its 17 runs); `0x63d1685a3bd7557ef4c134d7a38050c83f53db61` to `0x5e26c93001e21506bc15fa6139a22c9dec5b79ac` (1 of its 38 runs); `0x708fb8e21474672ed867489a769b35132212116a` to `0x5e26c93001e21506bc15fa6139a22c9dec5b79ac` (5 of its 38 runs).

Not the owners', by the first count: `0x27158157136384c713bc09a0a7ae81c8391d7f11` $73,547,131, `0xbea6c5de53aca1a3dffcfdd817821ba42a33cfa6` $11,007,753, `0x5041ed759dd4afc3a72b8192c143f72f4724081a` $9,422,107, `0x2532dc2dff57707d531e8dac6ddbb53304c685f0` $6,130,033, `0xa7efae728d2936e78bda97dc267687568dd593f3` $5,603,727, `0x7eb6c83ab7d8d9b8618c0ed973cbef71d1921ef2` $4,185,811, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $3,719,190, `0x2463c0303e2869e7295443932efeeacd6ce3bd65` $3,646,912.

## 0xc950a444e781ca02edf3c3ab9cdc2c689efbfbbc

Holds $2,014,199 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xadd02433b647d25a1e8a068aa9d4658f28ab1610` |  | $2,378,323 | $0 | 100 |
| `0xf10c250d8d670c297b2d84b04b6edf7b86a8917d` |  | $0 | $580,633 | 242 |
| minted or burned |  | $149,961 | $0 | 0 |
| `0xc026395860db2d07ee33e05fe50ed7bd583189c7` |  | $66,548 | $0 | 23555 |

Gave an owner most of its ETH: `0xc93bea5d7354cd4fbe84475f78ca49392aed8b3b` to `0x89ee4a6774f4204e0d54a07c58b3abc96199fb4f` (8 of its 8 runs).

Not the owners', by the first count: `0xadd02433b647d25a1e8a068aa9d4658f28ab1610` $2,378,323, `0xfef147ce61614aa787b6e68c24ff096d13593a9d` $149,961, `0xc026395860db2d07ee33e05fe50ed7bd583189c7` $66,548.

## 0xae5fb390e5c4fa1962e39e98dbfb0ed8055ed7a9

Holds $3,618,132 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x422ac00d5e282ee557d58d07f17d6e3389dd35e4, 0x9e549ba82c19533166bf28f897fa79bb690fcfd6, 0x18ae52fadfccb27124bfa2b3d638a8c5425cc865, 0x61877a833d2e75d0049ed08b230ea9f61f7712b3, 0x1e3b9f814e3d259fa49b00fae9234f4fe4d41a4f, 0x67e97b1de09b185390ade2c6504602cd905ac77a.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x4f8ad938eba0cd19155a835f617317a6e788c868` |  | $2,240,300 | $2,240,300 | 2141 |
| `0xbf74c12d6e6a8c2bd7f36a917250e2bf8bffefc1` |  | $2,064,517 | $2,064,517 | 1456 |
| `0xde4a25a0b9589689945d842c5ba0cf4f0d4eb3ac` |  | $13,463 | $3,411,308 | 10665 |
| `0xe42237f32708bd5c04d69cc77e1e36c8f911a016` |  | $3,194,711 | $0 | 22537 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,204,474 | $1,143,464 | 16165 |
| `0xfc36387afdba73d4532af724ee04d94992e8a2e8` |  | $2,064,460 | $0 | 2669 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $1,903,618 | 3124 |
| minted or burned |  | $1,235,018 | $78,891 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $1,308,555 | $0 | 0 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $1,204,551 | 6492 |
| `0xf5dce57282a584d2746faf1593d3121fcac444dc` |  | $572,855 | $572,855 | 18970 |
| `0x32be343b94f860124dc4fee278fdcbd38c102d88` |  | $492,589 | $0 | 0 |
| `0xb9812e2fa995ec53b5b6df34d21f9304762c5497` |  | $19 | $265,253 | 100 |
| `0x1fd169a4f5c59acf79d0fd5d91d1201ef1bce9f1` |  | $0 | $153,949 | 17315 |
| `0x4f13513dbf26c2e8235bd6f47e718f53d7abd81c` |  | $109,166 | $0 | 100 |
| `0x84db6ee82b7cf3b47e8f19270abde5718b936670` |  | $77,340 | $0 | 2261 |
| `0x519f9662798c2e07fbd5b30c1445602320c5cf5b` |  | $61,099 | $0 | 45 |
| `0x7a250d5630b4cf539739df2c5dacb4c659f2488d` |  | $49,560 | $0 | 21943 |
| `0xca771eda0c70aa7d053ab1b25004559b918fe662` |  | $0 | $42,237 | 100 |
| `0x2e160bca6767ca5b39a9e95510df8fe5211362e6` |  | $39,451 | $0 | 100 |
| `0x6f400810b62df8e13fded51be75ff5393eaa841f` |  | $26,131 | $8,998 | 23307 |
| `0xba6329eae69707d6a0f273bd082f4a0807a6b011` |  | $0 | $22,857 | 11293 |
| `0x090d4613473dee047c3f2706764f49e0821d256e` |  | $17,835 | $0 | 1425 |
| `0xd3d2e2692501a5c9ca623199d38826e513033a17` |  | $0 | $17,835 | 11293 |
| `0xb738aba70ec5da05b9d9bd9c78b2d758c8d2a513` |  | $0 | $15,502 | 0 |
| `0x09cabec1ead1c0ba254b09efb3ee13841712be14` |  | $0 | $15,395 | 46 |
| `0x26cc0eab6cb650b0db4d0d0da8cb5bf69f4ad692` |  | $0 | $8,454 | 46 |
| `0x7f0f0d5e756f25418f3d1a2a89b1bdd23cc453f8` |  | $7,699 | $0 | 6027 |
| `0x11179c3cb11cd08ca22afb91e515257d5e7bf03c` |  | $0 | $7,697 | 46 |
| `0x257b92a1b3fd7560bf3fe67dc6078b5eb99bfb02` |  | $0 | $7,697 | 4295 |

Gave an owner most of its ETH: `0x67e97b1de09b185390ade2c6504602cd905ac77a` to `0x7d235f579b3aa391f5880cc05639c5bec5fd7f81` (30 of its 30 runs).

Not the owners', by the first count: `0xfc36387afdba73d4532af724ee04d94992e8a2e8` $2,064,460, `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $1,308,555, `0x32be343b94f860124dc4fee278fdcbd38c102d88` $492,589, `0x4f13513dbf26c2e8235bd6f47e718f53d7abd81c` $109,166, `0x519f9662798c2e07fbd5b30c1445602320c5cf5b` $61,099, `0x2e160bca6767ca5b39a9e95510df8fe5211362e6` $39,451, `0x7f0f0d5e756f25418f3d1a2a89b1bdd23cc453f8` $7,699, `0x7b2e78d4dfaaba045a167a70da285e30e8fca196` $2,017.

## 0x30bcdc42bb43776c4bcb6d86dbc727890c96306f

Holds $1,361,995 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9ec6cac9091ee3d01837622bf89486d3ae0f040c` |  | $616,144 | $0 | 0 |
| `0x439b5e3b9af606327558add370197d3a7c492d7b` |  | $495,917 | $0 | 0 |
| `0x7c0dffaeca412e5951084fd0f7e3ea7ac2965699` |  | $249,935 | $0 | 0 |

Not the owners', by the first count: `0x9ec6cac9091ee3d01837622bf89486d3ae0f040c` $616,144, `0x439b5e3b9af606327558add370197d3a7c492d7b` $495,917, `0x7c0dffaeca412e5951084fd0f7e3ea7ac2965699` $249,935.

## 0x9fdf229a8138a3eb5af10336a4d207f6a47aac9f

Holds $1,351,929 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x2b4aa9688c525ee8548523369a80200512dc8411, 0x8ec36508cb8463ee6b4bf965c3dbf240292c2834, 0x4a94e642cc62415f1ee328c30a4ba852630dd7a4, 0x59ac1a6755bf33adb49898cd88c37519ccc4fe99, 0x161b46bc8b9e43e70f726cb574fcbb1181ccd407, 0xe4a3a42142563adc08ccfe3baf82dc207141732c, 0x3967b58be333a84287d156fac88081a79fb7295b, 0x0d9aeda2bc2b0bc95d7f6c589719f3d7745007d0.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x85b3cafcb16fe1de26bcb077d21430c9dfe95621` |  | $997,626 | $20,069,066 | 0 |
| `0x03272af624c8afe2379d34dc964eebd9992a2c2e` |  | $0 | $20,223,125 | 0 |
| `0xa0e6ebf75ceafc65aa72f54e999cf0e9a42e797b` |  | $5,759,511 | $0 | 100 |
| `0x1cc9b9b7108f6f1b61ca6cb932172a6574ca8e2e` |  | $4,288,148 | $0 | 100 |
| `0x601df4f5d71be633e5062d8e6cdba6aab5ef03c4` |  | $4,226,300 | $0 | 100 |
| `0xe6e32e1038fdca03e50f68136aeadefa0fd81e08` |  | $3,883,028 | $0 | 100 |
| `0xf75906efd6dccec0442fd8328eb206acfc9ba7d2` |  | $3,490,727 | $0 | 100 |
| `0x1348e1fab736e84c1cc64e153e3adfa4b28ab95f` |  | $3,196,661 | $0 | 23 |
| `0x80e4b705269e4b4fb6dc0d3b66a8c8ba5222e38d` |  | $2,997,030 | $0 | 100 |
| `0x71f4c2ea27e7c0c6d63a715d2e0a5b6fa55e3a1e` |  | $2,495,787 | $350,663 | 100 |
| `0x534f0956e5795e2898c62ee87d27df6afba73723` |  | $0 | $2,519,893 | 0 |
| `0xb73f77674613ba9e26607bd33f7cf0f0f049c0d6` |  | $1,886,129 | $0 | 100 |
| `0xf15fbc61b1cc22353feb7dd9cbff3d79aecc4d92` |  | $1,024,485 | $0 | 0 |
| `0x9a0cb0e6007acbbe924c6e7511b0ca66083f0bec` |  | $1,018,990 | $0 | 0 |
| `0xef85e46a078278d97efbb519347e1b7c75432b4f` |  | $989,120 | $0 | 0 |
| `0x791e1e82fce51bd7c50877b41f51992fd4fc3042` |  | $941,114 | $31 | 100 |
| `0x3c02290922a3618a4646e3bbca65853ea45fe7c6` |  | $791,976 | $0 | 0 |
| `0x2cb3ef6eb545b3948d519c04aba25d2ae717b795` |  | $706,477 | $0 | 0 |
| `0xcc0061c5025e1173c6ab08d56af429e3ba3037fd` |  | $637,371 | $0 | 0 |
| `0x0fcb22edbbc1236e0c89203a3d973ee832473366` |  | $605,902 | $0 | 100 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $539,850 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $518,407 | $0 | 0 |
| `0x2569ab6a339b375cb4599d32051bbc0ff137878a` |  | $514,500 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $480,783 | $0 | 0 |
| `0x4ba767dbc6b9fbbc02f37aa8fcab194baf5b4334` |  | $0 | $474,877 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $442,395 | $0 | 0 |
| `0x19e38067cfabac589d2852d07d41bf9ee05ac688` |  | $430,591 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $408,643 | $0 | 0 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $308,889 | $0 | 0 |
| `0xd1403c12ab214bd999130156bbe0b71140a79243` |  | $249,762 | $0 | 0 |

Gave an owner most of its ETH: `0xd16f9ccc71dcfc18fcc398fc688525dc9165543b` to `0x618b19acd5423599143957316a4d8ac3f460202e` (47 of its 47 runs); `0x6d65a688e9a326a631be0b8e7290f0918c729687` to `0x1dff3991baf6470ee8ee423d62a8f5a5a25de150` (1 of its 62 runs); `0x161b46bc8b9e43e70f726cb574fcbb1181ccd407` to `0x1dff3991baf6470ee8ee423d62a8f5a5a25de150` (61 of its 62 runs); `0xd4c415a153a9c0a04bc6d73d6727e673d2f8a032` to `0xe4a3a42142563adc08ccfe3baf82dc207141732c` (7 of its 7 runs).

Not the owners', by the first count: `0xa0e6ebf75ceafc65aa72f54e999cf0e9a42e797b` $5,759,511, `0x1cc9b9b7108f6f1b61ca6cb932172a6574ca8e2e` $4,288,148, `0x601df4f5d71be633e5062d8e6cdba6aab5ef03c4` $4,226,300, `0xe6e32e1038fdca03e50f68136aeadefa0fd81e08` $3,883,028, `0xf75906efd6dccec0442fd8328eb206acfc9ba7d2` $3,490,727, `0x1348e1fab736e84c1cc64e153e3adfa4b28ab95f` $3,196,661, `0x80e4b705269e4b4fb6dc0d3b66a8c8ba5222e38d` $2,997,030, `0x71f4c2ea27e7c0c6d63a715d2e0a5b6fa55e3a1e` $2,394,887.

## 0x6e7c1e40420de8d2d03b643c42419e7568895cbc

Holds $1,341,955 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x322d58b9e75a6918f7e7849aee0ff09369977e08.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,533,855 | $2,050,216 | 16165 |
| `0x6467e807db1e71b9ef04e0e3afb962e4b0900b2b` |  | $3,320,600 | $153,949 | 2138 |
| `0x76720ac2574631530ec8163e4085d6f98513fb27` |  | $1,922,863 | $0 | 0 |
| `0xeee1b2f5edd66547f6589f7e6ae6e489b27547ac` |  | $183,295 | $915,675 | 0 |
| `0xb524f3c6aaddbceefa164b5c756ff9c020507ada` |  | $0 | $1,042,929 | 0 |
| `0x1e1a7078ffe829eb4bbf5f98e8e408b2a03dbb6f` |  | $0 | $528,180 | 0 |
| `0x5762face92f9fc11c2190ec06a2e31038b21092d` |  | $414,698 | $0 | 100 |
| `0xb5eb27e0cc051d325c51927da2daa9dd27b45fd1` |  | $0 | $399,896 | 0 |
| `0x056bf1c84348c0f46410c7f2ce5080ced0899b0e` |  | $0 | $399,806 | 0 |
| `0xddd63ae0d2473dfa0ae77e6093f400b462cd81e6` |  | $0 | $359,501 | 0 |
| `0x85ed18802caa7a5cdd4aa968932e63b24d6a3650` |  | $0 | $349,909 | 0 |
| `0x9643dfe4daa8128e8dd899cbeebab2cd3eebd6b8` |  | $0 | $329,915 | 0 |
| `0xbd23a5cbc01fbead926ba66075c303bffca0ad83` |  | $0 | $299,922 | 0 |
| `0x3e9598a5f8faa9e360befd18f397f29e254dcea0` |  | $0 | $168,468 | 100 |
| `0x8a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8` | owner | $0 | $29,992 | 0 |
| `0x7c9233defb62ca6058adfe9b224a30723e32ac57` |  | $0 | $4,999 | 0 |

Gave an owner most of its ETH: `0x5762face92f9fc11c2190ec06a2e31038b21092d` to `0x8a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8` (13 of its 13 runs); `0x8ece7b96fca8859a4114cd5996ce2f737551c0e5` to `0x9fb32a80045d58d6bbe66c03c79650c21b72af48` (34 of its 34 runs).

Not the owners', by the first count: `0x6467e807db1e71b9ef04e0e3afb962e4b0900b2b` $2,966,120, `0x76720ac2574631530ec8163e4085d6f98513fb27` $1,922,863, `0x5762face92f9fc11c2190ec06a2e31038b21092d` $414,698.

## 0xf0da80110e1d6e935810c7917ecb25d1652dc5d7

Holds $1,347,050 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000ba9ff5c97f33bd62c216a56b3d02ae6ac4bb` | owner | $1,924,404 | $577,354 | 0 |

Gave an owner most of its ETH: `0x0000ba9ff5c97f33bd62c216a56b3d02ae6ac4bb` to `0xc9bee94c76214ce78152a650f5f34984ba1c874c` (9 of its 9 runs).

Not the owners', by the first count: none.

## 0xab05c0db9d26e96a9dcedcafca23341316f6fe6f

Holds $3,879,171 in priced tokens. Owners' share: 8.1%, 8.1%, 8.1%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x4ed90999f558fdc28606b7f7f9afc7044befb803` |  | $9,717,448 | $2,597 | 708 |
| minted or burned |  | $4,154,224 | $126,632 | 0 |
| `0xb0971be3b29759b1038bcdd5dc466094365267ef` |  | $0 | $2,693,170 | 0 |
| `0x1e0fd66753198c7b8ba64edee8d41d8628bf20d7` |  | $0 | $2,529,489 | 2227 |
| `0x70b5698a75e11eba12d89b228104305c84618998` |  | $2,507,239 | $0 | 0 |
| `0x863edf4d050a300650a18bf20703fe8b8e4bc101` |  | $0 | $2,497,565 | 0 |
| `0xb38c71199d7b480a8febadeeff59e5516338bcf6` |  | $0 | $2,449,365 | 0 |
| `0x15e2579b1f0cbe973889a76826d3a2313b6509c6` |  | $513 | $1,906,480 | 7465 |
| `0x5014247a90258345d5bf5a324736504a2af5f60f` |  | $0 | $1,345,316 | 0 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $1,194,204 | $0 | 209 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $123,288 | $121,830 | 170 |
| `0x2c4c371eefe03c63aae0f12289254dd9f224f9da` |  | $0 | $231,047 | 708 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $195,352 | 2972 |
| `0xd15fe25ed0dba12fe05e7029c88b10c25e8880e3` |  | $176,610 | $0 | 1780 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $123,280 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $52,591 | $52,579 | 16165 |
| `0x0c56a5471b7a0505f38c0308d932cb18a1d04163` |  | $0 | $21,160 | 100 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $2,828 | $0 | 0 |
| `0xc7b13103534d37fd0a7e87e428bc0c2425c75238` |  | $513 | $513 | 3913 |

Gave an owner most of its ETH: `0xcc4d08068f5f93f0a48942f72b841c43daea3766` to `0x087e45aac127d340941dc63d6df51e80d4f382fd` (147 of its 174 runs).

Not the owners', by the first count: `0x70b5698a75e11eba12d89b228104305c84618998` $2,507,239, `0xce43851485f437005ef3c1821e250c4d3c53b946` $1,194,204, `0x55fe002aeff02f77364de339a1292923a15844b8` $2,828.

## 0x0820ae9d895078ac2255d61328cbd21856ff677d

Holds $1,369,309 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x25b30ac5a1ada61c7282aa72fe210c7360f78b76.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $1,823,834 | $1,823,834 | 0 |
| `0xe466d6cf6e2c3f3f8345d39633d4a968ec879bd5` |  | $3,196,694 | $0 | 100 |
| `0xa700b4eb416be35b2911fd5dee80678ff64ff6c9` |  | $0 | $1,827,385 | 2400 |

Not the owners', by the first count: `0xe466d6cf6e2c3f3f8345d39633d4a968ec879bd5` $3,196,694.

## 0xa43dd7715c4c318da6fa76847a4d9b5518fa3d4d

Holds $1,330,048 in priced tokens. Owners' share: 98.9%, 98.9%, 98.9%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf50ec5668242c332be99a495d0d0c2bfb3dc21ea` | owner | $1,315,405 | $0 | 23 |
| `0x316e96d660afe229e342e1d14dfaf21c557baf30` |  | $16,260 | $0 | 0 |
| `0x4ec9904c6d4ebcf205271e74d80f5b462231aab2` | owner | $0 | $1,616 | 23 |

Not the owners', by the first count: `0x316e96d660afe229e342e1d14dfaf21c557baf30` $16,260.

## 0x6d2da768cf1ff2d79fcebf878086911b05d5f359

Holds $1,314,193 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $1,034,199 | $66,889 | 0 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $0 | $981,082 | 5428 |
| `0x36dda3a4b8e25a7522a15a669d6873fc68ae35c2` | owner | $154 | $770,052 | 0 |
| `0x9b0c89b9e698aa887ee51af06ef63dbfbde2badc` |  | $0 | $261,751 | 23 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $229,673 | $0 | 2400 |
| `0xe031d8ec7087e411d6d7964b42aaff7b4b754a4f` |  | $126,962 | $70,510 | 0 |
| `0xd4a28cfce1ec55e598eda4b8fd81a432286108e4` |  | $95,448 | $95,448 | 100 |
| `0xc4b37f810cea49f5eed43d52cef4097632844da6` |  | $0 | $70,510 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $14,544 | $0 | 6889 |
| `0xfc9b5ad2f9bf6c2059632f6462ee658d52bd7f7a` |  | $0 | $14,381 | 100 |
| `0xa8796808b5e9dc89602e7c6b06a9e1e943eb920a` |  | $10,776 | $0 | 0 |
| `0xa7b495817e5f71226ef64d84dfe3a018743107e0` |  | $0 | $9,997 | 0 |
| `0x19b84fbd669deae250e5014c14d8f626384d07b7` |  | $0 | $9,997 | 45 |
| `0xfe4d2cafaacb2ebdb00ae900d6a10a5fe0e91a7f` |  | $4,503 | $0 | 0 |
| `0x03f1bc5aa8cad5da50549a021391b2ee87008026` |  | $0 | $3,849 | 0 |
| `0xab8bccfc901525c99588f9f2e31628489c9505fc` | owner | $0 | $3,541 | 0 |
| `0xe30ff34ba604adc059a74feb5ce653f4d3d0132f` |  | $0 | $3,387 | 0 |
| `0x08e0bd75c9e27d2674980fc2e0f78b34d4aa0309` |  | $3,387 | $0 | 100 |
| `0x26016fa829f6756283d1c1935d70265ddb219d3e` |  | $0 | $3,094 | 0 |
| `0x04ddb766585896d49f1aefa7a9ce1642b2dadbc8` |  | $0 | $2,499 | 0 |
| `0x1f9090aae28b8a3dceadf281b0f12828e676c326` |  | $2,118 | $0 | 0 |
| `0x95222290dd7278aa3ddd389cc1e1d165cc4bafe5` |  | $1,519 | $0 | 0 |
| `0x4838b106fce9647bdf1e7877bf73ce8b0bad5f97` |  | $1,186 | $0 | 0 |
| `0x12e48b2b158717cc9ad3aebeca44ddc3b39731e0` |  | $0 | $1,155 | 0 |
| `0xdadb0d80178819f2319190d340ce9a924f783711` |  | $1,102 | $0 | 0 |

Gave an owner most of its ETH: `0xab8bccfc901525c99588f9f2e31628489c9505fc` to `0x4ecfe7e22c75cd6be9a3395a618a732e9d9dc67d` (97 of its 97 runs); `0x71d9933fb37bf4de2a5e92e57dfb9bd84fe6b068` to `0x36dda3a4b8e25a7522a15a669d6873fc68ae35c2` (1 of its 10 runs); `0xfc9b5ad2f9bf6c2059632f6462ee658d52bd7f7a` to `0x36dda3a4b8e25a7522a15a669d6873fc68ae35c2` (1 of its 10 runs); `0x36dda3a4b8e25a7522a15a669d6873fc68ae35c2` to `0xab8bccfc901525c99588f9f2e31628489c9505fc` (6 of its 6 runs).

Not the owners', by the first count: `0xe031d8ec7087e411d6d7964b42aaff7b4b754a4f` $126,822, `0xd4a28cfce1ec55e598eda4b8fd81a432286108e4` $95,448, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $14,544, `0xa8796808b5e9dc89602e7c6b06a9e1e943eb920a` $10,776, `0xfe4d2cafaacb2ebdb00ae900d6a10a5fe0e91a7f` $4,503, `0x08e0bd75c9e27d2674980fc2e0f78b34d4aa0309` $3,387, `0x1f9090aae28b8a3dceadf281b0f12828e676c326` $2,118, `0x95222290dd7278aa3ddd389cc1e1d165cc4bafe5` $1,519.

