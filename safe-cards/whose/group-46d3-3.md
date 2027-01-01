# Who paid into these Safes, and the owners' share of what they hold today

Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `../beea/who.py` and `../46d3/strict.py`, drivers for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and a plain account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an owner took out and paid in again keeps its outsiders' part. A Safe under the same owners that paid in doesn't count as theirs, because where its money came from isn't read. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x3a69bd4eac64bb721ad0fb537c186c2a64a4b94d

Holds $4,998,704 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x25cd586f48e4f7720ee91cb43c1fa01274bbe5d7` |  | $4,998,704 | $0 | 23 |
| `0x6232d7958298744868cf7f437b6632bc29632a70` |  | $499,503 | $0 | 23 |
| `0x06d395a7aed534ad9f75c266ba0dabf1fc884343` |  | $0 | $199,802 | 0 |
| `0x2ef9052ec180a46227bc5f0c34eeec91f9d416bc` |  | $0 | $149,852 | 0 |
| `0x82e05852b0f9efc5364ecc8150a0e4d1aa3d7ade` |  | $0 | $149,850 | 0 |

Not the owners', by the first count: `0x25cd586f48e4f7720ee91cb43c1fa01274bbe5d7` $4,998,704, `0x6232d7958298744868cf7f437b6632bc29632a70` $499,503.

## 0xd89fa02063b46be1331f18eee3d1811b80edd216

Holds $4,998,685 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x84fbee7678739e6e84be28c6e561bf8e353e50d2` |  | $4,998,705 | $0 | 0 |

Not the owners', by the first count: `0x84fbee7678739e6e84be28c6e561bf8e353e50d2` $4,998,705.

## 0xdd6df558de79e4c879415ee977b8c6e47ffa80ec

Holds $4,995,050 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x525fef38b8eeefe7ace92332d6d286c5c81bf3af` | owner | $4,995,250 | $200 | 0 |

Gave an owner most of its ETH: `0x821fedc625a48460a75ea334dabe55c930b5d2d8` to `0xb1be9d90872106b9525f156c4339e7fc83d016a0` (2 of its 2 runs).

Not the owners', by the first count: none.

## 0x1e6e43a444d9ac52af6f7fd938fd88ad3ac27dbc

Holds $4,981,755 in priced tokens. Owners' share: 19.2%, 52.4%, 19.2%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x555ce236c0220695b68341bc48c68d52210cc35b` |  | $8,836,105 | $0 | 23 |
| `0x295c8dc20683e7c4c4a7750ca70148cde23a92c3` |  | $0 | $7,997,928 | 0 |
| `0xc07be71026f154a1964017c8a632a317e4f8c8ec` | owner | $5,637,019 | $2,213,133 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,154,722 | $712,782 | 16165 |
| `0xfb0682d96a06bf53e0b34ec917c6e672b33eb315` |  | $0 | $2,475,359 | 0 |
| `0x38301b8ddc542dd5e383a5ca172741e599d46ac9` |  | $0 | $1,354,649 | 23 |
| `0x85f643c7a16b15e6249c56644c14bb43317aa81a` |  | $915,993 | $0 | 0 |
| `0x618b5491461bcf0e0e0164c6c95474bfc98d7c25` |  | $808,230 | $0 | 100 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $712,782 | 3124 |
| `0x073566f56d67ed7061539191de8f0b0087055360` | owner | $489,349 | $0 | 0 |
| `0xc049a85025646dc8a4231e7d9b488aef32718c26` |  | $487,587 | $0 | 0 |
| `0x49951f953f7aa6017848f58cf879af6d3fa5a270` |  | $360,615 | $0 | 0 |
| `0xd0efb9b6b9dad6265e249b2f29188154a4a76bfc` | owner | $130,677 | $0 | 0 |
| `0x72017f5ab5c708f4b2c57a50374efad37e8c7994` |  | $0 | $59,984 | 0 |
| `0xaf2e840c3e802dccd19eff1e181b02aec241c10b` |  | $0 | $9,997 | 45 |
| `0x87dcf58d6690e895f663f1027e71aa55bdbbd441` |  | $0 | $9,802 | 45 |
| `0x9a6ee9e58c537a9da5d800afc05a512a0c3d464c` |  | $0 | $5,671 | 0 |

Not the owners', by the first count: `0x555ce236c0220695b68341bc48c68d52210cc35b` $8,836,105, `0x85f643c7a16b15e6249c56644c14bb43317aa81a` $915,993, `0x618b5491461bcf0e0e0164c6c95474bfc98d7c25` $808,230, `0xc049a85025646dc8a4231e7d9b488aef32718c26` $487,587, `0x49951f953f7aa6017848f58cf879af6d3fa5a270` $360,615.

## 0x6a3eab9ee70c82a2b13708041f2c5892bea6857b

Holds $5,086,045 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x8eddd896c22202ff06f26da30883bae9eed813cd, 0x4380acb30d72aaa1eb1076969a1e5da06d9f2314, 0xa8689ac594f27a97018e1399c9d3ba315b23a9f3, 0xd3a70109f8d3fcffbeddcdd5ff0ca0f48ca9390b.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2228e5704b637131a3798a186caf18366c146f74` | owner side | $75,841,565 | $50,999,580 | 23 |
| `0xce84449a8ebec019ac110a4b6662e55d0fd9f228` |  | $0 | $15,015,117 | 0 |
| `0x73ac628b14fb35d70266e96a886b8c5fe7ce22cf` |  | $8,255,518 | $0 | 0 |
| `0x75c2c17803df75350bd69ddf47496310f2aea289` |  | $0 | $7,499,057 | 0 |
| `0xdbefb887662ca19cd485381f3386fe5f8537b910` |  | $0 | $4,995,050 | 0 |
| `0xec8f9ef3031b0cdf05e42e0ece8d6397f92595e8` |  | $563,794 | $85,675 | 100 |
| `0x6849396af928994f29b95d176cf2ac883e8f3be8` |  | $0 | $499,605 | 0 |
| `0x066dafbdb76b0be36bc09f90f2f00bd568ab34e4` |  | $0 | $384,514 | 0 |
| `0xa722f4c234a7d4110b8076471aa959f44e88b008` |  | $0 | $77,359 | 23 |
| `0xc50ea116d37e341af3d3dd8847186e5a24c2e6cc` |  | $0 | $13,359 | 23 |
| `0x34d840ebc5a113f434baab7f0ecb53dde726b625` |  | $0 | $5,388 | 0 |

Gave an owner most of its ETH: `0x2228e5704b637131a3798a186caf18366c146f74` to `0xf29bb6a3c1f08d98593bfbd1314263205e75ae6b` (1 of its 1 runs); `0xa8689ac594f27a97018e1399c9d3ba315b23a9f3` to `0x27929a64e21f815643eee9de223ba3127b5c7811` (8 of its 8 runs); `0x15cfbb5e960d2179e98288334b3de2ac373fc150` to `0x094833311ae1b30af78d0773d8e726c5a208557c` (69 of its 69 runs); `0x8eddd896c22202ff06f26da30883bae9eed813cd` to `0xa8689ac594f27a97018e1399c9d3ba315b23a9f3` (22 of its 22 runs); `0x0166e9942365acf72722103eb26d10a1bb66f4a4` to `0xd3a70109f8d3fcffbeddcdd5ff0ca0f48ca9390b` (9 of its 9 runs).

Not the owners', by the first count: `0x2228e5704b637131a3798a186caf18366c146f74` $41,136,626, `0x73ac628b14fb35d70266e96a886b8c5fe7ce22cf` $8,255,518, `0xec8f9ef3031b0cdf05e42e0ece8d6397f92595e8` $561,875.

## 0x1a2e64b8a1977bf018850b377020bc33eaaac3c9

Holds $4,809,476 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $23,133,844 | $0 | 0 |
| `0x92bfc4d6a2afa3d08aa2497cf53fdb3c60934f10` |  | $0 | $9,778,650 | 0 |
| `0x0ced5117c653bc9411abda00f7de395447277298` |  | $0 | $8,977,054 | 0 |
| `0xe939e109ca75e9f1562d8acb2fc0174afb2675bd` | owner | $4,129,963 | $3,846,189 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $6,396,149 | $0 | 0 |
| `0xde861b88ca9d6c63aed9868304e828506abc623e` |  | $0 | $4,682,836 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $4,577,404 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $2,951,059 | $0 | 0 |
| `0x3c1a1618bb8f518f989ddd4793a45634e22c5f0e` |  | $0 | $2,609,324 | 0 |
| `0xf58bb390c5574c0b6ec70ac6029b43f751042641` |  | $0 | $2,337,683 | 0 |
| `0xe1ba7714d562b327b2e6ea59ce6b3b50f8d39f8c` |  | $0 | $2,041,812 | 0 |
| `0x03b03b39d69b4f9eae7ac32bdb5fa3da448c7c25` |  | $0 | $1,731,575 | 0 |
| `0x7fc19c5d2e6e6b60a1ceec54c0a08a3ae2e5ef7a` |  | $0 | $1,283,728 | 0 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $1,264,850 | $0 | 0 |
| `0x3d55ccb2a943d88d39dd2e62daf767c69fd0179f` |  | $941,816 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $225,188 | $499,505 | 16165 |
| `0x11aa958bcea52af2f5dc8e0dec6957902a5af8c3` |  | $627,288 | $0 | 0 |
| `0x5d3a1d5d5623d905306c9203eff12e807aced76f` |  | $0 | $549,456 | 0 |
| `0x5e0496a1e5b3b4c1af2a2c2b49f9137d6e5ad25e` |  | $0 | $499,505 | 0 |
| `0x5df5e327fa9d2d5255b42f272fbb9ac071cfd0f3` |  | $0 | $499,505 | 0 |
| `0xd1bd2d3e0622b1814ec31bb150c230144e03cc19` |  | $0 | $419,584 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $362,556 | $0 | 0 |
| `0x28e76a7f3ca34bc11f92911d9f7609e503c9b0b0` |  | $361,615 | $0 | 0 |
| `0xe0dd12249b16cadcea96682eca5e1656480e1b16` |  | $0 | $225,188 | 0 |
| `0x649dbe2d4d90346f8b0681754c55f95fdc35886b` |  | $0 | $180,665 | 0 |
| `0xa30e00188de7fa24970c0570a92879759a9039cf` |  | $117,839 | $0 | 0 |
| `0x49e683b080de91b7744a60b6f88ad6a61e31a12e` |  | $0 | $117,839 | 0 |

Not the owners', by the first count: `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $23,133,844, `0x28c6c06298d514db089934071355e5743bf21d60` $6,396,149, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $4,577,404, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $2,951,059, `0x83c41363cbee0081dab75cb841fa24f3db46627e` $1,264,850, `0x3d55ccb2a943d88d39dd2e62daf767c69fd0179f` $941,816, `0x11aa958bcea52af2f5dc8e0dec6957902a5af8c3` $627,288, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $362,556.

