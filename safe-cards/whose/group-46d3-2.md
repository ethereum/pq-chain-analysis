# Who paid into these Safes, and the owners' share of what they hold today

Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `../beea/who.py` and `../46d3/strict.py`, drivers for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and a plain account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an owner took out and paid in again keeps its outsiders' part. A Safe under the same owners that paid in doesn't count as theirs, because where its money came from isn't read. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x47ca539b3f546078d97bd851130741c6bf370100

Holds $7,678,026 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $7,678,026 | $7,697,584 | 16165 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $7,697,584 | 3124 |
| `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` |  | $7,697,430 | $0 | 0 |

Gave an owner most of its ETH: `0x1a04f4a7b7d5b1018c525bb93305f4fc696f70f3` to `0xb6e9a4775b261168ba0895130dfc84afec0a9958` (2 of its 2 runs).

Not the owners', by the first count: `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` $7,697,430.

## 0xf2dc1f50951f9b34674da3bb101eb48cce6be213

Holds $7,596,521 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xddad5176fd393eddfc8b0f0c9595ed4cf051aa04.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xbef66f6972a20420da5fe1b4c29d4c17a0ab6bd0` |  | $7,481,422 | $0 | 100 |
| `0x4da27a545c0c5b758a6ba100e3a049001de870f5` |  | $7,444,691 | $0 | 2309 |
| `0x0000000000000000000000000000000000000000` |  | $0 | $7,396,684 | 0 |
| `0x25f2226b597e8f9514b3f68f00f494cf4f286491` |  | $67,191 | $0 | 2309 |

Gave an owner most of its ETH: `0x6a4db4b375592a1fa59af7579d8aba8a46513402` to `0xddad5176fd393eddfc8b0f0c9595ed4cf051aa04` (3 of its 3 runs).

Not the owners', by the first count: `0xbef66f6972a20420da5fe1b4c29d4c17a0ab6bd0` $7,481,422.

## 0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6

Holds $10,684,034 in priced tokens. Owners' share: 36.6%, 34.3%, 36.6%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd901a220cc48a9d92f69006ab762d7be587d617c` |  | $7,244,521 | $6,784,216 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $6,385,249 | $526,607 | 0 |
| `0xf0f51f50565c1a4ea9889ba9dfd2afa4defb6d9f` | owner | $5,010,190 | $769,897 | 0 |
| `0xb4c05cef19f3ae88f54f1a7c12b1da7b67562e5b` |  | $5,242,778 | $0 | 0 |
| `0xa2ae6a330db885a935de1c6e52e9a1691c42e6ea` |  | $0 | $3,734,793 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $3,078,972 | 1035 |
| `0xdd3f50f8a6cafbe9b31a427582963f465e745af8` |  | $0 | $3,078,972 | 12350 |
| `0xa47445f9170c17b64dee893463563fd3ee2b7fa9` |  | $2,002,802 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $542,482 | $0 | 0 |
| `0x27d64dd9172e4b59a444817d30f7af8228f174cc` |  | $528,688 | $0 | 2091 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $493,172 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $410,530 | $0 | 0 |
| `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` |  | $272,862 | $0 | 0 |

Of $5,010,190 that the owners' side paid in, $39,544 had reached the payer from other accounts within 50,400 blocks before: `0x99f5acc8ec2da2bc0771c32814eff52b712de1e5` $14,677, `0x6e9455d109202b426169f0d8f01a3332dae160f3` $14,296, `0x27b5739e22ad9033bcbf192059122d163b60349d` $5,510, `0x25f2226b597e8f9514b3f68f00f494cf4f286491` $5,061. That part counts as theirs in the shares above.

Not the owners', by the first count: `0xb4c05cef19f3ae88f54f1a7c12b1da7b67562e5b` $5,242,778, `0xa47445f9170c17b64dee893463563fd3ee2b7fa9` $2,002,802, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $542,482, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $493,172, `0xd901a220cc48a9d92f69006ab762d7be587d617c` $460,305, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $410,530, `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` $272,862.

## 0x3b71fcac696fdd24118e0cdb570b3018733bd3b7

Holds $7,359,031 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0f0694b1c85a20de3b38a91f16ff73115be4f25c` |  | $7,096,020 | $0 | 100 |
| `0x0ef6aeb825dc4c9983d551f8afefaae9d79165c6` |  | $5,975,416 | $0 | 0 |
| `0xfe98f85eafe3c7bf23af3a7b406adcc1db43e36b` |  | $0 | $5,975,416 | 0 |
| `0x1946af03e3136709b085807c0c95a5f552a9010a` |  | $1,215,251 | $0 | 0 |
| `0x5f0ea2b991f90fa56e8dfe2029abc4e5646c451a` |  | $0 | $999,010 | 0 |
| `0x20d6318aac0a9ed4a0b51ab1f4122e727d16a060` |  | $0 | $899,438 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $839,938 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $81,121 | $0 | 0 |
| `0x6cc5f688a315f3dc28a7781717a9a798a59fda7b` |  | $20,176 | $0 | 0 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $4,676 | $0 | 0 |

Gave an owner most of its ETH: `0xab097a9e4e1fd28ca7a2d322d7debbcedefa1180` to `0xc5d4c8cd3a580524a547621af49888f7f64e957d` (3 of its 3 runs); `0x2d25e27e4b1b22b745d286ce484134041cdc1a60` to `0x52bd88938331affb4a4eb7982e19709f2b0466ce` (1 of its 1 runs); `0x698b3e6db046746423767176a73b603760860546` to `0xfe4407ffa59bf490b913d186e0bcf8dff380e075` (1 of its 1 runs).

Not the owners', by the first count: `0x0f0694b1c85a20de3b38a91f16ff73115be4f25c` $7,096,020, `0x0ef6aeb825dc4c9983d551f8afefaae9d79165c6` $5,975,416, `0x1946af03e3136709b085807c0c95a5f552a9010a` $1,215,251, `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $839,938, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $81,121, `0x6cc5f688a315f3dc28a7781717a9a798a59fda7b` $20,176, `0x0d0707963952f2fba59dd06f2b425ace40b492fe` $4,676.

## 0x6a602e3e08ba43c57bd76f778da941835fc71ee1

Holds $7,331,281 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0ccecd65445e3947f004b24d32a9696310dfe13e` |  | $6,754,037 | $0 | 23 |
| `0x9b64588c046123c216e512e5f747a8cf2e0bad18` |  | $599,406 | $0 | 0 |
| `0x9e3fc231d2673f671e0488e4742b19f0ff9e63e4` |  | $0 | $51,976 | 0 |
| `0x07964f135f276412b3182a3b2407b8dd45000000` |  | $0 | $42,010 | 24122 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $41,863 | $0 | 0 |
| `0x79e91e89786d1d91fa5d4122e045cde92d85232f` |  | $29,971 | $10 | 23 |

Gave an owner most of its ETH: `0xbd80325e2e7d8997585b453f666056e5c49523f6` to `0xffa0cdd1bf49709fe5bca96543f340e35ae2c790` (11 of its 11 runs).

Not the owners', by the first count: `0x0ccecd65445e3947f004b24d32a9696310dfe13e` $6,754,037, `0x9b64588c046123c216e512e5f747a8cf2e0bad18` $599,406, `0x79e91e89786d1d91fa5d4122e045cde92d85232f` $29,961.

## 0x3d48c39ceaebec8470cd8a6718071c94a16336f6

Holds $9,936,082 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $15,995,854 | $0 | 0 |
| `0x18e5cd7a167e7d300f5a0c5c6138b5c9ffde0faf` |  | $2,965,308 | $4,998,705 | 100 |
| `0x94681b794510a1ebb22c6cf720bfc1b2dd69a5d3` |  | $10 | $3,999,239 | 0 |
| `0x0000000000000000000000000000000000000000` |  | $3,999,229 | $0 | 0 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $3,998,964 | 2972 |
| `0x585d81088d702cfceafe776c6f6a856333b02dcc` |  | $0 | $27,912 | 0 |

Gave an owner most of its ETH: `0xb1359e766f3a50ca95e586b33feeada6a94a6d44` to `0xb206f522a63555edb1586c812e4c11ef3170b9dc` (2 of its 2 runs); `0x21ef91b4aa4722b04debb560955f7a5a3f51402d` to `0xdc89ae71eda913a09de205d2d6f5b4d81dc26f56` (2 of its 7 runs); `0xf5ade73d80a7385838535c2e5cb5bba79d3984dd` to `0xdc89ae71eda913a09de205d2d6f5b4d81dc26f56` (1 of its 7 runs); `0x6d6092df8f8d88073f9f42828eed701bd8dffd4a` to `0xdc89ae71eda913a09de205d2d6f5b4d81dc26f56` (4 of its 7 runs).

Not the owners', by the first count: `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $15,995,854.

## 0xe705b1d26b85c9f9f91a3690079d336295f14f08