## 0x37e50ad834942a62e924b439494d4d5492d70cdf

Holds $5,644,825 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x9ebbe20568369536bed60cef287234c394690ce2, 0xba740c9035ff3c24a69e0df231149c9cd12bae07, 0x622cdbb80dc6f41505e8873e24616fe1cce41506, 0x8131f84619dcf020df41bc92391ef60b6b0ac287, 0xd8bb69fb32f0ec3300a05609ff5dfb874f77deb7, 0xe913816d43de7313c7d96af48b4f242991a3ec4a, 0xae9db1ff69cfca2720ff2e5d81807d7383138a39, 0x9756d7b0f6dd9059ad3602184cae26a063de3679, 0x304a42160794a5602f58294a085dd1f064c503fb, 0x1ff77ac602c30d76110c92e1546ae5d78d245b33.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $3,811,475 | $2,952,082 | 16165 |
| `0xf31ab0ef0396ce43c9e244096aacb81a453502f0` |  | $4,159,024 | $0 | 0 |
| `0xfa942e138ff9095643d54d7c53b49cd92d02035e` |  | $0 | $3,105,383 | 0 |
| `0xa10872dcad9208b821176edc030c48cc69ed423d` |  | $1,004,610 | $1,041,638 | 0 |
| `0x795cfd3d0ad6200a29ae453e0fdcbca21c3d77b8` |  | $858,493 | $1,068,167 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $1,782,219 | $0 | 0 |
| `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` |  | $1,099,715 | $0 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $1,087,716 | $0 | 0 |
| `0xc0819e1e01204bcb9cb5a0a3be826afedad6edef` |  | $1,004,740 | $0 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $735,484 | 3124 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $682,346 | 1035 |
| `0x4f4495243837681061c4743b74b3eedf548d56a5` |  | $552,372 | $0 | 1205 |
| `0x7a351a8692790463770029ac075d4e7a2d2436c6` |  | $499,870 | $0 | 0 |
| `0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5` |  | $499,870 | $0 | 0 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $423,611 | $0 | 0 |
| `0x735f1509bff25e27cd442b9bfb231324648ead9b` |  | $381,041 | $0 | 2138 |
| `0x3e56f58fffb7e416a9654a20240d2315dfb418eb` |  | $0 | $324,916 | 0 |
| `0xb444c799c09f67be01d4dfb6d86dc9dc1109c688` |  | $230,946 | $76,974 | 0 |
| `0x0b29427580a2d2bd3e91f2096d7f6949718175a7` |  | $0 | $274,058 | 0 |
| `0xbd02c51150a4ab6ce97b9de2025644594f3e75b8` |  | $249,945 | $0 | 3575 |
| `0xcd690db7ae3cc5120235d55daa13833f0e06f53c` |  | $249,935 | $0 | 0 |
| `0x21e185e2b9a1565216f2855ab94c9a677d0ce21b` |  | $249,935 | $0 | 0 |
| `0x022d5fcbdf78b89453bb1fe8d15673e0588e5e50` |  | $249,935 | $0 | 0 |
| `0xe2cea50ba5a302a691b93692e74786d6484db295` |  | $249,935 | $0 | 0 |
| `0x9ddbdcd3c5123e673e4b96992101f8ceafcd95a0` |  | $199,948 | $28,122 | 100 |
| `0x40495d41a831cf7e8524a8a69ba7f9a359b35d81` |  | $222,985 | $0 | 0 |
| `0xcfc2811b505ec0937903aeb92400a75fbb1debf5` |  | $0 | $221,391 | 242 |
| `0x75e89d5979e4f6fba9f97c104c2f0afb3f1dcb88` |  | $203,944 | $0 | 0 |
| `0xc3f14c612e81df71a40fcaa6d6e84ff6fbece0ab` |  | $0 | $201,448 | 100 |
| `0xefd78075740e455d53de904b9e72c004281dade8` |  | $199,948 | $0 | 0 |

Gave an owner most of its ETH: `0x20ad48bb6b08b330ea92c04dd980b7d17b0266f6` to `0x148d1fc4af0ad36afb71c3b3de4e9566591a3164` (2 of its 20 runs); `0xb5c2c9c95ecbb3dc4214fe9c8bd236f2faa8f2f7` to `0x18856179b08b4c92bf5ad5c7a16e11ac8bd022aa` (2 of its 65 runs); `0x698b3e6db046746423767176a73b603760860546` to `0xfe4407ffa59bf490b913d186e0bcf8dff380e075` (25 of its 25 runs); `0xbd4eb0295468c80725017f74113f5aebbd6e8d12` to `0xd8bb69fb32f0ec3300a05609ff5dfb874f77deb7` (1 of its 1 runs).

Not the owners', by the first count: `0xf31ab0ef0396ce43c9e244096aacb81a453502f0` $4,159,024, `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` $1,099,715, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $1,087,716, `0xc0819e1e01204bcb9cb5a0a3be826afedad6edef` $1,004,740, `mint` $949,754, `0x7a351a8692790463770029ac075d4e7a2d2436c6` $499,870, `0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5` $499,870, `0x9642b23ed1e01df1092b92641051881a322f5d4e` $423,611.

## 0x18382a9d5f25f8193dd22812990e15792162e03f

Holds $4,714,215 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $4,844,981 | $4,753,320 | 0 |
| `0x7096b47de3b272d4349189572903f343c4a952db` |  | $4,753,320 | $4,844,981 | 45 |
| `0xb266274f55e784689e97b7e363b0666d92e6305b` |  | $4,711,486 | $4,693,891 | 130 |
| `0xa5cbcdba37533e084104f7a2fb4f24c0b77aa526` |  | $4,693,123 | $770 | 0 |
| `0xa9dc250df4ee9273d09cfa455da41fb1cac78d34` |  | $4,267 | $0 | 5952 |

Gave an owner most of its ETH: `0x28610fcd09ceb2eeb1918b44fc76599c404ea4ae` to `0xd7169e3efc146b6208d75cdaae0bf6b9506da936` (2 of its 2 runs); `0x521b5cec5267068916869b9cee4f880807b929c3` to `0x28610fcd09ceb2eeb1918b44fc76599c404ea4ae` (21 of its 21 runs).

Not the owners', by the first count: `0xa5cbcdba37533e084104f7a2fb4f24c0b77aa526` $4,692,353, `0xb266274f55e784689e97b7e363b0666d92e6305b` $4,378,610.

## 0x830a0ba15d725fe1a5bf572fcc451eebdacfe813

Holds $4,687,633 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xccfe245c695331468ab9125f27bc168b09872bbc, 0xaff2276125d8a35fb17469c0b4084664ede14819, 0xf420c00dc90f425a9095b4b81d7ea7174ffc4ada, 0x30e14cedbfaea8bc65320019327a7e4fd2bedd55.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $6,997,569 | $0 | 0 |
| `0xb820e12704408612fd5785cd11309ca5ca545c27` |  | $0 | $6,476,928 | 0 |
| `0x236614d2521aa56e16ed504e6959f2a70f8aaad7` |  | $0 | $4,995,981 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $4,990,055 | $0 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $4,695,010 | $0 | 0 |
| `0x4c2c0f0bb2631b02ac9299c59690914ee7a200b8` |  | $3,999,464 | $0 | 0 |
| `0x2c03d75424f824aeaf01cb69123833aabd565b70` |  | $0 | $2,998,592 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $2,624,695 | $0 | 209 |
| `0xbe5985fcfcf5ee0d697641b1fa6dfb22f438edf6` |  | $0 | $2,397,688 | 0 |
| `0x70b3b8d48f87a0bd95e375ce640ee9fda756db06` |  | $0 | $2,308,633 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $1,998,020 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $1,099,411 | $0 | 0 |
| `0x011d19410fc79f140c08ffa8301e4153f17f4e27` |  | $999,741 | $0 | 0 |
| `0xa36d3c460edfc99cbc8bdb5f1b323de0d9abe6c2` |  | $0 | $999,741 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $880,945 | $0 | 0 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $872,627 | $0 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $434,996 | $334,730 | 0 |
| `0x49432514a955d4c6539db5a7f18bf4e4aa01438f` |  | $0 | $699,453 | 0 |
| `0x9db812a1b55ac6fdbd1d52e628324e2fd2dbb560` |  | $329,673 | $329,673 | 0 |
| `0xb7a1efa52713be4859940228d05f7cc51ff4fd6a` |  | $0 | $599,845 | 0 |
| `0x9bb973fe035caf5be548cba2eceaac4f656af5e1` |  | $0 | $579,426 | 0 |
| `0xc493dadc856e852cc9769a2af934ec0eb57f1484` |  | $0 | $507,700 | 0 |
| `0xd96d8f2baf0395d5fa05e0974d42f900459c5cf5` |  | $0 | $499,505 | 0 |
| `0xed6d7a012722d856829724a15d4bc4562ccee978` |  | $0 | $499,505 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $404,745 | $0 | 0 |
| `0x02950460e2b9529d0e00284a5fa2d7bdf3fa4d72` |  | $199,445 | $199,962 | 23509 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $320,032 | 287 |
| `0xd37b6cc4b422b6b1269780f9f012a70c873efd98` |  | $299,805 | $0 | 100 |
| `0x9d39a5de30e57443bff2a8307a4256c8797a3497` |  | $0 | $299,291 | 17299 |
| `0x8491c599f4b0e031c563a79b36d31e951e8930e4` |  | $249,752 | $0 | 0 |