Holds $10,980,516 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $66,593,548 | $69,724,590 | 0 |
| `0x36c4bd54d54dd898c242f5f634f5d0cef3be2a8a` |  | $40,258,029 | $23,371,300 | 0 |
| `0xa700b4eb416be35b2911fd5dee80678ff64ff6c9` |  | $21,166,986 | $30,616,210 | 2400 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $9,751,638 | $7,121,164 | 16165 |
| `0xf5fb27b912d987b5b6e02a1b1be0c1f0740e2c6f` |  | $16,563,473 | $0 | 0 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $7,283,077 | $7,061,327 | 2400 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $8,616,813 | $5,234,244 | 2400 |
| `0x4da27a545c0c5b758a6ba100e3a049001de870f5` |  | $5,208,047 | $8,466,607 | 2309 |
| `0xa1116930326d21fb917d5a27f1e9943a9595fb47` |  | $11,564,713 | $0 | 2309 |
| `0xbdfa7b7893081b35fb54027489e2bc7a38275129` |  | $5,371,027 | $5,369,545 | 2400 |
| `0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee` |  | $5,224,897 | $5,029,661 | 845 |
| `0x308861a430be4cce5502d0a12724771fc6daf216` |  | $5,257,831 | $4,995,632 | 845 |
| `0x8036e34df1af66891f9e4067fa19b607a4b8c78d` | owner | $234,659 | $9,774,058 | 0 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $4,515,484 | $4,493,962 | 2497 |
| `0x00907f9921424583e7ffbfedf84f92b7b2be4977` |  | $0 | $6,347,970 | 2400 |
| `0xdef171fe48cf0115b1d80b88dc8eab59176fee57` |  | $3,017,375 | $2,764,900 | 9978 |
| `0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d` |  | $2,841,241 | $2,777,313 | 2161 |
| `0x7d5706f6ef3f89b3951e23e557cdfbc3239d4e2c` |  | $0 | $5,258,895 | 845 |
| `0xecd4bd3121f9fd604ffac631bf6d41ec12f1fafb` |  | $0 | $4,650,439 | 5488 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $4,463,920 | $0 | 6492 |
| `0xc4f1cdd4f9cd3073e875fcc4ffea3b9187e300ca` |  | $0 | $3,963,595 | 45 |
| `0xad6eaa735d9df3d7696fd03984379dae02ed8862` |  | $3,468,294 | $0 | 0 |
| `0xe4e9278aed2482248979768a71ca4bfd0c999988` | Safe under the same owners | $1,600,472 | $1,499,063 | 100 |
| `0x25f2226b597e8f9514b3f68f00f494cf4f286491` |  | $2,115,899 | $0 | 2309 |
| `0x35bb522b102326ea3f1141661df4626c87000e3e` |  | $0 | $1,752,035 | 9470 |
| `0xfb10784b82ab85d29495cb6b3bd0935414d0806a` |  | $0 | $1,736,749 | 0 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $453,686 | $899,976 | 5428 |
| `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` |  | $796,745 | $0 | 231 |
| `0x54b8c65f0635fd91c8729dd3269c630d9aed54e5` |  | $793,114 | $0 | 45 |
| `0x1f475e3e97e4c5ac3ea034a7be1217771c97f98c` |  | $0 | $529,073 | 0 |

Gave an owner most of its ETH: `0x8502720d3ddcc86af2e4005dff87ca5fee490533` to `0xd29d66ead398e148a86bf2d5a9d26f4fedaeaecb` (7 of its 7 runs); `0x6632e4a01cb96bff9cf37f613f06146be79b90bf` to `0x8502720d3ddcc86af2e4005dff87ca5fee490533` (24 of its 238 runs).

Not the owners', by the first count: `0x36c4bd54d54dd898c242f5f634f5d0cef3be2a8a` $17,408,119, `0xf5fb27b912d987b5b6e02a1b1be0c1f0740e2c6f` $16,563,473, `0xad6eaa735d9df3d7696fd03984379dae02ed8862` $3,468,294, `0x25f2226b597e8f9514b3f68f00f494cf4f286491` $2,204,880, `0x308861a430be4cce5502d0a12724771fc6daf216` $1,372,599, `0x54b8c65f0635fd91c8729dd3269c630d9aed54e5` $793,114, `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` $480,434, `0xe4e9278aed2482248979768a71ca4bfd0c999988` $101,410.

## 0x92048fcf4105d807da6c8e29ba635c634523bef1

Holds $6,772,457 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x11a9230b22858c177c2ab3b69cd738315d71803c` |  | $0 | $45,000,555 | 0 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $20,645,308 | $0 | 0 |
| `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` |  | $15,503,408 | $0 | 0 |
| `0x80e75cbdfa6bd71abaf6c42e3120493067663903` |  | $0 | $14,430,775 | 45 |
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $6,465,711 | $0 | 209 |
| `0x7f8291d4140b3d0f930d14c353d4aa0b34e5e1a8` |  | $6,277,186 | $0 | 0 |
| `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` |  | $4,706,863 | $0 | 0 |
| `0x05ff6964d21e5dae3b1010d5ae0465b3c450f381` |  | $3,545,980 | $0 | 0 |
| `0x72aa4528d3b7299f1b4655e443f3967922573070` |  | $2,970,796 | $0 | 0 |
| `0x474890e515dd128e8fec61585f3e63c9ec23b3d4` |  | $2,619,490 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $2,431,108 | $0 | 0 |
| `0x4524a611f18c429d7515f4df7c638989c89d09ab` |  | $0 | $2,021,568 | 45 |
| `0xaa8ba7d4611437141192e7ceced531bc0a133efb` |  | $1,757,648 | $0 | 0 |
| `0xa2e3a4f54e773aff27e5bb2bfa93fb4888efd17c` |  | $0 | $1,526,159 | 0 |
| `0xe718f5fa4cc46f496c5fff629c94c20aa7513cbb` |  | $1,099,705 | $0 | 0 |
| `0x4666343c8b562f5c850b4ae56715b3955ea9aaf8` | owner | $978,990 | $10 | 0 |
| `0x9b0b97efce7516f8953102ac466e352575b49056` |  | $0 | $815,236 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $722,754 | $0 | 0 |
| `0x92974846fd9dfdebf9b039a78b95eb4693dbe039` |  | $0 | $630,456 | 0 |
| `0xd219d3b7b392efef42a40f0441f9dae44fa46577` |  | $0 | $503,120 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $493,072 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $456,107 | $0 | 0 |
| `0x81889e3f604eaeb96ed14d412c19432dcf8e2bdc` |  | $359,499 | $0 | 0 |
| `0x2902b404c1f28db22748059f8ba473e595ce1511` |  | $0 | $232,462 | 0 |
| `0x83c41363cbee0081dab75cb841fa24f3db46627e` |  | $214,444 | $0 | 0 |
| `0x257ee855ba246881d2293050e2ffdd7aca881685` | owner | $179,768 | $0 | 0 |
| `0xd3c755a231a88732bb0dfb8af5757a36b417a1d8` |  | $158,532 | $0 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $141,118 | $0 | 0 |
| `0x1dbef87da31986391e9d16ab9f1793ab0c9a6276` | owner side | $131,485 | $0 | 0 |
| `0x1f002d522485fbc9b363dcbe3e9858cfdfb0bc69` |  | $0 | $123,814 | 0 |

Gave an owner most of its ETH: `0x257ee855ba246881d2293050e2ffdd7aca881685` to `0x2cccfb7d50595fbfd16687eec8849873cb647333` (15 of its 15 runs); `0x6e27464f3f3df10048622c1430072f0cb500d473` to `0x4666343c8b562f5c850b4ae56715b3955ea9aaf8` (16 of its 32 runs); `0x4666343c8b562f5c850b4ae56715b3955ea9aaf8` to `0xc11d92e48e0850ecb2c36abf0c483d491a94422e` (1 of its 1 runs); `0x1dbef87da31986391e9d16ab9f1793ab0c9a6276` to `0x257ee855ba246881d2293050e2ffdd7aca881685` (9 of its 14 runs).

Not the owners', by the first count: `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` $20,645,308, `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` $15,503,408, `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $6,465,711, `0x7f8291d4140b3d0f930d14c353d4aa0b34e5e1a8` $6,277,186, `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` $4,706,863, `0x05ff6964d21e5dae3b1010d5ae0465b3c450f381` $3,545,980, `0x72aa4528d3b7299f1b4655e443f3967922573070` $2,970,796, `0x474890e515dd128e8fec61585f3e63c9ec23b3d4` $2,619,490.

## 0xa7eea194794d1bee1067c8fa7d8dbc8ca94a907a