Gave an owner most of its ETH: `0x30e14cedbfaea8bc65320019327a7e4fd2bedd55` to `0x679abc109788a01172f54c366ab55f0783c0e5bc` (17 of its 17 runs); `0xf6738399a6811aa205f3e0d0e3cd5b5b1258c5ce` to `0xccfe245c695331468ab9125f27bc168b09872bbc` (10 of its 10 runs); `0xa9851f41ec3f22f71edbf6f5725bd60ae0787891` to `0xf420c00dc90f425a9095b4b81d7ea7174ffc4ada` (1 of its 44 runs); `0xada3bf5b4aecf07462c79accbc01e45d5bae018d` to `0xf420c00dc90f425a9095b4b81d7ea7174ffc4ada` (19 of its 44 runs); `0xa9ac9f0b2316c85897cbce9a1f142d38fd574b1c` to `0x30e14cedbfaea8bc65320019327a7e4fd2bedd55` (6 of its 30 runs); `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` to `0x30e14cedbfaea8bc65320019327a7e4fd2bedd55` (10 of its 30 runs).

Not the owners', by the first count: `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $6,997,569, `0x28c6c06298d514db089934071355e5743bf21d60` $4,990,055, `0x18e296053cbdf986196903e889b7dca7a73882f6` $4,695,010, `0x4c2c0f0bb2631b02ac9299c59690914ee7a200b8` $3,999,464, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $2,624,695, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $1,998,020, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $1,099,411, `0x011d19410fc79f140c08ffa8301e4153f17f4e27` $999,741.

## 0xc5913a733c0e668cfa578898d832abc04180b91f

Holds $4,618,458 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2ceb3e994a516c6ba8658211bc94d4c280486cb7` | Safe under the same owners | $4,618,458 | $0 | 100 |

Not the owners', by the first count: `0x2ceb3e994a516c6ba8658211bc94d4c280486cb7` $4,618,458.

## 0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9

Holds $4,618,458 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2ceb3e994a516c6ba8658211bc94d4c280486cb7` | Safe under the same owners | $4,618,458 | $0 | 100 |

Not the owners', by the first count: `0x2ceb3e994a516c6ba8658211bc94d4c280486cb7` $4,618,458.

## 0x948a3d81683dc4733bdac35395c60165eb380cf0

Holds $4,618,458 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2ceb3e994a516c6ba8658211bc94d4c280486cb7` | Safe under the same owners | $4,618,458 | $0 | 100 |

Not the owners', by the first count: `0x2ceb3e994a516c6ba8658211bc94d4c280486cb7` $4,618,458.

## 0x6cc1f002c56c0fe9506e13648792ff9e5783af90

Holds $4,564,866 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3642cbea69ade6b4ab1dbc5e7d179393b94efef3` |  | $9,258,670 | $0 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,079,994 | $1,842,196 | 16165 |
| `0x16d70368d7f099d6e3675ab30569e64d8fe2daac` |  | $0 | $2,542,090 | 100 |
| `0x3e19d2e3484e7520a287387490e7ee8cce264f6d` |  | $0 | $867,665 | 0 |
| `0x5212812dccef951eae1b3e66f7759230b19cf67b` |  | $0 | $835,843 | 100 |
| `0x0000000000000000000000000000000000000000` |  | $355,949 | $0 | 0 |
| `0xf87d56703394d33c5a06006243c55cb67eb66e0c` |  | $0 | $144,530 | 0 |
| `0x6b44626fdbfd7725ddd8faceb9e35c20ace064fa` |  | $0 | $144,530 | 0 |
| `0x57fd31f2238713f7e663c598648c59efe8ef7f70` |  | $0 | $144,530 | 0 |
| `0x6a483b200674daf97360f212175aeca5f335f20d` |  | $0 | $96,354 | 0 |
| `0x0b0360a80a4efde90589292a7695b093796a2a8d` |  | $0 | $48,177 | 0 |
| `0x4b6fa1a03d3e336f444548c38ffa0825e8878f17` |  | $0 | $48,177 | 0 |
| `0x01c3956a069fb291f102d3d475399187a7be2aca` |  | $0 | $48,177 | 0 |
| `0xbaa3494dfdd3de9d88f493da7b275471e657f44f` |  | $0 | $48,177 | 0 |
| `0xb05e0d070af9f216c35d7229a4031e90bf1b6b6b` |  | $0 | $48,177 | 0 |
| `0x5499adc330ec235cd816fdf081ad32b7f7ac233a` |  | $0 | $48,177 | 0 |
| `0x8976bff4ee3575b45c76e9bf4ffe5c2def75b3a9` |  | $0 | $48,177 | 0 |
| `0x5940e8d5c599f3bd7facdb60c0a7fab5fae56fad` |  | $0 | $48,177 | 0 |
| `0xc4762e1595efa706797e6d83bdf2e0fd2d61cc37` |  | $0 | $48,177 | 0 |
| `0x8f74c29e9903f66f5121f7b9eee38ca1219c46da` |  | $0 | $48,177 | 0 |
| `0xa747efa3d34b525ef13991ffec91f510a77b6f7c` |  | $0 | $48,177 | 0 |
| `0x0e2107cd87ee110dd8844e028b4030ec9cb0f351` |  | $0 | $24,088 | 0 |
| `0x881396e494eb1bde70e5e1c5109242c0b1623c6d` | owner | $10,278 | $231 | 0 |
| `0x2cff890f0378a11913b6129b2e97417a2c302680` |  | $9,268 | $0 | 0 |

Gave an owner most of its ETH: `0x881396e494eb1bde70e5e1c5109242c0b1623c6d` to `0x4e6c2994a93b496ebe7fb1c99dfa1cf2c8c3ee80` (5 of its 15 runs).

Not the owners', by the first count: `0x3642cbea69ade6b4ab1dbc5e7d179393b94efef3` $9,258,670, `mint` $311,772, `0x2cff890f0378a11913b6129b2e97417a2c302680` $9,268.

## 0x71fcb982620ff72cfcf9559041f2cede1e9a781c

Holds $4,531,125 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb9e0ee596614186bc1e288de44089df2ae7e7045` | owner | $4,530,871 | $0 | 0 |

Gave an owner most of its ETH: `0x034b4a20f1508e5f9f5bea105e0df9ce878e1c55` to `0xb9e0ee596614186bc1e288de44089df2ae7e7045` (2 of its 2 runs).

Not the owners', by the first count: none.

## 0xedfc7b679a2ba11dfccb636641674c2adddda388

Holds $4,519,416 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xdf5330b3a060f0d3d0a6beccf0c8d6a9866a5b3f` |  | $4,557,656 | $0 | 0 |
| `0x57608714ed90e1239f700e9faa790944276ca043` |  | $0 | $30,242 | 0 |
| `0x74ef815f0f24938c6a9c28530847e52e590cda46` |  | $0 | $7,998 | 0 |

Gave an owner most of its ETH: `0xf06d95567293de2c16309e93ee77631a29b64eee` to `0xc8035e1e15c0c92fc924a27e6860a5cbc4dd437a` (1 of its 1 runs).

Not the owners', by the first count: `0xdf5330b3a060f0d3d0a6beccf0c8d6a9866a5b3f` $4,557,656.

## 0x5386719f15aa3027aebe8d184217a858c1830ef8

Holds $4,498,833 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x332ae3597d2f24724e4d0b5519be5b0f058993b7` |  | $4,498,855 | $0 | 0 |

Not the owners', by the first count: `0x332ae3597d2f24724e4d0b5519be5b0f058993b7` $4,498,855.

## 0xfc777d64c6a34e948fb3e40b2e0607ce2ea9ce21

Holds $4,467,104 in priced tokens. Owners' share: 35.6%, 34.5%, 35.6%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x13fa517e46c15c03d3a6635017084678a23616c8` | owner | $12,149,265 | $9,187,946 | 0 |
| `0x8453e8effb4a6fe029b4c8880a567643dfd1255f` |  | $0 | $11,138,093 | 0 |
| `0x669ba56eb7bd50b3153b5d7b67a2c4530ec84f07` | owner | $3,577,740 | $1,794,131 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $4,166,303 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $3,047,325 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $2,376,358 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $1,592,392 | $0 | 0 |
| `0x3bfa51223c41ced82745062b6c89b350eb194be4` |  | $0 | $1,462,763 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $469,512 | $435,340 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $585,001 | $0 | 0 |
| `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` |  | $230,923 | $0 | 0 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $112,850 | $0 | 209 |
| `0xde1c31ef18a36e44125c641063544ed5d44bfe78` |  | $77,851 | $0 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $64,483 | $0 | 209 |
| `0x1dd4da66ad84e5139eee280939d86afcbff3dda7` | owner | $3,069 | $3,079 | 0 |

Not the owners', by the first count: `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $4,166,303, `0x28c6c06298d514db089934071355e5743bf21d60` $3,047,325, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $2,376,358, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $1,592,392, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $585,001, `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` $230,923, `0xce43851485f437005ef3c1821e250c4d3c53b946` $112,850, `0xde1c31ef18a36e44125c641063544ed5d44bfe78` $77,851.

## 0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f

Holds $4,619,988 in priced tokens. Owners' share: 0.7%, 0.0%, 0.7%. Former owners: 0xf34e99527e070ed2b3ce7e80129539fc83b22559, 0xe3663591b66a1ac5b56783b75f2a93f238c2d6ce, 0xdc8cbace963108e9c8b17e0e4147f08ca03c1113, 0xf08a0095d57be0335126ac8bc62e5886cb7a48d4, 0x5808e7807e8a4ee3c5f6a765c1afa4524f0b14b0, 0x2f2c276f64e7542742331f735e07ba559fcb6cd3, 0x7e30e66da7c289d5242266825c726621988e12cb.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498` |  | $19,843,337 | $48,821,455 | 100 |
| `0xa646e29877d52b9e2de457eca09c724ff16d0a2b` |  | $64,821,646 | $0 | 5672 |
| `0x0000000000000000000000000000000000000000` |  | $38,267,212 | $891 | 0 |
| `0x0a0a576d600e6d36b949193665cf154adc68d65a` |  | $0 | $36,162,628 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $17,571,708 | 1035 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $16,262,433 | $0 | 0 |
| `0xc36442b4a4522e871399cd717abdd847ab11fe88` |  | $10,210,956 | $5,341,186 | 24384 |
| `0xdd3f50f8a6cafbe9b31a427582963f465e745af8` |  | $0 | $15,056,172 | 12350 |
| `0x0eab74d45feefd4e31280494780c4dda7966ddc0` | owner side | $12,810,636 | $0 | 0 |
| `0x7bdf634f898ad124a9adb7a1aff95a95aa864cbb` | owner side | $23,955 | $11,345,495 | 0 |
| `0xfee999764c5ce479cc4cc021a7f1df165641effb` |  | $385 | $9,998,949 | 100 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $9,039,350 | $0 | 0 |
| `0x92e8e64280353e51abaaa5b8761d4007f0b3e809` |  | $0 | $8,552,616 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $6,296,961 | $0 | 209 |
| `0x5029cbe49788f088af98ed7ef7a7af3e6f1f0186` |  | $101,434 | $5,000,244 | 100 |
| `0xd340b57aacdd10f96fc1cf10e15921936f41e29c` |  | $0 | $4,886,799 | 22142 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $4,340,955 | 6492 |
| `0xd44dbbb916458cfcabd88920e6b2e8c6ea411de0` |  | $0 | $4,216,200 | 0 |
| `0x3705015d579ca8f2d2f0ea17d4944ccae54c9260` |  | $0 | $3,830,372 | 0 |
| `0x3fc91a3afd70395cd496c647d5a6cc9d4b2b7fad` |  | $1,996,736 | $1,701,132 | 17958 |
| `0xddfabcdc4d8ffc6d5beaf154f18b778f892a0740` |  | $2,309,076 | $0 | 0 |
| `0x6572c0f78bd5955e44ecd3303f732cf2cb8070bd` |  | $0 | $2,231,330 | 0 |
| `0x6e316df7c081814d3be9ed4faad3b314538332be` |  | $0 | $2,205,958 | 0 |
| `0xa7efae728d2936e78bda97dc267687568dd593f3` |  | $2,107,556 | $0 | 0 |
| `0x2d53a78804f47867032c896c1a05ed6697874aa2` |  | $2,054,368 | $0 | 0 |
| `0x9eef9e437e236625a4da7aeac9d70b7907503743` |  | $0 | $1,999,582 | 0 |
| `0x7391375e8b8cbbe1e03a7ec1b3ee65961b38a2a6` |  | $1,967,890 | $0 | 0 |
| `0x9ee457023bb3de16d51a003a247baead7fce313d` |  | $1,514,205 | $0 | 0 |
| `0x3d9f473dd68447bd5670a969909d58f910a89664` |  | $0 | $1,507,155 | 0 |
| `0x09e2c8339144ce667428c36105c122de0ca4edb7` |  | $0 | $1,417,237 | 0 |

Gave an owner most of its ETH: `0x5808e7807e8a4ee3c5f6a765c1afa4524f0b14b0` to `0x95cedc6cae970e28c400ca280ba7e19d40f13be9` (3 of its 36 runs); `0x7bdf634f898ad124a9adb7a1aff95a95aa864cbb` to `0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06` (24 of its 36 runs); `0x0eab74d45feefd4e31280494780c4dda7966ddc0` to `0x6f931388cd80d38c1d6dddfe6795c25bc544b40e` (7 of its 7 runs); `0xe027688a57c4a6fb2708343cf330aaeb8fe594bb` to `0xc5509018919828d2d64175e2ef25ed1f303445f9` (8 of its 8 runs); `0xac971d8554e0b25c8372e51fa75a6953cf2a470d` to `0xf34e99527e070ed2b3ce7e80129539fc83b22559` (2 of its 2 runs); `0xbc9a9ac7dc36b1706732374bf632ef39fb6efbc3` to `0xdc8cbace963108e9c8b17e0e4147f08ca03c1113` (98 of its 110 runs); `0xdc8cbace963108e9c8b17e0e4147f08ca03c1113` to `0xf08a0095d57be0335126ac8bc62e5886cb7a48d4` (2 of its 2 runs); `0xf34e99527e070ed2b3ce7e80129539fc83b22559` to `0x5808e7807e8a4ee3c5f6a765c1afa4524f0b14b0` (8 of its 102 runs); `0xf08a0095d57be0335126ac8bc62e5886cb7a48d4` to `0x2f2c276f64e7542742331f735e07ba559fcb6cd3` (16 of its 38 runs).

Not the owners', by the first count: `0xa646e29877d52b9e2de457eca09c724ff16d0a2b` $55,276,833, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $16,262,433, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $9,039,350, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $6,296,961, `0xddfabcdc4d8ffc6d5beaf154f18b778f892a0740` $2,309,076, `0xa7efae728d2936e78bda97dc267687568dd593f3` $2,107,556, `0x2d53a78804f47867032c896c1a05ed6697874aa2` $2,054,368, `0x7391375e8b8cbbe1e03a7ec1b3ee65961b38a2a6` $1,967,890.

## 0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5

Holds $4,426,545 in priced tokens. Owners' share: 99.9%, 99.9%, 99.9%. Former owners: 0x17d4ce2691fc4570ae593be3c90a4f84613c051c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $8,521,924 | $9,184,106 | 0 |
| `0x5f1dc84ba060ea3f7429c6a7bbedd9243cf1209b` |  | $7,049,432 | $0 | 16980 |
| `0x018008bfb33d285247a21d44e50697654f754e63` |  | $0 | $7,049,432 | 2400 |
| `0x07499c08287a6cd6514cace69100916c67631dc7` | owner | $5,599,931 | $757,965 | 0 |
| `0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8` |  | $1,749,432 | $2,804,780 | 2400 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $2,135,102 | $0 | 2400 |
| `0x4c3ccc98c01103be72bcfd29e1d2454c98d1a6e3` |  | $0 | $1,376,781 | 21567 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $1,353,996 | $0 | 24294 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $191,973 | $947,430 | 5428 |
| `0xa7e4ddde3cbcef122851a7c8f7a55f23c0daf335` |  | $757,965 | $0 | 3462 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $0 | $726,884 | 170 |
| `0xda0002859b2d05f66a753d8241fcde8623f26f4f` |  | $636,839 | $0 | 18096 |
| `0xa88f0329c2c4ce51ba3fc619bbf44efe7120dd0d` |  | $194,072 | $193,111 | 1269 |
| `0x3225737a9bbb6473cb4a45b7244aca2befdb276a` |  | $0 | $371,958 | 1428 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $355,064 | 2972 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $3,563 | $570 | 16165 |

Not the owners', by the first count: none.

## 0xc5174bbf649a92f9941e981af68aaa14dd814f85