Holds $6,712,938 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x681bb69058278e610fc50d74d8c3a7b699e44832` |  | $0 | $32,879,135 | 0 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $24,993,524 | $0 | 0 |
| `0x7915f9373ae32d1fcaf0cdf17a532a3d8046d759` |  | $24,975,250 | $0 | 0 |
| `0xab28a7c9dabfd3f03f1d0f516105f12f59ef00d1` |  | $0 | $8,997,679 | 0 |
| `0x1491546bac8be23060a395e0c246d013521997e6` |  | $0 | $5,394,666 | 0 |
| `0xf9ce7198ebfe65ab83f4dcc87e9568d26fced832` |  | $0 | $2,697,327 | 0 |
| `0x70167b76543c4a12b49b2f2b70cbf04d99345786` |  | $2,445,014 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $1,925,623 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $1,288,271 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $1,112,600 | $0 | 0 |
| `0xbb0ce63c52627f1ea339743b70cb065ac5f1e2df` |  | $38 | $58,558 | 0 |

Gave an owner most of its ETH: `0x31bb95d20874ac902483cdbcb008c2de30e18b62` to `0x1da82d58276cd23d3fe7b74ff7ee423c9e73d963` (4 of its 4 runs); `0x3a096452e9a69dea1230cb5c2a3c251f2af7944b` to `0x42729b47c2c208d1e2ecd5a8726d67babb0d5d92` (15 of its 15 runs).

Not the owners', by the first count: `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $24,993,524, `0x7915f9373ae32d1fcaf0cdf17a532a3d8046d759` $24,975,250, `0x70167b76543c4a12b49b2f2b70cbf04d99345786` $2,445,014, `0x28c6c06298d514db089934071355e5743bf21d60` $1,925,623, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $1,288,271, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $1,112,600.

## 0x25a84cc1014062463a829fbc2b0848798bf5e378

Holds $6,598,871 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xf75a212a5d5c3e208b9694bc854dea7a942908ec, 0xb64bad5e60320a946b76c05ea07aff1552b4d27a, 0xe702217fe6c121344ae5431c9fab2a5faf3c5e04, 0x5f834c8f70baaeafad00662cd214245c9a1a9ef5, 0x1944127de8319073081712c69eba066b11276b87.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $12,813,439 | $11,742,870 | 16165 |
| `0x684ab039b51d1f0d1711e8f643ce12bab3234a9f` |  | $3,855,331 | $3,746,400 | 132 |
| `0xde21f729137c5af1b01d73af1dc21effa2b8a0d6` | Safe under the same owners | $6,542,826 | $0 | 100 |
| `0x39dd8968b472031ca74b1c68ee4dbf58d4982227` |  | $1,813,844 | $1,762,403 | 132 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $1,770,419 | 3124 |
| `0x22090b3118a894e3edaf43c820587d472a0b75b1` | owner side | $0 | $999,941 | 100 |
| `0x75e85ed2faac15c687885e8c4ba630c67cc50775` |  | $0 | $174,955 | 100 |

Gave an owner most of its ETH: `0x2a2c322ea6f16b3f179370a1e803d68c138c5192` to `0x0edeea07fb4e700a2a502fdb43414bde3c75f8ee` (8 of its 8 runs); `0x0615acc2ce62296e9383fe35e131a4542828d70a` to `0xf75a212a5d5c3e208b9694bc854dea7a942908ec` (1 of its 2 runs); `0x0186a2f408daff779feb8b5e6901a0a79f4f7d86` to `0xb64bad5e60320a946b76c05ea07aff1552b4d27a` (8 of its 8 runs).

Not the owners', by the first count: `0xde21f729137c5af1b01d73af1dc21effa2b8a0d6` $6,542,826, `0x684ab039b51d1f0d1711e8f643ce12bab3234a9f` $108,932, `0x39dd8968b472031ca74b1c68ee4dbf58d4982227` $51,441.

## 0xdc811fc8eac4c32041c4cd5eacfb44d80b8a1a46

Holds $6,443,615 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x139fa2f6f739417d7715927b8e7b6492a7af1eb6` |  | $8,991,090 | $0 | 0 |
| `0x2acd7985e14fa8a685cabcad709e35be04baddb9` |  | $0 | $6,993,070 | 100 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $4,995,050 | $0 | 0 |
| `0x22ff2d8693d99fd6cf3f406a45cd003011c70c11` |  | $0 | $4,495,545 | 0 |
| `0xa528c25eba7f2d0e97f216ccdacdebfdd72a7304` |  | $3,996,040 | $0 | 0 |
| `0xa238d8a44c4b22b394c383f8f770e2ac27f51df7` |  | $0 | $1,098,911 | 100 |
| `0x9642b23ed1e01df1092b92641051881a322f5d4e` |  | $899,159 | $0 | 0 |
| `0x7eb87a95948348d6ec7231b52f61281e01d53941` |  | $899,109 | $0 | 0 |
| `0x5ca5a0751c418cc2847ddf74a71c909f61fdcad1` |  | $0 | $749,267 | 0 |

Gave an owner most of its ETH: `0x0e332e1cc78b99c3c77fb58dc1e66e1ec03927fd` to `0xbe6e83e47503c1f3ea23888e83bb5a61997fbe6c` (2 of its 2 runs); `0xa9a785b232df21909f548d5e14ac7dc51288b1dc` to `0x40d82ca064b206b4232f384a1e9cb981b2694dfa` (5 of its 5 runs); `0x40d82ca064b206b4232f384a1e9cb981b2694dfa` to `0x3c7d1c85d580bda72f7ff5047ec84dd92f4b138e` (3 of its 3 runs).

Not the owners', by the first count: `0x139fa2f6f739417d7715927b8e7b6492a7af1eb6` $8,991,090, `0x18e296053cbdf986196903e889b7dca7a73882f6` $4,995,050, `0xa528c25eba7f2d0e97f216ccdacdebfdd72a7304` $3,996,040, `0x9642b23ed1e01df1092b92641051881a322f5d4e` $899,159, `0x7eb87a95948348d6ec7231b52f61281e01d53941` $899,109.

## 0x1026534b85be22450044ccd04985e11cb5f2ec29

Holds $6,404,084 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $6,404,482 | $6,400,822 | 16165 |
| `0x0650caf159c5a49f711e8169d4336ecb9b950275` |  | $6,399,286 | $5,992,527 | 5705 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $5,993,960 | $0 | 0 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $5,992,527 | 2972 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $5,992,129 | $0 | 0 |

Not the owners', by the first count: `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $5,993,960.

## 0x6c8760983867aea565a63962620710e890c1a754