Holds $4,428,357 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xda19157f84ee725140f3acc5a714d4c73c39b7ab, 0x03c723719301c21ea3b8ef0ebed74917cf182967, 0x225ab91c898fa7076c1272c2f8efcfa9c0439502.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x6972b05a0c80064fbe8a10cbc2a2fbcf6fb47d6a` |  | $16,745,744 | $16,318,941 | 0 |
| `0x2ba338dc501faa7231425af8edf994b97fda3f3e` |  | $13,393,494 | $10,299,177 | 0 |
| `0x5da0950898444ce5b08cfb400a53f28359a63ec9` |  | $0 | $8,462,947 | 0 |
| `0x1c2ca537757e1823400f857edbe72b55bbae0f08` |  | $0 | $4,525,697 | 2941 |
| `0x1802a0b2543934ae0224fd62d7bf0c5a92b1d1e0` |  | $3,432,942 | $0 | 0 |
| `0xcf9b03bd47230a98bf77211ccc7625ea72a0e04b` |  | $982,545 | $0 | 0 |
| `0x3c08160f93903b23f2d74821c825b75a870fec7f` |  | $616,607 | $0 | 0 |
| `0x0b650820dde452b204de44885fc0fbb788fc5e37` |  | $314,628 | $259,943 | 0 |
| `0xcb0695c5e231d04a36feb07841e26d44e6d08c9d` |  | $567,258 | $0 | 0 |
| `0xca7c767854b1e7305de07247ab85e30543d1d9c9` |  | $550,064 | $0 | 0 |
| `0x8d8a9f09d86a54425a7be7bd37e17eed0f2dea59` |  | $439,886 | $0 | 0 |
| `0x5b6bffcec89c5ed2e3f3c5d5d28cafc4aec775c8` |  | $304,463 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $260,543 | $0 | 100 |
| `0x574ca6f4ace7938a5c7bf0744789911961d21eb6` |  | $238,968 | $0 | 0 |
| `0x2e2771032d119fe590fd65061ad3b366c8e9b7b9` |  | $196,738 | $0 | 0 |
| `0x1891b41864387f858684686c9fd6f9a647700dd2` |  | $154,549 | $0 | 0 |
| `0x5abcfde6bc010138f65e8dc088927473c49867e4` |  | $136,032 | $0 | 0 |
| `0xa273164a466dbf9f0173996078fb382acc73f9e3` |  | $28,338 | $99,974 | 0 |
| `0x6fd46a3b93776bb4581b0ae222a6d95b1a446627` |  | $102,973 | $0 | 0 |
| `0x92a4a59984cf86fd979477be4449e7ebc562c964` |  | $100,770 | $0 | 0 |
| `0x20ae166b334da66d8ed951886fc12f85740a115a` |  | $85,178 | $0 | 0 |
| `0x77f41144e787cb8cd29a37413a71f53f92ee050c` |  | $82,611 | $0 | 0 |
| `0xb5bae7e37cc502869bf8ba83cc40297e3a45d463` |  | $70,299 | $0 | 0 |
| `0x005679cae803224443c7f96440a175eff6de003a` |  | $64,833 | $0 | 0 |
| `0x84c727f6459ddf6e7d4bb3fde1bd6c5761488ddc` |  | $58,548 | $0 | 0 |
| `0x6fbd1b5015deb91dde137fc549df1d04e09eab6d` |  | $57,985 | $0 | 0 |
| `0xcbe203901e2f3ca910558efba39a48af89e3c558` |  | $56,575 | $0 | 0 |
| `0x291242295a100023d1665d334ebb68912d0f9c77` |  | $54,141 | $0 | 0 |
| `0x0b99363648efea66689d58a553bb015957083c57` |  | $53,411 | $0 | 0 |
| `0xb7479880df82251c4f164be8e79fe12bd760737f` |  | $52,939 | $0 | 0 |

Of $9,932 that the owners' side paid in, $8,907 had reached the payer from other accounts within 50,400 blocks before: `0x18a0ba01bbec4aa358650d297ba7bb330a78b073` $7,907, `0x1660b447c826b3dc47f18205062bed30c07a4872` $1,000. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x5e230fed487c86b90f6508104149f087d9b1b0a7` to `0x96156ffc3e81a943ec4ef53f61d27fa991d3a4c7` (30 of its 32 runs); `0xa628f0b29e0f0339b7d81f1dd197ba978e064b79` to `0xda19157f84ee725140f3acc5a714d4c73c39b7ab` (1 of its 1 runs); `0xc594cdc8d7316ee85fce354a690cb9235d9827d9` to `0x225ab91c898fa7076c1272c2f8efcfa9c0439502` (5 of its 5 runs).

Not the owners', by the first count: `0x2ba338dc501faa7231425af8edf994b97fda3f3e` $13,393,494, `0x1802a0b2543934ae0224fd62d7bf0c5a92b1d1e0` $3,432,942, `0xcf9b03bd47230a98bf77211ccc7625ea72a0e04b` $982,545, `0x3c08160f93903b23f2d74821c825b75a870fec7f` $616,607, `0xcb0695c5e231d04a36feb07841e26d44e6d08c9d` $567,258, `0xca7c767854b1e7305de07247ab85e30543d1d9c9` $550,064, `0x8d8a9f09d86a54425a7be7bd37e17eed0f2dea59` $439,886, `0x6972b05a0c80064fbe8a10cbc2a2fbcf6fb47d6a` $426,803.

## 0x9da1be317f399f891a7ca5077a3e3041617a40f0

Holds $4,379,047 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x7f3e002996a58ead1c512dee2f6bb60e82dba223` |  | $3,051,649 | $0 | 23 |
| `0xf9b5adbe8e9109d561e7e0d9dda895a820d8a5b2` |  | $654,795 | $0 | 0 |
| `0x92e6f7ad96f939b3cccb416dc32d621e73efd9c0` |  | $372,751 | $0 | 23 |
| `0x3b98b9e9cb75c1cb1729aab8f09ced2936505e4f` |  | $299,803 | $0 | 0 |

Gave an owner most of its ETH: `0x6905de4998376a434172bf4e854b62f609e4d391` to `0x6e7ecc923e06a676c60c149c908cb36b27402eba` (2 of its 2 runs).

Not the owners', by the first count: `0x7f3e002996a58ead1c512dee2f6bb60e82dba223` $3,051,649, `0xf9b5adbe8e9109d561e7e0d9dda895a820d8a5b2` $654,795, `0x92e6f7ad96f939b3cccb416dc32d621e73efd9c0` $372,751, `0x3b98b9e9cb75c1cb1729aab8f09ced2936505e4f` $299,803.

## 0x27be856e8b8d24220e53b933e29d46a477858ce7

Holds $4,338,520 in priced tokens. Owners' share: 63.3%, 53.9%, 62.6%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x69db2c89974f74b4a16e54eb75884465a55f3980` | owner | $15,428,853 | $9,269,199 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $12,250,858 | $6,294,264 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,019,023 | $2,627,872 | 16165 |
| `0x9ff58f4ffb29fa2266ab25e75e2a8b3503311656` |  | $2,064,339 | $2,062,133 | 1779 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $3,007,050 | 1035 |
| `0xc035a7cf15375ce2706766804551791ad035e0c2` |  | $1,408,708 | $1,407,670 | 1909 |
| `0xc329400492c6ff2438472d4651ad17389fcb843a` |  | $1,407,670 | $1,407,670 | 45 |
| `0xeffc18fc3b7eb8e676dac549e0c693ad50d1ce31` |  | $912,235 | $1,540,007 | 9887 |
| `0x879146f34a93f9904bced45e75e6837858eb8b1a` |  | $0 | $2,167,957 | 0 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $1,332,364 | 6492 |
| `0x971e5b5d4baa5607863f3748febf287c7bf82618` |  | $540,146 | $540,146 | 45 |
| `0x87b454eaec02b7748e5433b1232504fc61636047` |  | $550,751 | $518,807 | 0 |
| `0x3167c452fa3fa1e5c16bb83bc0fde4519c464299` |  | $312,180 | $618,908 | 5428 |
| `0xa434d495249abe33e031fe71a969b81f3c07950d` |  | $308,738 | $615,478 | 5763 |
| `0x028171bca77440897b824ca71d1c56cac55b68a3` |  | $413,903 | $458,940 | 1779 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $693,727 | $0 | 22142 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $685,065 | 3124 |
| `0x0303855164a218384804131ad9485ff8c7e32ee6` |  | $476,349 | $157,028 | 0 |
| `0xdc24316b9ae028f1497c275eb9192a3ea0f67022` |  | $277,600 | $272,489 | 15735 |
| `0xdef1c0ded9bec7f1a1670819833240f027b25eff` |  | $0 | $549,596 | 1229 |
| `0x1982b2f5814301d4e9a8b0201555376e62f82428` |  | $161,741 | $156,703 | 1779 |
| `0x989aeb4d175e16225e39e87d0d97a3360524ad80` |  | $0 | $296,955 | 13397 |
| `0xf403c135812408bfbe8713b5a23a04b3d48aae31` |  | $296,955 | $0 | 14398 |
| `0x030ba81f1c18d280636f32af80b9aad02cf0854e` |  | $0 | $218,128 | 1779 |
| `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` |  | $199,838 | $0 | 0 |
| `0x2ce66de4baf765a26b7eeff5d011f163dd3823da` | owner | $0 | $141,633 | 0 |
| `0xc4c319e2d4d66cca4464c0c2b32c9bd23ebe784e` |  | $0 | $107,764 | 45 |
| `0x503828976d22510aad0201ac7ec88293211d23da` |  | $99,948 | $0 | 0 |
| `0x4c259ceea08f9976332c0eeefec923d5ec75965e` |  | $0 | $99,948 | 0 |
| `0x3416cf6c708da44db2624d63ea0aaef7113527c6` |  | $56,477 | $0 | 22142 |

Of $15,428,853 that the owners' side paid in, $2,504,951 had reached the payer from other accounts within 50,400 blocks before: `0x5958a8db7dfe0cc49382209069b00f54e17929c2` $916,570, `0xa3f14cb81e6edb7b1249755dd20e2bfb23597fd7` $722,652, `0xa258c4606ca8206d8aa700ce2143d7db854d168c` $528,044, `0x1d22397edfc4edf622d692050635bfc1febf1404` $123,187, `0x6ec38b3228251a0c5d491faf66858e2e23d7728b` $82,150, `0xbb289bc97591f70d8216462df40ed713011b968a` $74,593. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x6ec38b3228251a0c5d491faf66858e2e23d7728b` to `0x69db2c89974f74b4a16e54eb75884465a55f3980` (1 of its 151 runs).

Not the owners', by the first count: `0x0303855164a218384804131ad9485ff8c7e32ee6` $319,322, `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` $199,838, `0x503828976d22510aad0201ac7ec88293211d23da` $99,948, `0x8840258eef8ea30c5f43f4501b755b9a996906c6` $51,578, `0x1fcbc94e32c45c3ae34f444682b848d49c23a029` $38,376, `0x87b454eaec02b7748e5433b1232504fc61636047` $31,944.

## 0xd4f9a165a0a7ad65e3cf536a1ec190deb930379d

Holds $4,302,691 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x8d8846d9bcc3c85cd2beff957b1a6f9abaca85eb.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb443790d57b825eaa13429519c5c5dc8d3db6273` |  | $4,301,151 | $0 | 0 |
| `0xa3802a0a7c9c268e595c6dc1a63ed42767b4a4dd` |  | $1,539 | $0 | 0 |

Gave an owner most of its ETH: `0x87fe7fa7a828156b319430ae8b55fea167654dad` to `0xe9dc190df68a31d50cd1344943257229fab649d1` (1 of its 1 runs); `0x3e9b8d00064f07f1ef0f898f8f9787a304afdbb5` to `0x0ff12d5643469d2c8a23f3213d4230c730d28aed` (2 of its 2 runs).

Not the owners', by the first count: `0xb443790d57b825eaa13429519c5c5dc8d3db6273` $4,301,151, `0xa3802a0a7c9c268e595c6dc1a63ed42767b4a4dd` $1,539.

## 0xd7af176e956163cd514add9c6de97bb5bf7fcde8

Holds $5,350,287 in priced tokens. Owners' share: 8.8%, 2.4%, 8.8%. Former owners: 0x8471eb9bc3bb8f78416729ffe695cd58e134b6bb, 0xfc8fa579f21d0c71555f712c7398b565fdaec678, 0x178098c7838fef0c303536a7ecba6b283c19b0c7, 0x0664b82b6927c10562507a4f32798eef1c91d4ab, 0xda13bf5676f50ae632857a6bedaec641aeb8b341.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x795774060a55cec0979a36061c1e74f0abd86d11` | owner side | $5,493,752 | $4,861,601 | 0 |
| `0xa3692f4c74e36b984551f329239e7387eef63f26` |  | $5,146,574 | $0 | 0 |
| `0xc2eb4e0a17505a60e1385d276126e2539ffc0716` |  | $3,461,892 | $299,922 | 100 |
| `0x5ab5d73325c430d51de6578fc0679123d8c0b308` |  | $0 | $2,698,716 | 0 |
| `0x80d4230c0a68fc59cb264329d3a717fcaa472a13` |  | $0 | $2,179,435 | 4625 |
| `0x0000000000000000000000000000000000000000` |  | $1,391,067 | $0 | 0 |
| `0xfd78ee919681417d192449715b2594ab58f5d002` |  | $0 | $709,816 | 9295 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $691,313 | $0 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $0 | $599,845 | 2400 |
| `0xface5f429c0b406277f5f38575fc77d9a83cf648` |  | $442,288 | $381 | 0 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $399,896 | 17575 |
| `0x05ff6964d21e5dae3b1010d5ae0465b3c450f381` |  | $312,774 | $0 | 0 |
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $126,576 | $0 | 209 |

Gave an owner most of its ETH: `0x795774060a55cec0979a36061c1e74f0abd86d11` to `0x00e29eb2093718f7cbb4c68b37b5879ca90a8de7` (23 of its 23 runs).

Not the owners', by the first count: `0xa3692f4c74e36b984551f329239e7387eef63f26` $5,146,574, `0xc2eb4e0a17505a60e1385d276126e2539ffc0716` $3,161,970, `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $691,313, `0xface5f429c0b406277f5f38575fc77d9a83cf648` $442,288, `mint` $368,430, `0x05ff6964d21e5dae3b1010d5ae0465b3c450f381` $312,774, `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $126,576.

## 0x96f7bae916ed31ef4309372a5da7589b1d492414

Holds $4,280,938 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x7b5d66d183b8e9c39fa10ea0f892e5e0e2ca52bd` |  | $3,037,807 | $0 | 100 |
| `0xe8cfe81fc3ca680525a0a9d3a705a8fc81eb4587` |  | $1,522,864 | $0 | 100 |
| `0x9cb65256fae183a8ab95377f21016d100ddffa3a` |  | $0 | $279,723 | 0 |

Not the owners', by the first count: `0x7b5d66d183b8e9c39fa10ea0f892e5e0e2ca52bd` $3,037,807, `0xe8cfe81fc3ca680525a0a9d3a705a8fc81eb4587` $1,522,864.

## 0x0bf3c06f8354f4f9b562989ff64367dee648b9a2

Holds $4,165,632 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x218e8aa711cdb3bdaf72b57407a1d82db6b9c315` |  | $0 | $17,029,881 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $6,371,588 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $5,368,957 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $4,587,406 | $0 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $4,521,828 | $0 | 209 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $4,256,103 | $0 | 0 |
| `0x1b61697f79457667452b7d6ea1f36635f6489fa9` |  | $0 | $2,342,065 | 0 |
| `0x1e5c84eb7b93d798615b2dd0467622143142d4ff` |  | $0 | $1,693,435 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $1,647,367 | $0 | 0 |
| `0x876eabf441b2ee5b5b0554fd502a8e0600950cfa` |  | $1,499,608 | $0 | 0 |
| `0x665d2e2d341f98f1675ea395646c2184d947eaca` |  | $0 | $1,499,608 | 0 |
| `0x5934c7f50e01dcd8d554622e3ef859fc6c73aa04` |  | $0 | $999,741 | 0 |
| `0x17e49502febdf7b3bd3a9842a325036d729b7654` |  | $999,010 | $0 | 0 |
| `0xc73288bfa2292dc667e1396307f9493782cefbed` |  | $0 | $599,845 | 0 |
| `0x21789cd5453f81ec83504cf709c27fc1003fd2ed` |  | $0 | $555,754 | 0 |
| `0x066b096aa5112042934f2294b4219299bb6afb01` |  | $0 | $358,964 | 0 |
| `0x46340b20830761efd32832a74d7169b29feb9758` |  | $112,182 | $0 | 0 |
| `0x7c1b4b31fd641e1ea73e895b3656d93a659f0d0d` |  | $0 | $109,891 | 0 |
| `0x28c2cc456bffd482aa72e0224efaeb6a016f794d` |  | $0 | $63,119 | 0 |
| `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` |  | $53,882 | $0 | 0 |

Gave an owner most of its ETH: `0xeadbd21fc380afbc9913dab4c441a928e043321c` to `0x37b78e24427e09062d744802cf0cdd908fa8f106` (41 of its 41 runs).

Not the owners', by the first count: `0x9696f59e4d72e237be84ffd425dcad154bf96976` $6,371,588, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $5,368,957, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $4,587,406, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $4,521,828, `0x28c6c06298d514db089934071355e5743bf21d60` $4,256,103, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $1,647,367, `0x876eabf441b2ee5b5b0554fd502a8e0600950cfa` $1,499,608, `0x17e49502febdf7b3bd3a9842a325036d729b7654` $999,010.

## 0x618b5491461bcf0e0e0164c6c95474bfc98d7c25

Holds $4,049,027 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x3847f0b0a1038fe6f393997234578179428f5e33.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $16,232,898 | $7,725,140 | 16165 |
| `0xfb0682d96a06bf53e0b34ec917c6e672b33eb315` |  | $0 | $11,979,544 | 0 |
| `0xe18d90cc64bb8a5aab6f3fb8060a90ed14d65a72` |  | $11,638,547 | $0 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $7,725,140 | 3124 |
| `0xda530d5e35204195b14f6dacfcc1beccc37a9a6e` |  | $2,807,089 | $0 | 0 |
| `0xd6c869121021de9a8dea0771e1f79ae8099e4cd9` |  | $0 | $1,999,482 | 0 |
| `0xe46da655cb24b508e51ad2cc3458fbfac284f66c` |  | $0 | $915,994 | 0 |
| `0x85f643c7a16b15e6249c56644c14bb43317aa81a` |  | $0 | $915,994 | 0 |
| `0x6edc299d1632c08a5ac839acf8547dee5e121897` |  | $850,969 | $0 | 0 |
| `0x1e7d566a7a35542d2e506677076d4483a0ed4775` |  | $0 | $839,782 | 45 |
| `0x1e6e43a444d9ac52af6f7fd938fd88ad3ac27dbc` |  | $0 | $808,230 | 100 |
| `0xf6a5d3dd7c988b1d9b029886cd404b582aaa26e1` |  | $0 | $808,230 | 0 |
| `0x517e43f689376b574cb747dcdde001167cbce35c` | owner side | $1 | $799,803 | 100 |
| `0x911fd39dd10e5deaff1f221e2aa78dee25ae22ee` |  | $0 | $669,602 | 100 |
| `0xf70da97812cb96acdf810712aa562db8dfa3dbef` |  | $356,542 | $0 | 0 |
| `0xc501ff39b8995ec94e7ed953e7be0074b08dcdb0` |  | $0 | $261,713 | 0 |
| `0x2efc8ff935c7d27d526875e111c73b49041648a6` |  | $0 | $230,923 | 0 |
| `0x21c85e8efc0799f026ffe7f54b5851d5b0419bf3` |  | $204,996 | $0 | 0 |
| `0xf19a43d4a5936fe76d9fc19eebe39b569033f10f` |  | $0 | $89,977 | 0 |
| `0x555ce236c0220695b68341bc48c68d52210cc35b` |  | $9,977 | $0 | 23 |
| `0x7de01dd4bd9d3b48a99c01222c0b7efdcbbeda76` |  | $0 | $5,019 | 0 |
| `0x303831f246e25bf8d77956f8923edcc64a5df25b` |  | $0 | $3,341 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $1,537 | $0 | 0 |

Gave an owner most of its ETH: `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` to `0x683433ca6ffa97a5a608e30d24156ef1d0417088` (3 of its 3 runs).

Not the owners', by the first count: `0xe18d90cc64bb8a5aab6f3fb8060a90ed14d65a72` $11,638,547, `0xda530d5e35204195b14f6dacfcc1beccc37a9a6e` $2,807,089, `0x6edc299d1632c08a5ac839acf8547dee5e121897` $850,969, `0xf70da97812cb96acdf810712aa562db8dfa3dbef` $356,542, `0x21c85e8efc0799f026ffe7f54b5851d5b0419bf3` $204,996, `0x555ce236c0220695b68341bc48c68d52210cc35b` $9,977, `0x28c6c06298d514db089934071355e5743bf21d60` $1,537.

## 0xb272e3bd07115af283214936b1a1c420c000b69a

Holds $4,017,311 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $3,496,633 | $0 | 0 |
| `0x71497516441a71ee0f6a9b99262e96b1d5cd3271` |  | $998,969 | $0 | 0 |
| `0x587b1e4729def0beb0586717f12498765c8b76b9` |  | $0 | $917,096 | 0 |
| `0x7e102ab1439a4589ad42abb9fd51671f386df453` |  | $438,805 | $0 | 0 |