Holds $6,391,698 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb48cfe40ab635f6875b570d391dff805cf3acc32` |  | $2,499,452 | $0 | 0 |
| `0xc82a1e12e74d8b38f2accc3710004d3b38c0c12a` |  | $999,741 | $0 | 0 |
| `0xa03400e098f4421b34a3a44a1b4e571419517687` |  | $949,153 | $0 | 0 |
| `0x1ab395ea1c1c67c77624d59563905c0ac73c20a2` |  | $0 | $756,691 | 0 |
| `0x0f84ab18cc983de81b5f3624a43307a4bb801e36` |  | $499,505 | $0 | 0 |
| `0xbf46e399f2d3e5e46a1f0db16ad65b8b6a8dfe25` |  | $349,910 | $0 | 0 |
| `0xfb4cb868727d9622258bf2b26a8cfc95f6742669` |  | $250,135 | $0 | 0 |
| `0x11e24f140e5112115fff9e5321a2dd6552f5e1c2` |  | $249,935 | $0 | 0 |
| `0x3e8734ec146c981e3ed1f6b582d447dde701d90c` |  | $249,935 | $0 | 0 |
| `0x34621f8b97c84aa04bbdfa598e7b6b9e349f5a70` |  | $249,935 | $0 | 0 |
| `0x5b929b843030e9a21c779761f06c33e6fe0c8d1a` |  | $249,762 | $0 | 0 |
| `0x8203a766ca329c1b40e7be6db4782ada1f0a8c75` |  | $249,760 | $0 | 0 |
| `0x674e1f4ad688e6238f8cecf5126034588fb8e755` |  | $199,702 | $0 | 0 |
| `0x7e5e324e36b3d1926423c61a7fafa2d54b02ba5c` |  | $0 | $123,468 | 100 |
| `0xb2e66325b22fe3be37ef2b14339cfdde21334fd5` |  | $99,974 | $0 | 0 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $49,987 | $0 | 0 |
| `0xae2d4617c862309a3d75a0ffb358c7a5009c673f` |  | $49,987 | $0 | 0 |
| `0xaa7577a7a27aa7fcf6d0ec481b87df3ad0f6a88e` |  | $49,987 | $0 | 0 |
| `0x2b26da567c2a8c220daf91be8e37a429d33aef0b` |  | $24,994 | $0 | 0 |

Not the owners', by the first count: `0xb48cfe40ab635f6875b570d391dff805cf3acc32` $2,499,452, `0xc82a1e12e74d8b38f2accc3710004d3b38c0c12a` $999,741, `0xa03400e098f4421b34a3a44a1b4e571419517687` $949,153, `0x0f84ab18cc983de81b5f3624a43307a4bb801e36` $499,505, `0xbf46e399f2d3e5e46a1f0db16ad65b8b6a8dfe25` $349,910, `0xfb4cb868727d9622258bf2b26a8cfc95f6742669` $250,135, `0x11e24f140e5112115fff9e5321a2dd6552f5e1c2` $249,935, `0x3e8734ec146c981e3ed1f6b582d447dde701d90c` $249,935.

## 0xc22d03be628dfb5a5115a37da3a452932740f641

Holds $6,283,679 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x3aef56cc3bf25be25a583196173e7f4ab1d2db8e.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $8,393,283 | $7,095,848 | 16165 |
| `0xb267bbd1c3b0ceafd7e240b192d56c94353b9cfc` | Safe under the same owners | $7,544,209 | $7,879,720 | 100 |
| `0x4cca47577a308a4d77ab03603221e13c77030cee` |  | $7,877,753 | $0 | 2172 |
| `0x0194512e77d798e4871973d9cb9d7ddfc0ffd801` |  | $0 | $7,832,904 | 5661 |
| `0x5730a6b389b5e7509e161b1e9385046a0b467c86` |  | $0 | $5,745,622 | 0 |
| `0xe6b1de575e7e610889ea21024834e120f92033a3` |  | $2,374,923 | $2,583,980 | 9746 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $1,294,065 | $2,849,503 | 5686 |
| `0xc0dfdb9e7a392c3dbbe7c6fbe8fbc1789c9fe05e` |  | $3,569,075 | $0 | 5567 |
| `0x399740157391a9f1bf4e9921a8834f9bc8f2678e` |  | $2,714,604 | $0 | 7648 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $2,678,893 | $0 | 0 |
| `0x4585fe77225b41b697c938b018e2ac67ac5a20c0` |  | $0 | $2,073,516 | 22142 |
| `0xe12e0f117d23a5ccc57f8935cd8c4e80cd91ff01` |  | $0 | $2,001,331 | 2675 |
| `0x00000000009e50a7ddb7a7b0e2ee6604fd120e49` |  | $1,548,102 | $0 | 16842 |
| `0xbeef02961503351625926ea9a11ae13b29f5c555` |  | $0 | $1,204,749 | 23 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $1,060,113 | $0 | 0 |
| `0x073197fa2656bdaf1ca018b7b333379683b1d8ad` |  | $501,544 | $545,693 | 22016 |
| `0x3451b6b219478037a1ac572706627fc2bda1e812` |  | $453,525 | $493,447 | 16600 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $705,375 | $0 | 0 |
| `0x362208b5c0364e9100003192fca06647d4db6ec7` | owner side | $0 | $677,210 | 0 |
| `0x31030682d76bf3856cbe6853828938a08880263f` |  | $0 | $629,331 | 16445 |
| `0xec4fb7e7c35c241e1138a2d8cfbb09f3ad1ccb22` |  | $0 | $396,242 | 130 |
| `0xdc8c831d1e90c00973466531c080d63b2ae38578` | owner | $0 | $384,871 | 0 |
| `0x1f2f10d1c40777ae1da742455c65828ff36df387` |  | $284,234 | $0 | 13835 |
| `0xf313b370d28760b98a2e935e56be92feb2c4ec04` |  | $114,921 | $125,037 | 16934 |
| `0x4a229c9a0d76fabee277b25f1b0e6c20bda6ec18` |  | $0 | $229,822 | 0 |
| `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` |  | $220,631 | $0 | 0 |
| `0x67c89126fb7e793a2fac54e0c4bd8baa53395767` |  | $214,890 | $0 | 0 |
| `0x989acb7e8888fb7ab877b6555de7312e376c6023` |  | $0 | $211,736 | 17352 |
| `0xa5d87aab3b1818ba74875db0e69ae91588de004f` |  | $0 | $195,002 | 1142 |
| `0x64545160d28fd0e309277c02d6d73b3923cc4bfa` |  | $182,078 | $0 | 24448 |

Gave an owner most of its ETH: `0x8b947f974618af6b3e63b7a942ef02d505ad8564` to `0x3ffa189598c5810e22806b4be9493ee4f2c73d02` (3 of its 10 runs); `0x362208b5c0364e9100003192fca06647d4db6ec7` to `0x3ffa189598c5810e22806b4be9493ee4f2c73d02` (7 of its 10 runs); `0x3aef56cc3bf25be25a583196173e7f4ab1d2db8e` to `0xc6bbd7804985ff5eb062e41ff5f0f2dea0798829` (4 of its 4 runs).

Not the owners', by the first count: `0x4cca47577a308a4d77ab03603221e13c77030cee` $7,877,753, `0xb267bbd1c3b0ceafd7e240b192d56c94353b9cfc` $7,544,209, `0x28c6c06298d514db089934071355e5743bf21d60` $2,678,893, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $1,060,113, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $705,375, `0x4976a4a02f38326660d17bf34b431dc6e2eb2327` $220,631, `0x67c89126fb7e793a2fac54e0c4bd8baa53395767` $214,890, `0x399740157391a9f1bf4e9921a8834f9bc8f2678e` $86,722.

## 0xd5a3879dc154bfb543dee4606a55521aaa6e1fc0

Holds $6,157,944 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa8da8e082f35c40029211b5b068b0b83462399ee` | owner | $6,157,944 | $0 | 0 |
| `0x0ef6aeb825dc4c9983d551f8afefaae9d79165c6` |  | $3,837,415 | $0 | 0 |
| `0x4a6c15c19833262c9a7349f1bff4f55d9cc5970c` |  | $0 | $3,837,415 | 0 |

Gave an owner most of its ETH: `0x2d25e27e4b1b22b745d286ce484134041cdc1a60` to `0x52bd88938331affb4a4eb7982e19709f2b0466ce` (2 of its 2 runs).

Not the owners', by the first count: `0x0ef6aeb825dc4c9983d551f8afefaae9d79165c6` $3,837,415.

## 0x2d5d8fe158df39aa57acc22959bc3f51dd8fc2e4

Holds $6,070,034 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1527c947fdad2b742f49e7b07ec240126a2f930a` |  | $0 | $3,352,898 | 0 |
| `0xb772fd70ea293335e5095597083e7da79e22ada7` |  | $3,349,680 | $0 | 0 |
| `0xc6fe7b7fbc7ef114284896a6631251cf54a8c304` |  | $1,820,682 | $0 | 0 |
| `0x690c3eebf6ee237f00fc96f9766282f096c191cc` |  | $1,150,125 | $0 | 0 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $925,658 | $0 | 209 |
| `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` |  | $921,959 | $0 | 0 |
| `0x6781b0098e3238caeede00647c9b69dd98a86a83` |  | $751,928 | $0 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $499,879 | $0 | 209 |
| `0x037741ef196087b26abfb173b64d05df23fadc72` |  | $3,051 | $0 | 0 |

Gave an owner most of its ETH: `0x80bf1a33c2a57ea4b26fcb8ce6553efcffbdfce8` to `0x3b2c0d5cb335f6a930501d77c03dd5b7904e84f2` (1 of its 1 runs); `0x1b92f4d7bb275deda668e45dbad79677a844bfff` to `0xdf19b401b90b01b58d3cf4163b6bf8e44a564ad3` (2 of its 2 runs).

Not the owners', by the first count: `0xb772fd70ea293335e5095597083e7da79e22ada7` $3,349,680, `0xc6fe7b7fbc7ef114284896a6631251cf54a8c304` $1,820,682, `0x690c3eebf6ee237f00fc96f9766282f096c191cc` $1,150,125, `0xce43851485f437005ef3c1821e250c4d3c53b946` $925,658, `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` $921,959, `0x6781b0098e3238caeede00647c9b69dd98a86a83` $751,928, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $499,879, `0x037741ef196087b26abfb173b64d05df23fadc72` $3,051.

## 0x591508d9807eb7a878ec8f5607374c93ec0a29d9

Holds $5,779,513 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xeab35c9b7142366d0f3e5144323da924d73b6cc1` | Safe under the same owners | $6,466,972 | $35 | 100 |
| `0xfefaf9af86fa644d1e72fd12479226e0820c2be4` |  | $0 | $301,038 | 0 |
| `0x6a1b75ee00696454d3e3a503991c026a40e2c994` |  | $0 | $134,656 | 0 |
| `0x60a9bbb2f67844d27080cf4210bb1bf6cdb12962` |  | $0 | $115,906 | 0 |
| `0xb6726ba122dd81fe98cf38d18d9962eba2ff7298` |  | $0 | $47,546 | 0 |
| `0x567546b63c640a79b865cef70f28c6530e424005` |  | $0 | $39,764 | 0 |
| `0x4f1851689e39334741cdb209291f644f44e0f017` |  | $0 | $28,284 | 0 |
| `0x5199b1ef4d16ec6fdb5ff119b39c80e6d04405a1` |  | $0 | $18,961 | 0 |

Gave an owner most of its ETH: `0xeab35c9b7142366d0f3e5144323da924d73b6cc1` to `0xfe4f76cce2caadc9518741559870686e0c306795` (5 of its 11 runs); `0xc4236d04d006887133dc678fb8a2c46bd90160df` to `0xbae1b9741f68f9ad0921da825abc0006998bae0b` (1 of its 14 runs); `0xfe4f76cce2caadc9518741559870686e0c306795` to `0xbae1b9741f68f9ad0921da825abc0006998bae0b` (3 of its 14 runs).

Not the owners', by the first count: `0xeab35c9b7142366d0f3e5144323da924d73b6cc1` $6,466,937.

## 0x8b4334d4812c530574bd4f2763fcd22de94a969b