Not the owners', by the first count: `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $3,496,633, `0x71497516441a71ee0f6a9b99262e96b1d5cd3271` $998,969, `0x7e102ab1439a4589ad42abb9fd51671f386df453` $438,805.

## 0xbd17f5bd09c88910c821e8e2761af03fb8c04b7e

Holds $4,002,249 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $4,001,550 | $0 | 209 |

Not the owners', by the first count: `0xce43851485f437005ef3c1821e250c4d3c53b946` $4,001,550.

## 0xc06122b78eccece4ddd8360ca04480324b6f884f

Holds $3,996,045 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xda29a1f20a5b59a35ac21e3727c6e91b40a56e24` |  | $3,996,046 | $1 | 100 |

Not the owners', by the first count: `0xda29a1f20a5b59a35ac21e3727c6e91b40a56e24` $3,996,045.

## 0x5562531b8f03490b4a18d54cfb04043035a316ca

Holds $3,871,180 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x40e34cdfc3419fca4eaf4356c082e46479302491.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` |  | $2,197,811 | $0 | 0 |
| `0xf3e9fdd1ae54e5ad88ee540855f83cf3918f4385` |  | $999,000 | $0 | 0 |
| `0xde1c31ef18a36e44125c641063544ed5d44bfe78` |  | $499,514 | $0 | 0 |
| `0x690c3eebf6ee237f00fc96f9766282f096c191cc` |  | $174,826 | $0 | 0 |

Gave an owner most of its ETH: `0x73177156bd1f3216324008f5a1649c0a7bb485e0` to `0x71240e1ce08151d41373fe27f196847d64d6f5f6` (1 of its 1 runs); `0x7eb065b1f543687b79ce51e72f71c9af55478f1e` to `0x8e2aba4b039b05227398c58eb9f29a522eb09984` (4 of its 4 runs).

Not the owners', by the first count: `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` $2,197,811, `0xf3e9fdd1ae54e5ad88ee540855f83cf3918f4385` $999,000, `0xde1c31ef18a36e44125c641063544ed5d44bfe78` $499,514, `0x690c3eebf6ee237f00fc96f9766282f096c191cc` $174,826.

## 0x5c7882779bdb9173ce78b9dcfd79f81a17590316

Holds $3,842,881 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9e01afae9ac7ab830c3a5f28a2ee1e2812e0787f` |  | $10,901,509 | $26,303,529 | 2172 |
| `0x66a7b66d7e823155660bdc6b83beaaa11098ea89` |  | $7,343,613 | $9,814,331 | 100 |
| `0xba5e982bf8518cf67b6453dc94dc61826c72dff9` |  | $10,901,509 | $0 | 100 |
| `0xd32deb5209f0354d996b845c786b09091a4e7ab5` | Safe under the same owners | $10,901,509 | $0 | 2172 |
| `0x0000000000000000000000000000000000000000` |  | $3,851,928 | $532,231 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,191,988 | $1,869,076 | 16165 |
| `0xdfb1951ebe98d5f46807ec11119710dcfcdab72a` |  | $0 | $2,350,566 | 100 |
| `0x67d0425486bf50de8ced8f7e70106fcfab6734da` |  | $0 | $1,000,241 | 0 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $514,557 | $0 | 6492 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $499,723 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $499,499 | $0 | 0 |
| `0x7d38e951b47d28b45baea76049cf830f63c1d922` |  | $0 | $257,695 | 0 |
| `0x22961a515f5b5da59f126cbb19929bcc858f1532` |  | $0 | $257,695 | 0 |
| `0x581d67ffc3164113c0ec81d054335938911c9320` | owner side | $0 | $201,048 | 100 |
| `0xa501d9458bebdbdb021f6a920e8bc2a78864f9a2` |  | $0 | $176,538 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $5,407 | $0 | 100 |
| `0x5fda40ffe1e4b5a0015992785d37aab5915b4461` |  | $0 | $5,407 | 0 |

Not the owners', by the first count: `0xba5e982bf8518cf67b6453dc94dc61826c72dff9` $10,901,509, `0xd32deb5209f0354d996b845c786b09091a4e7ab5` $10,901,509, `0x28c6c06298d514db089934071355e5743bf21d60` $499,723, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $499,499, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $5,407.

## 0x1b169f7d74cfd851b5abd47d3ed70fa582817623

Holds $3,853,667 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x849364edb73ee253a2c129c4b6a6b54a78f6f109` |  | $8,998,168 | $0 | 0 |
| `0xfc768c2ee78b36e161f5878afcbb8bff0fad1d8f` |  | $0 | $7,008,187 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $1,232,681 | $0 | 0 |
| `0xd595573ebbc6c7d9bd46c3502d299cc5e4e34b3f` | owner | $0 | $1,199,689 | 0 |
| `0x2c01d0e48c88d7c599d3720c64b15fc597314980` |  | $1,000,241 | $0 | 0 |
| `0x6bf9e8fe0e4447d3a6cf32a25c27223477ba859c` |  | $0 | $874,773 | 0 |
| `0xfe598085a4269c11a80eb95f3db07914f48352da` |  | $0 | $299,922 | 0 |
| `0xa0ad27074ec9d20cd50d4c593f5eadfc9b9d2a0e` |  | $249,935 | $0 | 100 |
| `0x5dd6b154069d4b4494f427324e1ddaa97417e19e` |  | $172,206 | $49,987 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $179,975 | $0 | 100 |
| `0x1859c2adeba5e9d743c41d7b3e872b16b57030c8` |  | $149,961 | $0 | 100 |
| `0x4cb06e0422498d5c6b647c339e3707f9fc0cf7c6` |  | $149,852 | $0 | 0 |
| `0x6624b2c40f0f10e702a067527a03e8c84d2e7f50` |  | $120,469 | $0 | 0 |
| `0x29609bd06cf805c3f4e92eaa0d2bdc69c7662f2e` |  | $119,881 | $0 | 0 |
| `0x8686376cc9ef9bb7e31af62d7caed0143b842f77` |  | $100,474 | $0 | 0 |
| `0xbc2b09fb9eeb1693fddbac3aba92b9d75fcaba41` |  | $89,977 | $0 | 0 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $75,936 | $0 | 0 |
| `0xbfb8345ccb067ba60ae654089520c5c2b695c8f3` |  | $75,480 | $0 | 0 |
| `0xf0b15b9bb35b8651b422750c8d55c3b5c297d1c8` |  | $45,488 | $0 | 100 |
| `0xfe90d43567a1bae1a6d780856d523230eddaf232` |  | $45,488 | $0 | 100 |
| `0x78eb8d75e2951035d53f60e54f5f75bb3f4ddbbb` |  | $45,488 | $0 | 0 |
| `0x77795058c104774929780e73b1f22a43a0cdee1c` |  | $30,492 | $0 | 0 |
| `0x7b60ea021804cf38c52045bff6de10d29ab0380c` |  | $30,470 | $0 | 100 |
| `0xc15add7eb1ba708bc7189cef6a4c47200b77a52b` |  | $29,992 | $0 | 23 |
| `0x64ec2e18847b1e24f4cf2a5bd04bf0429e44d644` |  | $29,992 | $0 | 0 |
| `0xe53711ff2455429a773cbe0c765a3268000ce482` |  | $29,980 | $0 | 100 |
| `0x9a9232ee98649324e9351dd9e93e0b1c2b553de2` |  | $29,970 | $0 | 0 |
| `0x99a1a22cf24c86a8f1cb8583c3de4d9fc4b705c9` |  | $29,970 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $19,500 | $0 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $18,487 | $0 | 0 |

Gave an owner most of its ETH: `0xd595573ebbc6c7d9bd46c3502d299cc5e4e34b3f` to `0x6eab1edb965371597a719eeda67fe245ea65269e` (12 of its 12 runs); `0x7db1fc6c0ed9b75f6df8e5628f72f3caab65f67a` to `0xd595573ebbc6c7d9bd46c3502d299cc5e4e34b3f` (6 of its 6 runs).

Not the owners', by the first count: `0x849364edb73ee253a2c129c4b6a6b54a78f6f109` $8,998,168, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $1,232,681, `0x2c01d0e48c88d7c599d3720c64b15fc597314980` $1,000,241, `0xa0ad27074ec9d20cd50d4c593f5eadfc9b9d2a0e` $249,935, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $179,975, `0x1859c2adeba5e9d743c41d7b3e872b16b57030c8` $149,961, `0x4cb06e0422498d5c6b647c339e3707f9fc0cf7c6` $149,852, `0x5dd6b154069d4b4494f427324e1ddaa97417e19e` $122,219.

## 0x3faf5eb06b4896bde90264d61a91c2b2f8cffb43

Holds $3,825,023 in priced tokens. Owners' share: 19.1%, 19.1%, 19.1%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa6504bd1b5781fc6c77ed9cd933f199d0c0718ad` | owner | $3,282,805 | $0 | 23 |
| `0xcabb6ccd403b8cc0d9bd9426bbe2a0fd77c4d303` |  | $542,218 | $0 | 0 |

Of $3,282,805 that the owners' side paid in, $2,550,492 had reached the payer from other accounts within 50,400 blocks before: `0x017aa47f9bfe39f2364fd5f66fda3c373e96b9a6` $1,343,971, `0x44fc2ac30ed5c289c2844dd7af56a6fe276b6cd6` $804,628, `0xf5ab3d9995d108b51d7afe72176c808d254ab911` $130,889, `0x32f748992cdce3f23cedc857cab233934dfdc7b6` $65,739, `0xf2fc8c3791a5826ff9696c8941fcf967ab2832a9` $48,074, `0x87e54e37d0c3a32588d0cb88a0fb2c30e479e386` $47,205. That part counts as theirs in the shares above.

Not the owners', by the first count: `0xcabb6ccd403b8cc0d9bd9426bbe2a0fd77c4d303` $542,218.