Holds $5,824,562 in priced tokens. Owners' share: 2.1%, 1.9%, 0.0%. Former owners: 0xbd445883d29a1631c8a69d1f26537f4f551d7763, 0xfda4c202f1e76aaf7be899b4a0f9b8bf796f5627, 0xeb27463deabc3d745ac79abcd83e2b1fae8823ba, 0x8257c2d989725b6be560eb3005ef3a579259b66f, 0xf98053ba410971d263b016d667c95fcfac65a5d1, 0x65dcd62932fef5af25ada91f0f24658e94e259c5, 0x5a3099296fa561b298b39efd87e69dcd99fde410.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa86e412109f77c45a3bc1c5870b880492fb86a14` |  | $8,648,054 | $79,736,065 | 2141 |
| `0x0000000000000000000000000000000000000000` |  | $55,522,693 | $28,704,520 | 0 |
| `0x0067a788075fb2dd5a632c1b8aee8f76d99e97cd` |  | $75,678,778 | $541,019 | 0 |
| `0xa79828df1850e8a3a3064576f380d90aecdd3359` |  | $22,112,308 | $44,384,476 | 5634 |
| `0xdcef968d416a41cdac0ed8702fac8128a64241a2` |  | $15,730,554 | $15,769,501 | 13709 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $16,698,227 | $9,453,451 | 16165 |
| `0x5d9ef8f1cfa952a4a383e10a447dd23c5ea20eb8` |  | $11,598,297 | $11,596,833 | 45 |
| `0x989aeb4d175e16225e39e87d0d97a3360524ad80` |  | $0 | $22,552,798 | 13397 |
| `0xf403c135812408bfbe8713b5a23a04b3d48aae31` |  | $22,371,575 | $0 | 14398 |
| `0x123cc4afa59160c6328c0152cf333343f510e5a3` |  | $11,271,270 | $9,511,608 | 0 |
| `0xc803737d3e12cc4034dde0b2457684322100ac38` |  | $18,830,100 | $0 | 17769 |
| `0x99a58482bd75cbab83b27ec03ca68ff489b5788f` |  | $7,703,704 | $7,705,692 | 18657 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $7,634,056 | $7,498,057 | 2400 |
| `0x29362e1de3536f475e98caea816af01b1359e582` |  | $0 | $11,794,484 | 0 |
| `0x030ba81f1c18d280636f32af80b9aad02cf0854e` |  | $4,510,694 | $4,510,694 | 1779 |
| `0x0d778258b4f31d397a4c50e3c6480a813d1b8a49` |  | $0 | $8,997,669 | 0 |
| `0x34d87400baf451b89cec7654151e6778a659d3c5` |  | $0 | $5,998,446 | 0 |
| `0xcc9a0b7c43dc2a5f023bb9b738e45b0ef6b06e04` |  | $1,714,987 | $3,423,549 | 5284 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $3,520,300 | 1035 |
| `0xc45e939ca8c43822a2a233404ecf420712084c30` |  | $0 | $3,386,869 | 10882 |
| `0x22f9dcf4647084d6c31b2765f6910cd85c178c18` |  | $1,689,472 | $1,560,512 | 3435 |
| `0xbdae14b3f8068ffd925505af6261988327800bc6` |  | $0 | $2,999,223 | 0 |
| `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` |  | $2,451,890 | $0 | 0 |
| `0xa7569a44f348d3d70d8ad5889e50f78e33d80d35` |  | $2,398,115 | $0 | 2007 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $2,009,479 | 17575 |
| `0x9e0bce7ec474b481492610eb9dd5d69eb03718d5` | owner side | $820,137 | $1,181,688 | 0 |
| `0xb63cac384247597756545b500253ff8e607a8020` |  | $1,335,855 | $530,708 | 11254 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $435,819 | $1,373,310 | 3124 |
| `0x6d21266dfcf5541bee9f67c4837aaa72b3bf9303` |  | $1,669,896 | $0 | 0 |
| `0x46aa23c3160a252522c9b2bb40e83167741bff67` |  | $0 | $1,621,553 | 0 |

Gave an owner most of its ETH: `0x804986f81826034f7753484b936a634c706f1adf` to `0x4dbbdbd5a047200ea98546ce3531c0f7e4e4dcb2` (3 of its 3 runs); `0x9e0bce7ec474b481492610eb9dd5d69eb03718d5` to `0x460eab9041d85be2ab8512896c5df9a8932d5b50` (9 of its 9 runs); `0x003f35595dce3187b4fff2b5a2c4303f7158208a` to `0x106b86d14f7febef29436d14f9ef7ccc5a2c4699` (23 of its 39 runs); `0xaec19b0bd5ea526b01862a3d766337e32a0c829e` to `0x2d975be27dc534dca48d423c2e8a0d61f9b72b61` (5 of its 78 runs); `0xfda4c202f1e76aaf7be899b4a0f9b8bf796f5627` to `0x668193b5c71d22207e32e8b54d699c97c39dc9a8` (4 of its 4 runs).

Not the owners', by the first count: `0x0067a788075fb2dd5a632c1b8aee8f76d99e97cd` $75,183,219, `0xc803737d3e12cc4034dde0b2457684322100ac38` $18,830,100, `0x5d9ef8f1cfa952a4a383e10a447dd23c5ea20eb8` $11,600,943, `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` $2,451,890, `0x123cc4afa59160c6328c0152cf333343f510e5a3` $2,045,363, `0x6d21266dfcf5541bee9f67c4837aaa72b3bf9303` $1,669,896, `0xe78e8980be1cdbbb9d8fdc12c39d14398e9ef302` $1,499,611, `0xa5b7c5c73908187faabe77f7ac5bff2a557f6fa0` $1,499,611.

## 0xc3edb92471b27abd3673658c0496b2449768e939

Holds $5,485,738 in priced tokens. Owners' share: 0.1%, 0.1%, 0.1%. Former owners: 0x3f00e40824d69079d7cf64c2e138c81f867f4bd0.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $13,584,663 | $13,584,681 | 0 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $6,788,872 | $6,788,854 | 2400 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $6,676,060 | $6,640,331 | 6492 |
| `0x47176b2af9885dc6c4575d4efd63895f7aaa4790` |  | $5,201,262 | $5,201,262 | 177 |
| `0xfe08d40eee53d64936d3128838867c867602665c` |  | $5,201,262 | $5,201,262 | 177 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $3,374,235 | $3,400,904 | 16165 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $1,999,482 | $2,016,099 | 2400 |
| `0xf79bb3c50bb6ca236fb56aadfae2e5ad6f3cb807` |  | $2,187,109 | $0 | 0 |
| `0x3f00e40824d69079d7cf64c2e138c81f867f4bd0` | former owner | $2,150,633 | $0 | 0 |
| `0xf908ccbf1e1b30aea58043e44ade5db6c3f2e3ed` |  | $497,611 | $0 | 0 |
| `0x4a18a547bbbf9a24c8dae39dd12151469acd02c1` |  | $436,356 | $0 | 0 |

Of $2,150,633 that the owners' side paid in, $2,142,320 had reached the payer from other accounts within 50,400 blocks before: `0x47176b2af9885dc6c4575d4efd63895f7aaa4790` $2,142,320. That part counts as theirs in the shares above.

Gave an owner most of its ETH: `0x3f00e40824d69079d7cf64c2e138c81f867f4bd0` to `0xfe6c5bb1a105459b5e22d1020de689812a45839d` (24 of its 24 runs); `0x3697411e99a70a83e9bdc93164e8a6ab3c1c5e3e` to `0x3f00e40824d69079d7cf64c2e138c81f867f4bd0` (3 of its 3 runs).

Not the owners', by the first count: `0xf79bb3c50bb6ca236fb56aadfae2e5ad6f3cb807` $2,187,109, `0xf908ccbf1e1b30aea58043e44ade5db6c3f2e3ed` $497,611, `0x4a18a547bbbf9a24c8dae39dd12151469acd02c1` $436,356.

## 0xc3f14c612e81df71a40fcaa6d6e84ff6fbece0ab

Holds $5,500,337 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xd35bf633e841f4162e43478dbefe95460186b5aa` |  | $0 | $9,997,509 | 61 |
| `0x7277898553c6cb99885cc511e930b04d9ec0e5f6` |  | $0 | $4,999,216 | 0 |
| `0x851f7b1f16e684aa716680713da738299c456245` |  | $4,998,705 | $0 | 0 |
| `0xb9f5350d0a16f81cb0b69dfadf1a396a9263c6b1` |  | $0 | $4,996,049 | 0 |
| `0x4dc9a24829b2531c0bf39a8fa9cab2e522212aaf` |  | $4,995,050 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $4,201,311 | $0 | 0 |
| `0x4105bd1e5345b3fcbef0357753cedb1f90a0152b` |  | $2,002,481 | $0 | 100 |
| `0xb8c87a2cbb15b30c366f4c89d17c07486c9e7744` |  | $0 | $1,999,482 | 61 |
| `0x6523afee117c760417d38e3c3d16397a7df6a4c7` |  | $1,499,601 | $0 | 0 |
| `0x157e23d3e68ac6f99334b8b0fe71f0eb844911dd` |  | $1,096,077 | $0 | 0 |
| `0xc82a1e12e74d8b38f2accc3710004d3b38c0c12a` |  | $1,001,241 | $0 | 0 |
| `0xd2573472bcab23777c7c347d4d2f61e589f46c60` |  | $999,741 | $0 | 100 |
| `0x794b8dece3d3b8b7ea0be3c25f0908e8db644976` |  | $800,293 | $0 | 0 |
| `0x2b6f4ff6cdde1d12a67ea90efb56c470e1cf4d8d` |  | $751,805 | $0 | 0 |
| `0x4089b14047465512c3c0e377b47bcd5129a58bcf` |  | $749,806 | $0 | 23 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $501,370 | $0 | 0 |
| `0xde20b8f5d811018cd6ecfba77e0a5063e4561869` |  | $500,370 | $0 | 0 |
| `0x7000042970cbbd3c1647f9e095561446d4afc79b` |  | $500,370 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $303,321 | $0 | 0 |
| `0x8ae1448f0c8276825066abefbd3152b29848cc89` |  | $300,422 | $0 | 100 |
| `0x2879518e2240377523b881a6ba3c81bd2bb9b77a` |  | $250,435 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $204,449 | $0 | 6889 |
| `0xd8a371a8f63876ebe032f31a6ab35723ac1b79b8` |  | $204,069 | $0 | 0 |
| `0x37e50ad834942a62e924b439494d4d5492d70cdf` |  | $201,448 | $0 | 100 |
| `0x649b0894ce2ba6199f923f7db0c45625020c2427` |  | $200,448 | $0 | 0 |
| `0xffb37002aeba61f23331b743e8318397bb27210d` |  | $200,448 | $0 | 0 |
| `0xef7638a20554645572eb87a6c260a387d91885f7` |  | $124,968 | $0 | 0 |
| `0x8d51191dd7e371bd88ab9797b11b03da3084de6e` |  | $101,474 | $0 | 0 |
| `0x67675f69e34a570b8157032c5e24dd3937de3859` |  | $101,474 | $0 | 0 |
| `0xa22d91198927289fe2bf2fe25b6625f3846cff44` |  | $101,474 | $0 | 0 |

Gave an owner most of its ETH: `0x74db0bbfde94aa80a135c5f8b60c0ca3d17332f2` to `0x1ca7c192c87dfe9ba66b584d38d28cc74fa5c8ce` (1 of its 1 runs); `0x5ec70747af3e8989fdc0efb24e0078083d1c1e04` to `0x2faae8d503920f061b980136efeb1c33be4565ea` (2 of its 2 runs).

Not the owners', by the first count: `0x851f7b1f16e684aa716680713da738299c456245` $4,998,705, `0x4dc9a24829b2531c0bf39a8fa9cab2e522212aaf` $4,995,050, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $4,201,311, `0x4105bd1e5345b3fcbef0357753cedb1f90a0152b` $2,002,481, `0x6523afee117c760417d38e3c3d16397a7df6a4c7` $1,499,601, `0x157e23d3e68ac6f99334b8b0fe71f0eb844911dd` $1,096,077, `0xc82a1e12e74d8b38f2accc3710004d3b38c0c12a` $1,001,241, `0xd2573472bcab23777c7c347d4d2f61e589f46c60` $999,741.

## 0xc938a11ed689715d92d1fb21eddae1a8586ab14c

Holds $5,341,223 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb92fe925dc43a0ecde6c8b1a2709c170ec4fff4f` |  | $5,340,977 | $0 | 4720 |

Not the owners', by the first count: `0xb92fe925dc43a0ecde6c8b1a2709c170ec4fff4f` $5,340,977.

## 0x918c4faf6946acf7dc633e0cab32c0e528483615

Holds $5,372,613 in priced tokens. Owners' share: 7.8%, 10.6%, 7.8%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $38,914,623 | $35,957,434 | 16165 |
| `0x0000000000000000000000000000000000000000` |  | $25,013,207 | $24,319,563 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $20,888,457 | $21,051,334 | 2400 |
| `0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd` |  | $16,948,514 | $16,947,669 | 1909 |
| `0xa434d495249abe33e031fe71a969b81f3c07950d` |  | $8,117,677 | $8,458,308 | 5763 |
| `0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8` |  | $4,472,603 | $4,472,509 | 2400 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $8,166,837 | 3124 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $2,270,761 | $2,274,415 | 2400 |
| `0xb767f45f3b08d30e6af0583884b7b074f0ac95f0` |  | $0 | $3,591,154 | 0 |
| `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` |  | $3,551,703 | $0 | 0 |
| `0xbe73c47dfc7d3cbfbb2d73982113e3a2a9c35312` |  | $0 | $3,492,533 | 0 |
| `0x343df6e3b776a2272ac565eccdddbf3b6863a75d` |  | $0 | $2,336,374 | 0 |
| `0x386310137bd32b1eafc3feed3318d2a581dffc26` | owner | $602,161 | $1,498,515 | 0 |
| `0xa700b4eb416be35b2911fd5dee80678ff64ff6c9` |  | $862,037 | $862,037 | 2400 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $1,562,861 | $0 | 287 |
| `0x2e6ffa05cd6920dcc0d169efce2f4c96e774ecd2` |  | $0 | $1,520,634 | 2579 |
| `0x752bd10c1f1839be3e64ff3f3e9892197cb899bc` |  | $1,361,235 | $0 | 100 |
| `0x33f8628002f0b5937af82bbea1755715c58815be` |  | $1,216,477 | $0 | 100 |
| `0xa26c344c7bb5cfb7f30b0b4cf7f1b797879d8a7c` |  | $1,206,604 | $0 | 100 |
| `0x435664008f38b0650fbc1c9fc971d0a3bc2f1e47` |  | $554,163 | $554,451 | 22142 |
| `0x7ba4f777c211cd87ce003eb312e2a0e0c1152b24` |  | $1,068,047 | $0 | 100 |
| `0xed89055fedb28a2bc05478564b8206fff8ff6f06` |  | $815,770 | $0 | 100 |
| `0xdb6b0d36393f1fc5353005c1f6fe6fa38c8168bf` |  | $786,260 | $0 | 100 |
| `0x85412b1f9edeca20d0709421f42305756b31bbed` |  | $784,400 | $0 | 100 |
| `0xa3b9ecf58504b568982b949ae63386d22b10d11c` |  | $663,839 | $0 | 100 |
| `0x6cc5f688a315f3dc28a7781717a9a798a59fda7b` |  | $531,136 | $0 | 0 |
| `0x959852fd2192c0b26c041cfc91d3db3a678e476e` |  | $512,826 | $0 | 100 |
| `0xa709ed818353c93f8326197f8e2fd6f759960f78` |  | $493,027 | $0 | 100 |
| `0xbbc63ad6fdd8d6ec0589cba64c06ac924e8f555d` |  | $0 | $428,749 | 0 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $0 | $289,030 | 5428 |

Gave an owner most of its ETH: `0x3cb4c450fa76d18f08ee43047b77e701f2f94bb7` to `0x386310137bd32b1eafc3feed3318d2a581dffc26` (146 of its 146 runs); `0x9fca30043142fac7e7ee58456f324bf2b94e27a7` to `0x32d453c2e8e9d095ffce7e857dcc2f607445f249` (118 of its 141 runs); `0x221c0edc3ed620ff27b47650470c0587ff459d3c` to `0x40d8e5ba744efb26bf94d366b3b29fe71c10a321` (28 of its 28 runs).

Not the owners', by the first count: `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` $3,551,703, `0x888888888889758f76e7103c6cbf23abbf58f946` $1,562,861, `0x752bd10c1f1839be3e64ff3f3e9892197cb899bc` $1,361,235, `0x33f8628002f0b5937af82bbea1755715c58815be` $1,216,477, `0xa26c344c7bb5cfb7f30b0b4cf7f1b797879d8a7c` $1,206,604, `0x7ba4f777c211cd87ce003eb312e2a0e0c1152b24` $1,068,047, `0xed89055fedb28a2bc05478564b8206fff8ff6f06` $815,770, `0xdb6b0d36393f1fc5353005c1f6fe6fa38c8168bf` $786,260.

## 0xaaa973fe8a6202947e21d0a3a43d8e83abe35c23