## 0xac479853667375ac0b55b39ea2be772bd9ec66e4

Holds $3,792,972 in priced tokens. Owners' share: 0.0%, 0.2%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x8a25d8c9fa8c7a726137f2d618d85cbc2c083f78` | owner | $76,328,634 | $30,076,632 | 0 |
| `0x7bf798ce05e273842e5dfa77761d9db2536e0792` |  | $0 | $16,809,651 | 0 |
| `0x2c9586961ec6ceafa220ad4d839310be2f4bc7c8` |  | $0 | $7,631,017 | 0 |
| `0xf53eaeb7e6f15cbb6db990eaf2a26702e1d986d8` |  | $0 | $6,998,187 | 100 |
| `0x47932ac4feca01a5c5b9bafc71461f5ddc0e4102` |  | $0 | $5,998,446 | 0 |
| `0x9fdce129c4ff269e4d390309310f4c8a581044fb` |  | $0 | $5,324,620 | 0 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $3,262,635 | $0 | 0 |
| `0x19157d43d5f8d6b6c5082be53f05fb35f390a3dd` |  | $2,145,726 | $0 | 100 |
| `0xcbe9422621a944654dbae1d5cb7a2e5382605488` |  | $0 | $1,876,514 | 0 |
| `0x4c8ad72f93c7bd2131701f3790e6d06cc56c651f` |  | $0 | $989,744 | 0 |
| `0x31f360eba8949536e8af9938ccf0128aaf336b46` |  | $0 | $909,764 | 0 |
| `0xcf48d66c36f599a1614bd2f9c8a7b2b7717da52a` |  | $0 | $898,767 | 0 |
| `0xc967469c4cb13d8b041d68db0a8691dfe959e670` |  | $0 | $324,916 | 45 |
| `0x35f09eb80e6625486b70699264352affc86574b5` | Safe under the same owners | $105,143 | $200,948 | 100 |
| `0xef1907a4a878e5fcd73eed894bfccbb718fa27a8` |  | $302,684 | $0 | 0 |
| `0xd922f42aea278150c2645ee1c8b75c2b76349646` |  | $0 | $137,494 | 0 |
| `0xcf88e2c07166de0d99a64e9abbdadee15ce4ee8a` |  | $128,126 | $0 | 100 |
| `0xc7718591758491b16d9ab10644ab72610dcf4863` |  | $0 | $118,451 | 23 |
| `0x0519ba35ae9ce8a987bba57f1b7d22fcfd8b7fa8` |  | $110,952 | $0 | 0 |
| `0x7d101706dc725fd24b8fc2ee8f33d380ae108a70` |  | $0 | $59,984 | 0 |
| `0x7cbad72a3eb1005f781316de63622729d0b2869d` |  | $0 | $59,984 | 0 |
| `0xb6d7a6cb0cf2164ea3cfecc40c5ed7b9bb08c8ed` |  | $0 | $39,990 | 0 |
| `0x1cfacbe1fc7d3153b7498b0aa3de9ccda7bf3360` | owner | $0 | $29,992 | 0 |
| `0x15e7328bda5688d74c74b0c5ac3e35155982a6f1` |  | $0 | $29,992 | 0 |
| `0x8c81d81084b4f794222dda0583d97e5707b79d4c` |  | $0 | $29,992 | 0 |
| `0xf4ff9c05dcacfef26596960b80c92661bc8f3b1d` |  | $0 | $21,994 | 0 |
| `0x1bc15d6313cc6fdc626d6a6c84d0c1b59c1a730b` |  | $0 | $18,824 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $18,052 | $0 | 100 |
| `0x39ccd5427f3bca78d792cbb2760f402f27a28f7b` |  | $0 | $14,846 | 0 |
| `0x98e1cf3588b0ccd4be6c2a70a63013f7de3dd001` |  | $0 | $5,412 | 45 |

Of $76,329,626 that the owners' side paid in, $21,306,390 had reached the payer from other accounts within 50,400 blocks before: `0x7391375e8b8cbbe1e03a7ec1b3ee65961b38a2a6` $14,086,176, `0x0b8a49d816cc709b6eadb09498030ae3416b66dc` $1,996,889, `0xf69282a7e7ba5428f92f610e7afa1c0cedc4e483` $1,748,850, `0xe0e255fd5281bec3bb8fa1569a20097d9064e445` $1,437,360, `0x8a25d8c9fa8c7a726137f2d618d85cbc2c083f7a` $578,630, `0x0cfe5c777a7438c9dd8add53ed671cec7a5faee5` $451,467. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0xd26f44b62514419d11b1884002e19a0d6d461684` to `0x653bace3f1bde9f8fdc5b5d482491e111fda3b24` (21 of its 21 runs); `0x75b345aaaf2ea21f89a554900e63b4905277bb1a` to `0x8a25d8c9fa8c7a726137f2d618d85cbc2c083f78` (7 of its 19 runs); `0x734ced4f263d27ee32c309bcf924a48cbed7f10f` to `0x1cfacbe1fc7d3153b7498b0aa3de9ccda7bf3360` (1 of its 18 runs); `0x44678ce16ed34993149249b6bff220eaba7bafa4` to `0x1cfacbe1fc7d3153b7498b0aa3de9ccda7bf3360` (17 of its 18 runs); `0x7c7421d999c11b3c8487b51e6325330e2b16d34a` to `0xe13396564a99a62675a1c60ff8f552792ee0a1a1` (8 of its 20 runs).

Not the owners', by the first count: `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $3,262,635, `0x19157d43d5f8d6b6c5082be53f05fb35f390a3dd` $2,145,726, `0xef1907a4a878e5fcd73eed894bfccbb718fa27a8` $302,684, `0xcf88e2c07166de0d99a64e9abbdadee15ce4ee8a` $128,126, `0x0519ba35ae9ce8a987bba57f1b7d22fcfd8b7fa8` $110,952, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $18,052.

## 0x397470b98b536323cdecf42f68ec5689a022acf3

Holds $4,253,129 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xa1b4d0d41592c79357b0faed65db1ce58147bc47.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xad000f8f23b9ec2957e44cb5d6ea03925441d42c` |  | $4,760,506 | $0 | 0 |
| `0xcad8ec0831896be8481d766212a06ff581466f3f` |  | $0 | $1,269,579 | 0 |
| `0x2e3fc1eed2e3391e491378a0b7ef068c288c9c16` |  | $345,713 | $0 | 0 |
| `0x41d6731f2ffe4d06d8c303a78fb0d5975c859839` |  | $246,318 | $0 | 0 |
| `0x66673c004c443f7a8f67c291151409ef89edf308` |  | $170,170 | $0 | 0 |

Not the owners', by the first count: `0xad000f8f23b9ec2957e44cb5d6ea03925441d42c` $4,760,506, `0x2e3fc1eed2e3391e491378a0b7ef068c288c9c16` $345,713, `0x41d6731f2ffe4d06d8c303a78fb0d5975c859839` $246,318, `0x66673c004c443f7a8f67c291151409ef89edf308` $170,170.

## 0x1c7041d8dbe7a4e036af52000669286647b5d70d

Holds $4,298,805 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xdf6750ecdb74c0cc548d6536f4ec5d67e0376ed3.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,790,535 | $3,504,092 | 16165 |
| `0xde7f6ac01a66cd3c11dbed065b914ecaede9c80d` |  | $5,008,702 | $0 | 0 |
| `0x96a6d2aa93719df9045e8e81a13ff25ee4e5935d` | owner | $4,999 | $0 | 0 |
| `0x2585d85cf16aa2f2e9541c574b9b9aecef3208c3` | owner | $0 | $1,339 | 0 |

Not the owners', by the first count: `0xde7f6ac01a66cd3c11dbed065b914ecaede9c80d` $5,008,702.

## 0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8

Holds $3,109,636 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $9,546,478 | $9,546,478 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $8,998,668 | $0 | 0 |
| `0xd0a61f2963622e992e6534bde4d52fd0a89f39e0` |  | $0 | $8,986,771 | 3693 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $4,609,248 | $0 | 0 |
| `0x28815eed01f7f0605588534a0da2339d9910ef57` |  | $0 | $1,499,511 | 0 |
| `0x6f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99` | owner | $31 | $11,928 | 0 |

Not the owners', by the first count: `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $8,998,668.

## 0xa063470cf557b89e88a0b032ea9446923f13100d

Holds $3,939,425 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x42d27eea1ad6e22af6284f609847cb3cd56b9c64, 0xe7dea1306d9f829ba469d1904c50903b46ebd02e, 0x4d494c5f61b60752d3a10062276a0efc22596151, 0x6471202a951a2a58f450ccb092597338b7aac171, 0x7cb07fe039a92b3d784f284d919503a381bec54f.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xdbefb887662ca19cd485381f3386fe5f8537b910` |  | $1 | $9,997,410 | 0 |
| `0xe6b0e1fce4220582200a0b989b0b3fa2ceb78fe2` | Safe under the same owners | $9,997,410 | $0 | 100 |
| `0xdbf5e9c5206d0db70a90108bf936da60221dc080` |  | $4,016,399 | $0 | 0 |
| `0xd22d93fe3341b7f5837ce83b57169c10f06ff0e0` |  | $0 | $76,974 | 0 |

Gave an owner most of its ETH: `0xa902a27a7631d502e3ec17fc5d4c3e0861752c94` to `0xe7dea1306d9f829ba469d1904c50903b46ebd02e` (1 of its 1 runs); `0x38de2e18576e5d1aced0ce122996de2e9b9fe737` to `0x4d494c5f61b60752d3a10062276a0efc22596151` (3 of its 3 runs).

Not the owners', by the first count: `0xe6b0e1fce4220582200a0b989b0b3fa2ceb78fe2` $9,997,410, `0xdbf5e9c5206d0db70a90108bf936da60221dc080` $4,016,399.