Holds $5,331,173 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xba037e4746ff58c55dc8f27a328c428f258ddacb, 0x5d49dbcdd300aecc2c311cfb56593e71c445d60d, 0x45d11217458aee68a4d976a8f17e2e24fc5898a1, 0xcac616fffb687cbddd250b2ae6f672449462985c, 0x329c54289ff5d6b7b7dae13592c6b1eda1543ed4, 0xb647055a9915bf9c8021a684e175a353525b9890.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c` |  | $4,200,853 | $4,301,937 | 2309 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $4,216,652 | $4,200,853 | 5428 |
| `0xba1333333333a1ba1108e8412f11850a5c319ba9` |  | $3,767,366 | $2,328,739 | 24538 |
| `0x25f2226b597e8f9514b3f68f00f494cf4f286491` |  | $5,335,781 | $0 | 2309 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $298 | $2,795,795 | 3124 |
| `0xae563e3f8219521950555f5962419c8919758ea2` |  | $1 | $1,421,866 | 22402 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $549,985 | $486,412 | 16165 |

Gave an owner most of its ETH: `0x818c277dbe886b934e60aa047250a73529e26a99` to `0xba037e4746ff58c55dc8f27a328c428f258ddacb` (1 of its 1 runs); `0xe26acd332dab8c64b70dc95da74b07a5265f3387` to `0x5d49dbcdd300aecc2c311cfb56593e71c445d60d` (13 of its 13 runs); `0x9118964074e2aa11393ce0797264759db2f2ef69` to `0xcac616fffb687cbddd250b2ae6f672449462985c` (11 of its 12 runs); `0xaa088dff3dcf619664094945028d44e779f19894` to `0xb647055a9915bf9c8021a684e175a353525b9890` (2 of its 2 runs).

Not the owners', by the first count: `0x25f2226b597e8f9514b3f68f00f494cf4f286491` $9,552,432.

## 0xd0f999f626787ba815e46bc6a713bc0bef176783

Holds $5,198,248 in priced tokens. Owners' share: 0.4%, 0.5%, 0.0%. Former owners: 0xe258dd6f1be6808ac9a3c77ed4757fd6dcf71dad.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x10a952dfe094328bc36ae7e595f863e833130349` |  | $2,652,700 | $1,579,435 | 0 |
| `0xb01eced557b21ab69e01aa233ab3f3df8872b9cc` | owner side | $0 | $1,998,025 | 100 |
| `0xf87b5821da7c5859c29d48bee700383c6b86156b` |  | $0 | $1,124,882 | 0 |
| `0x88e4800c31fdd5ef865b23995d8d16a5463f2893` |  | $199,794 | $487,222 | 0 |
| `0x559432e18b281731c054cd703d4b49872be4ed53` |  | $570,732 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $399,603 | $0 | 0 |
| `0x810099a63b9e777d2a6b54a48c601d21c42ebcaf` |  | $183,754 | $211,930 | 0 |
| `0xdfd55658c895c054f3b9979158561e0a46f4ea27` |  | $0 | $301,701 | 0 |
| `0x3bd3cd2ad43c7837de13b7e7baf497de2abaecb8` |  | $238,475 | $0 | 0 |
| `0x4366ec17f5e68584b1badddb3441d7a771d61854` |  | $195,629 | $0 | 0 |
| `0xa9ac43f5b5e38155a288d1a01d2cbc4478e14573` |  | $159,260 | $0 | 0 |
| `0xb1619324280f89b06a741a32258e528bd0628baa` |  | $135,366 | $0 | 0 |
| `0xd53e894801ba60fa923e02207e38c9c12c1fe995` |  | $108,398 | $4,995 | 0 |
| `0x1bec26ee6dfe7b5acb1dd4f7299190921374c7f6` |  | $78,081 | $0 | 0 |
| `0x0e1b88c2263bd79242d5caf64fc700ab66bb73b6` |  | $77,077 | $0 | 0 |
| `0xf86df716f97b4d4d6ed16119b14e93511f8f67e6` |  | $76,269 | $0 | 0 |
| `0x978a6c073a788543b8d777ff5fb4ee0e5aec4ff5` |  | $68,048 | $0 | 0 |
| `0x7f379b3545bf769bc088484ef6e6e3ba73c678a0` |  | $66,124 | $0 | 0 |
| `0x7ea89a5c06220ae8ca47a4f02be0fe377ddd190d` |  | $63,606 | $0 | 0 |
| `0x91422725f42192bfc32a666f09527272995f6005` |  | $61,935 | $0 | 0 |
| `0x97b0094437ac107e64ac77a589c5f2cde59c284c` |  | $60,972 | $0 | 0 |
| `0x93c3d391bbf98f9b7a153720172987a14c1f8de1` |  | $54,428 | $0 | 0 |
| `0x5f13ca5fe6241ab85b27f244f35984c706635778` |  | $52,606 | $0 | 0 |
| `0x136fb771fea82a0bc6ecab66e0a9716a3e5776eb` |  | $52,341 | $0 | 0 |
| `0xa7c9c4dbdb04a0ae594487ce09f27d60b982ae05` |  | $51,429 | $0 | 0 |
| `0x6d58f183272441403bf9a777b285bf4a23c2c172` |  | $48,569 | $0 | 0 |
| `0x1f1c4044208ef9260dacfd7bdef20d166bd23644` |  | $48,212 | $0 | 0 |
| `0x980a5681bca380006927295231520e44a371ce78` |  | $45,172 | $0 | 0 |
| `0x63af7c9050c211b8686bd73c0adef98bee440877` |  | $44,344 | $0 | 0 |
| `0x4e4dbcd37d7cfe92b1265a8b2d749f1227658c32` |  | $41,676 | $0 | 0 |

Gave an owner most of its ETH: `0xe258dd6f1be6808ac9a3c77ed4757fd6dcf71dad` to `0x626bd2315cc72c4a25ec83cf8b2cc6fbf3ea84ea` (53 of its 53 runs); `0xef16548637dff94c38c96aa111faa93ed9d1de3b` to `0xe258dd6f1be6808ac9a3c77ed4757fd6dcf71dad` (2 of its 4 runs).

Not the owners', by the first count: `0x10a952dfe094328bc36ae7e595f863e833130349` $1,073,265, `0x559432e18b281731c054cd703d4b49872be4ed53` $570,732, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $399,603, `0x3bd3cd2ad43c7837de13b7e7baf497de2abaecb8` $238,475, `0x4366ec17f5e68584b1badddb3441d7a771d61854` $195,629, `0xa9ac43f5b5e38155a288d1a01d2cbc4478e14573` $159,260, `0xb1619324280f89b06a741a32258e528bd0628baa` $135,366, `0xd53e894801ba60fa923e02207e38c9c12c1fe995` $103,403.

## 0xf525da0b267550e9912968732dccec188dc81b90

Holds $5,639,958 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x09732c94654f77e3650424942a1e7e05181f1420` |  | $19,542,716 | $12,010,878 | 0 |
| `0xd20e4d854c71de2428e1268167753e4c7070ae68` |  | $2,245,925 | $770 | 5145 |
| `0x0e90d8f85fc3107df47d20444244feaa824d1082` | owner | $0 | $1,633,824 | 0 |
| `0x3dfb2bf5afa565d18dd15e0a625b681679138ea6` |  | $0 | $1,256,787 | 0 |
| `0xc7fe19ec5e3553669b0e6d09077e4245e5b2a85e` |  | $0 | $842,682 | 0 |
| `0x954818f9a752eeb5ac4deefd4cff0868ff8f8f83` |  | $0 | $612,742 | 0 |
| `0x7e09be3ebd23c0d66b3d282b7e08937ed4e3478b` | owner side | $0 | $238,988 | 0 |

Gave an owner most of its ETH: `0x7e09be3ebd23c0d66b3d282b7e08937ed4e3478b` to `0xa8dc2b53ecebeaa641ebb0601a69fbf936ee04f4` (54 of its 54 runs).

Not the owners', by the first count: `0x09732c94654f77e3650424942a1e7e05181f1420` $13,330,809, `0xd20e4d854c71de2428e1268167753e4c7070ae68` $2,245,155.

## 0xee7f7f53f0d0c8c56a38e97c5a58e4d321a174dc

Holds $5,076,783 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x5be9a4959308a0d0c7bc0870e319314d8d957dbb` |  | $69,372,606 | $0 | 100 |
| `0x297276bac275befc0f531fc796ff7edf3959f172` |  | $0 | $25,302,746 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $9,357,752 | $15,514,694 | 16165 |
| `0x74b4f6a2e579d730aacb9dd23cfbbaeb95029583` |  | $0 | $23,249,212 | 1385 |
| `0x67dc9ee430b25d400c5a25528dd01877942015b3` |  | $0 | $4,444,890 | 0 |
| `0xf2c0bae9a0b7ed4c993522393b9281c5aba19a9d` |  | $0 | $4,281,310 | 0 |
| `0xa9bd1b011b9a5c8958f4df2dfb03d19fc3b57f54` |  | $0 | $275,397 | 0 |
| `0xdbf842fc0afd17a50321b9ce2a65b823c5f65e3d` |  | $0 | $256,996 | 0 |
| `0xd75a759b31d10f2686f4922e3f27c31700aec73a` |  | $0 | $249,937 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $168,558 | $0 | 0 |
| `0x60f009818613b4985c29efd95b3ed277829ae397` |  | $0 | $149,961 | 45 |
| `0x76a67f2d119cf28ec29a0b82373f9a1476304424` |  | $0 | $98,137 | 0 |
| `0xcfc0f98f30742b6d880f90155d4ebb885e55ab33` |  | $4,978 | $0 | 0 |
| `0x3263873ffa5d2befa36e07706609c6422ff6cebd` |  | $0 | $2,832 | 0 |
| `0x1489f848473a0874056ff434d4ce7838e673a18c` |  | $0 | $1,316 | 0 |

Not the owners', by the first count: `0x5be9a4959308a0d0c7bc0870e319314d8d957dbb` $69,372,606, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $168,558, `0xcfc0f98f30742b6d880f90155d4ebb885e55ab33` $4,978.

## 0xcb9cd7dd87c2f6b20dd956923fdccf8a961163de

Holds $5,019,898 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xdf667ee1debdf4fd998582c2f14127e3720bb275.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $99,955,259 | $96,955,837 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $81,194,476 | $80,844,060 | 2400 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $12,151,479 | $11,851,894 | 16165 |
| `0x4a6c312ec70e8747a587ee860a0353cd42be0ae0` |  | $0 | $23,788,819 | 17575 |
| `0xc725102508c2f7df5bdb5f8ea5242ae18b8a839d` | owner side | $1 | $19,327,088 | 100 |
| `0x7a403bd931548815781676ab6d9974c0e30ddabf` |  | $0 | $17,304,781 | 0 |
| `0xc1fa112d558b6923e01224a631e4f8d5840b0842` |  | $16,642,585 | $0 | 100 |
| `0x1d6881342305269b60d47e33d8e3d26f32541fbd` |  | $12,391,833 | $0 | 0 |
| `0xdac66755500ca664ba94938298d4a8034dc835bf` |  | $0 | $9,990,100 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $8,917,715 | $0 | 6889 |
| `0xc582f04d8a82795aa2ff9c8bb4c1c889fe7b754e` |  | $7,527,700 | $0 | 19730 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $6,009,062 | 2972 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $4,488,339 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $4,394,124 | $0 | 0 |
| `0x14a27ca299a6716b0b9592e4c2d38feca2073659` |  | $0 | $3,996,040 | 100 |
| `0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e` |  | $3,330,837 | $0 | 21808 |
| `0x8eb67a509616cd6a7c1b3c8c21d48ff57df3d458` |  | $3,012,022 | $0 | 19340 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $3,009,639 | $0 | 0 |
| `0xf42bca228d9bd3e2f8ee65fec3d21de1063882d4` |  | $3,006,532 | $0 | 21808 |
| `0xb576765fb15505433af24fee2c0325895c559fb2` |  | $3,002,167 | $0 | 21808 |
| `0x5041ed759dd4afc3a72b8192c143f72f4724081a` |  | $2,906,321 | $0 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $2,809,072 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $2,169,337 | $0 | 0 |
| `0x8aebc046d45eaedb3198d9a7489c8e7ece8f73b6` |  | $2,090,215 | $0 | 0 |
| `0xe5c32a54af60b54e1c4532a9e8b5358660cc56c6` |  | $1,021,998 | $999,741 | 100 |
| `0xbeefff209270748ddd194831b3fa287a5386f5bc` |  | $2,019,332 | $0 | 19340 |
| `0x1a563b419f2ab9ef87c38f9da906607fdb879bb2` |  | $1,004,104 | $999,741 | 0 |
| `0xd41830d88dfd08678b0b886e0122193d54b02acc` |  | $2,001,899 | $0 | 19730 |
| `0xba3744b88c2993c41d100fb2e9eea795be924739` |  | $0 | $1,999,482 | 100 |
| `0x0a7dea060d8b11df71e1863e64a11929b2787cf0` |  | $0 | $1,999,482 | 0 |

Gave an owner most of its ETH: `0x2bf916f8169ed2a77324d3e168284fc252ae4087` to `0xd656374ceb16e2df41e8c66eb71b8f30a63b422d` (1 of its 1 runs); `0x8abbc7216293e7f1d5508d4be8f58fb141a6cb68` to `0xdcd4e56cd35482cbbff16e841cf2afd714341d1c` (5 of its 7 runs); `0x7c3f48d198a7aaf50b4c653aed60a81651dfd073` to `0xdcd4e56cd35482cbbff16e841cf2afd714341d1c` (2 of its 7 runs); `0x342ee2c5242ba1c0471b9a1d7cc54ee09e4833af` to `0xd48afd2bea63fd0ac150ded9f8b19c77476144d0` (91 of its 228 runs); `0x86d603f243b3bc689f96e238515077e55dc654e9` to `0xd48afd2bea63fd0ac150ded9f8b19c77476144d0` (1 of its 228 runs).

Not the owners', by the first count: `0xc1fa112d558b6923e01224a631e4f8d5840b0842` $16,642,585, `0x1d6881342305269b60d47e33d8e3d26f32541fbd` $12,391,833, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $4,918,745, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $4,488,339, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $4,394,124, `0x5041ed759dd4afc3a72b8192c143f72f4724081a` $2,906,321, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $2,809,072, `0x28c6c06298d514db089934071355e5743bf21d60` $2,169,337.

## 0x06b45f7844ab84f93f38e207777a7a76759dc143

Holds $5,188,987 in priced tokens. Owners' share: 0.1%, 0.2%, 0.1%. Former owners: 0x00da8d2f207e34b9523798faf36fc9ff04ca9588.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0000000000000000000000000000000000000000` |  | $6,425,982 | $5,783,016 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $5,515,570 | $3,700,662 | 16165 |
| `0x4aa42145aa6ebf72e164c9bbc74fbd3788045016` |  | $7,449,408 | $0 | 1137 |
| `0x9aae9afc435edc601e96faa93cc3b6ac82c9b671` |  | $0 | $6,477,491 | 100 |
| `0xf34842d05a1c888ca02769a633df37177415c2f8` |  | $2,622,885 | $2,458,446 | 2240 |
| `0x3fe7940616e5bc47b0775a0dccf6237893353bb4` |  | $2,593,598 | $2,461,973 | 2240 |
| `0x116f4d31e8dbfe9eb8c8656bc65dff1198cde30e` |  | $3,788,184 | $1,028,098 | 10431 |
| `0xa88800cd213da5ae406ce248380802bd53b47647` |  | $4,124,211 | $0 | 4419 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $1,647,432 | $1,647,432 | 24294 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $2,648,964 | $0 | 21203 |
| `0x5777d92f208679db4b9778590fa3cab3ac9e2168` |  | $0 | $2,304,426 | 22142 |
| `0x3416cf6c708da44db2624d63ea0aaef7113527c6` |  | $2,301,093 | $0 | 22142 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $1,751,715 | 5176 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $1,274,694 | 3124 |
| `0x5a6628ad7eac2853a13a787a6ac99a0f0de8e4ac` |  | $1,096,446 | $0 | 100 |
| `0x874d26f8f5dd55ee1a4167c49965b991c1c9530a` |  | $0 | $1,015,745 | 8060 |
| `0xf7ac1f571856d7dbfbb56728c48823a2a19e4326` |  | $0 | $1,004,001 | 9079 |
| `0x2057cfb9fd11837d61b294d514c5bd03e5e7189a` |  | $0 | $1,000,241 | 21826 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $0 | $999,741 | 22142 |
| `0xc4922d64a24675e16e1586e3e3aa56c06fabe907` |  | $0 | $993,763 | 8227 |
| `0x88ad09518695c6c3712ac10a214be5109a655671` |  | $39,700 | $462,507 | 992 |
| `0x288931fa76d7b0482f0fd0bca9a50bf0d22b9fef` |  | $0 | $499,870 | 17134 |
| `0x1e7e0e707b482e6858a88289e0e4004875eceebd` |  | $0 | $330,788 | 13446 |
| `0x8d8404f8cca4c8834ca3cab1e54887ae47724bee` |  | $0 | $329,486 | 19735 |
| `0x0b8a49d816cc709b6eadb09498030ae3416b66dc` |  | $0 | $175,040 | 190 |
| `0x90a48d5cf7343b08da12e067680b4c6dbfe551be` |  | $0 | $138,241 | 100 |
| `0x040482240df4f88f8e89f1fe6d5aa5a08257965f` | Safe under the same owners | $131,306 | $0 | 100 |
| `0x3cf63891928b8ceebb81c95426600a18cd59c03f` |  | $0 | $128,997 | 21438 |
| `0xc158b70abedc94d1cb2d181fd886fc0ca58a4b99` |  | $0 | $127,161 | 893 |
| `0x817408355f5639f29f9d8501ad1f35bb2f1a5c91` |  | $0 | $99,901 | 45 |

Gave an owner most of its ETH: `0x1fda4692515dfd6f3c957d32825a8efc08d6123c` to `0xd441be4041827e22021c267d5487fa750831d267` (32 of its 32 runs); `0x44078a7b471f61b783c46b232c2212a9e63ed5fb` to `0xf0cdfa126a944849a6e9982253cd5259afae0355` (71 of its 74 runs); `0x535f4e92e674ef3068e51a2903ca2080a7b5b880` to `0x56a9212f7f495fadce1f27967bef5158199b36c7` (13 of its 14 runs).

Not the owners', by the first count: `0x4aa42145aa6ebf72e164c9bbc74fbd3788045016` $7,449,408, `0x5a6628ad7eac2853a13a787a6ac99a0f0de8e4ac` $1,096,446, `0x040482240df4f88f8e89f1fe6d5aa5a08257965f` $131,306, `0x0988ac021626fda2699291a3eafef8082bf9f7e0` $12,607.

