# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0xa208013a926718b43a6609e29691783833dce8d6

Holds $2,661,166 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x7bc99c0252e0f455736529cf2ba9ad007ae2392a, 0x53356c4e82b314b6e9fcbb640eb3dba409a63f2e, 0x7acde59ae6631d3f199314e54209c1d36ad59e9d, 0x3419e916c0c2fd9b61d224417ad260248afeccfa, 0x127f5551eed722a21f15c5fa9694ce1f8cf85369, 0xeb6fccdd26c3b855b5f64aa8e72d2e9b60cded46, 0x0d7760ee2fe266d7d3badb58987c801bf9b28258, 0x10226c853d9e37e6634e4748005a0778974f8a9c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb8001c3ec9aa1985f6c747e25c28324e4a361ec1` |  | $9,990,102 | $0 | 0 |
| `0x183f9daf81ab59d554cacc98667f819157deaac1` |  | $0 | $4,995,050 | 0 |
| `0x5e34ce96ab9158ca2da5318ab04df1e3606b6b0d` |  | $0 | $2,333,885 | 0 |

Gave an owner most of its ETH: `0x0d7760ee2fe266d7d3badb58987c801bf9b28258` to `0xfdb87d93126339e0d494b95502d725e2cb72d55f` (6 of its 6 runs); `0x2ffe12462a7415a154a9db89266f257061c83f3d` to `0x7bc99c0252e0f455736529cf2ba9ad007ae2392a` (1 of its 1 runs); `0x4de502866a4f014f9ab03f8b178a155977f2ace2` to `0x0d7760ee2fe266d7d3badb58987c801bf9b28258` (10 of its 10 runs).

Not the owners', by the first count: `0xb8001c3ec9aa1985f6c747e25c28324e4a361ec1` $9,990,102.

## 0xb4c2c482ca5a3e97838ed39891fa531f7990399a

Holds $2,606,022 in priced tokens. Owners' share: 0.0%, 0.9%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x559432e18b281731c054cd703d4b49872be4ed53` |  | $3,989,041 | $0 | 0 |
| `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` |  | $3,162,604 | $0 | 0 |
| `0x3a3596a121d5591074064872d20166f82093d9fe` |  | $0 | $2,868,198 | 0 |
| `0x2fa21e7fe2fbecba254a78fabdd30ec6125e2445` |  | $0 | $2,376,999 | 0 |
| `0xa9844ea8671933b68e1ae6aa8f05c1f000390daa` |  | $499,881 | $1,109,504 | 0 |
| `0x037741ef196087b26abfb173b64d05df23fadc72` |  | $1,532,481 | $0 | 0 |
| `0x5d81161ba682108daa2a1ec82afcbeaefa295f0e` |  | $1,498,525 | $10 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $1,273,043 | $0 | 0 |
| `0x62f7a064c8c7fe0fdfdcba5ced3b2ac6e8ae5adf` |  | $0 | $1,255,768 | 0 |
| `0x5354a67975a21245484241395e1913ad3e27ecb9` |  | $0 | $1,162,808 | 0 |
| `0x6696a657031ea969f1afecc18baae151b592a895` |  | $0 | $999,010 | 0 |
| `0x487216c8a56a00363ee317c0cb163f11431ea6b5` |  | $799,793 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $786,437 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $699,337 | $0 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $499,870 | $0 | 0 |
| `0xa773b135df6265df762709492799f31d8ce00692` |  | $0 | $499,505 | 0 |
| `0x0d0707963952f2fba59dd06f2b425ace40b492fe` |  | $486,700 | $0 | 0 |
| `0xa62ccdcd912d6815c5b02ba49cf658e7242b7ad9` |  | $0 | $381,674 | 0 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $379,875 | $0 | 0 |
| `0x058d570e45cbd33fb9db8b7a64215c1012f30792` |  | $0 | $366,853 | 0 |
| `0xef39b28aebca528c71da0713bc20911d74675139` |  | $0 | $316,106 | 0 |
| `0x6f6487c248719ff1b4650449d490208e93a0008f` |  | $0 | $299,703 | 0 |
| `0x64c01d6d0502dac6c7124f9fa76b4146ba78358d` |  | $0 | $299,703 | 0 |
| `0xb859761edf5582786cf11762862f0b48ba530f99` |  | $0 | $253,973 | 0 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $251,548 | $0 | 0 |
| `0x0729ff91c188ebc6f290ba4e228cff72ef940044` |  | $249,936 | $0 | 100 |
| `0x6b1be9ec986a2d2b7a1a3d054b756860bd4cab54` |  | $0 | $199,802 | 0 |
| `0x956dedda11dbc8d4ff2c59f1e753f8594c2dd7fd` |  | $0 | $143,358 | 0 |
| `0x7f164c32c2fb74ed1bfc883bcca6c492989eafc5` | owner | $0 | $129,966 | 0 |
| `0xf31d0c569b83dd6894ea37d35bc5c961b0d15975` |  | $0 | $128,479 | 0 |

Gave an owner most of its ETH: `0x11708c4ef7a2deb0f38e58c16ad71a5ae45820b1` to `0x7f164c32c2fb74ed1bfc883bcca6c492989eafc5` (15 of its 15 runs); `0xbd6e87fe79f279be616231605d53ac1d09fac86b` to `0x96fae86c318d493a6285c6ad7cc3879416dfcd41` (18 of its 21 runs); `0x5b7b5da532783b037f900b01cb2df7cfc0ba8dc6` to `0xd02d053e409cc97dc759bd4488c485a441df02f7` (38 of its 38 runs).

Not the owners', by the first count: `0x559432e18b281731c054cd703d4b49872be4ed53` $3,989,041, `0x89e51fa8ca5d66cd220baed62ed01e8951aa7c40` $3,162,604, `0x037741ef196087b26abfb173b64d05df23fadc72` $1,532,481, `0x5d81161ba682108daa2a1ec82afcbeaefa295f0e` $1,498,515, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $1,273,043, `0x487216c8a56a00363ee317c0cb163f11431ea6b5` $799,793, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $786,437, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $699,337.

## 0x9207b8957b33294a5f6b2e53bc25ec913b6bad49

Holds $2,586,348 in priced tokens. Owners' share: 10.7%, 10.7%, 10.7%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2f666f5d2de2056438a40a93e125af7b8dbcc5d4` |  | $2,309,229 | $0 | 0 |
| `0xf23df2edfabfb27b0c6075cc0f53d90b3ff26a4c` | owner | $277,107 | $0 | 0 |

Gave an owner most of its ETH: `0x09cf91d5e137cf047eb9e0551ceb18239b46d3dd` to `0xf23df2edfabfb27b0c6075cc0f53d90b3ff26a4c` (2 of its 2 runs).

Not the owners', by the first count: `0x2f666f5d2de2056438a40a93e125af7b8dbcc5d4` $2,309,229.

## 0x8ce9df09496999016a3620b9c992706d7b0b345e

Holds $2,566,234 in priced tokens. Owners' share: 25.0%, 11.9%, 0.0%. Former owners: 0x69e852db13f4ddde3ebd91fc160167a3e959198b.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x59003d92d7c220e374dd2dea5a44ef7ca0d717e0` | owner | $2,547,600 | $2,162,899 | 0 |
| minted or burned |  | $3,433,959 | $0 | 0 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $2,929,441 | 6492 |
| `0x18b4855351cc0c189ce4982e4e933d8ef77b5d91` |  | $0 | $1,732,901 | 0 |
| `0xeb2629a2734e272bcc07bda959863f316f4bd4cf` |  | $1,043,702 | $0 | 0 |
| `0xb5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511` |  | $767,553 | $0 | 0 |
| `0xddfabcdc4d8ffc6d5beaf154f18b778f892a0740` |  | $734,103 | $0 | 0 |
| `0x55fe002aeff02f77364de339a1292923a15844b8` |  | $509,868 | $0 | 0 |
| `0x8b60a3e413804e71d8ec2cbd4c3d0f77ca973d58` | owner side | $260,925 | $0 | 0 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $0 | $259,933 | 22142 |
| `0xd340b57aacdd10f96fc1cf10e15921936f41e29c` |  | $240,416 | $0 | 22142 |
| `0xde68ab7af66c16599f89f92e8e9b961fa808cec7` |  | $123,174 | $0 | 0 |
| `0x29e838394fff74a37c281e6fd9895c7fcf5366e0` |  | $0 | $9,997 | 0 |

Gave an owner most of its ETH: `0x8b60a3e413804e71d8ec2cbd4c3d0f77ca973d58` to `0x59003d92d7c220e374dd2dea5a44ef7ca0d717e0` (40 of its 40 runs).

Not the owners', by the first count: `0xeb2629a2734e272bcc07bda959863f316f4bd4cf` $1,043,702, `0xb5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511` $767,553, `0xddfabcdc4d8ffc6d5beaf154f18b778f892a0740` $734,103, `0x55fe002aeff02f77364de339a1292923a15844b8` $509,868, `0xde68ab7af66c16599f89f92e8e9b961fa808cec7` $123,174.

## 0x96d3240954648405fa5a7d8cf2a91b882d67fde9

Holds $7,073,234 in priced tokens. Owners' share: 22.3%, 24.1%, 14.9%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $16,948,399 | $6,862,382 | 0 |
| `0x7383c2454d23a1e34b35ba02674be0a41bd5aa56` |  | $4,227,718 | $4,212,612 | 2001 |
| `0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0` |  | $2,121,689 | $4,647,306 | 708 |
| `0xec0ba205b2d233de34cf505dcfc1a5eda2f00518` | owner | $4,069,911 | $2,339,686 | 0 |
| `0x5eaff7af80488033bc845709806d5fae5291eb88` |  | $0 | $4,731,145 | 0 |
| `0x20b59becded839835a3ba58629430375dae02720` |  | $4,258,289 | $0 | 13080 |
| `0xdf596281875feb7837351c70d11f2338c7e45435` |  | $0 | $3,397,420 | 0 |
| `0x888888888889758f76e7103c6cbf23abbf58f946` |  | $0 | $3,159,351 | 287 |
| `0x80e49d1bdce8f80c38e88dd5c4c004ddb9b4e887` |  | $3,001,425 | $0 | 708 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $625,838 | $2,348,442 | 2400 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $1,079,647 | $1,233,425 | 2400 |
| `0x45312ea0eff7e09c83cbe249fa1d7598c4c8cd4e` |  | $1,028,100 | $1,068,367 | 15254 |
| `0x8cc8439af3b3e4bc285d7a6035094639255bafa8` |  | $2,051,868 | $0 | 0 |
| `0xd39dcc71c2ba9d4934f1fe3b0de67e127203bbaf` |  | $499,870 | $1,529,960 | 100 |
| `0xbd2ad35f5279da169dbb92cc826934476816ad1f` |  | $0 | $1,648,366 | 0 |
| `0x3c4cba08a74c4592be167b02c2572feba1a6b4d7` |  | $1,585,560 | $0 | 0 |
| `0xe9548f1d154f70219c2ed450834698a65bd7e4ab` |  | $1,153,710 | $0 | 100 |
| `0xd4f480965d2347d421f1bec7f545682e5ec2151d` |  | $0 | $1,028,100 | 225 |
| `0xafb17072ec07dc1497126ec80c969e1734676568` |  | $1,000,940 | $0 | 0 |
| `0x6f139c3d32db19be2ceadef575021e403f48c097` |  | $999,741 | $0 | 100 |
| `0xbf6a2c43999f6beda9cf67c802795c537d4ead13` |  | $925,829 | $0 | 0 |
| `0x13f239555e3363506e2d8cc27b93598e840378d7` |  | $0 | $925,153 | 100 |
| `0x48791e7c0523a4f4213e2199909fb07b4b0645f4` |  | $0 | $799,778 | 100 |
| `0xc13fda27301ef1d34cd3fc7a086a23824e94b0ed` |  | $749,806 | $0 | 0 |
| `0x4790eb3ead6e9df00f3aa69a435dbdabc5b59738` |  | $622,154 | $0 | 100 |
| `0xf053d3f715f41f76346d49e22913c6cb25877463` |  | $0 | $499,870 | 100 |
| `0x910fc23ed5deb365bc46579754e648efd4359974` |  | $460,178 | $0 | 0 |
| `0xee98a9600ccd1ee930a1576ba434cc61fda8688a` |  | $374,629 | $0 | 100 |
| `0xacc3470885332e670cd05f74a77c75db37db714d` |  | $0 | $337,699 | 100 |
| `0xefa3fa8e85d2b3cfdb250cdea156c2c6c90628f5` |  | $0 | $307,897 | 6300 |

Gave an owner most of its ETH: `0xd39dcc71c2ba9d4934f1fe3b0de67e127203bbaf` to `0xec0ba205b2d233de34cf505dcfc1a5eda2f00518` (1 of its 68 runs); `0x16033fc00d543fc42fb03809e1f6c65892296420` to `0xec0ba205b2d233de34cf505dcfc1a5eda2f00518` (2 of its 68 runs); `0xec0ba205b2d233de34cf505dcfc1a5eda2f00518` to `0xf2d87d8562f6b5866e863ed8e55b9244c2cd7347` (22 of its 22 runs).

Not the owners', by the first count: `0x8cc8439af3b3e4bc285d7a6035094639255bafa8` $2,051,868, `0x3c4cba08a74c4592be167b02c2572feba1a6b4d7` $1,585,560, `0xe9548f1d154f70219c2ed450834698a65bd7e4ab` $1,153,710, `0xafb17072ec07dc1497126ec80c969e1734676568` $1,000,940, `0x6f139c3d32db19be2ceadef575021e403f48c097` $999,741, `0xbf6a2c43999f6beda9cf67c802795c537d4ead13` $925,829, `0xc13fda27301ef1d34cd3fc7a086a23824e94b0ed` $749,806, `0x4790eb3ead6e9df00f3aa69a435dbdabc5b59738` $622,154.

## 0x819af3d560b9e93a05c9c462320c05161f8b9b88

Holds $2,554,916 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $2,811,285 | $0 | 0 |
| `0x17a062a3421647bc4faf66121ecb1cb247fb5967` |  | $0 | $2,058,172 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $1,801,342 | $0 | 0 |
| `0x563617b87d8bb3f2f14bb5a581f2e19f80b52008` |  | $0 | $653,968 | 0 |
| `0xf8ae270e0a1fc7f95477ebc45c730808e803f426` |  | $517,886 | $0 | 0 |
| `0x9d10b188bcf36e7c33978d427613ffdb62c09bf5` |  | $362,437 | $0 | 0 |
| `0xa047ecf2fb1b3a2e6843b8ee66a504e79adca8e6` |  | $0 | $226,355 | 100 |

Gave an owner most of its ETH: `0xb1d91a554a0c4f69087ad85fcfe98eafda262d36` to `0x04a95c74d5b3e0c038c4ddd9b108fffb9daae25c` (1 of its 1 runs).

Not the owners', by the first count: `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $2,811,285, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $1,801,342, `0xf8ae270e0a1fc7f95477ebc45c730808e803f426` $517,886, `0x9d10b188bcf36e7c33978d427613ffdb62c09bf5` $362,437.

## 0xfd4838e0bd3955ffa902cb0e6ffa93704f863232

Holds $2,538,633 in priced tokens. Owners' share: 99.9%, 100.0%, 99.7%. Former owners: 0xd7d870220a28d01f2fe914f06f0418c8bbe7b261.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0d69a096b2c66310309f0ead1d6c97c4dfe87086` |  | $28,809,037 | $30,699,098 | 0 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $13,298,140 | $20,609,311 | 22142 |
| `0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45` |  | $15,841,353 | $8,332,468 | 24497 |
| `0x4585fe77225b41b697c938b018e2ac67ac5a20c0` |  | $6,978,135 | $5,423,770 | 22142 |
| `0xd7d870220a28d01f2fe914f06f0418c8bbe7b261` | former owner | $5,174,522 | $5,520,170 | 0 |
| `0xef1c6e67703c7bd7107eed8303fbe6ec2554bf6b` |  | $5,381,649 | $4,803,196 | 17465 |
| `0x3fc91a3afd70395cd496c647d5a6cc9d4b2b7fad` |  | $3,903,572 | $2,361,571 | 17958 |
| `0x99ac8ca7087fa4a2a1fb6357269965a2014abc35` |  | $1,306,394 | $2,326,229 | 22142 |
| `0xe592427a0aece92de3edee1f18e0157c05861564` |  | $1,530,437 | $1,293,168 | 12070 |
| `0x8ad599c3a0ff1de082011efddc58f1908eb6e6d8` |  | $1,085,584 | $1,471,236 | 22142 |
| `0xcbcdf9626bc03e24f779434178a73a0b4bad62ed` |  | $2,027,251 | $366,144 | 22142 |
| `0xb32611a21beeacb2fed76350e3b77b79f05d0083` | owner | $1,273,613 | $440,662 | 0 |
| `0x3416cf6c708da44db2624d63ea0aaef7113527c6` |  | $279,853 | $1,215,364 | 22142 |
| `0xb2f6244baecd25ac4b404a8ec5643c085d1cb225` | owner | $815,269 | $601,615 | 0 |
| `0x397ff1542f962076d0bfe58ea045ffa2d347aca0` |  | $748,120 | $249,935 | 9079 |
| `0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc` |  | $58,290 | $419,891 | 11293 |
| `0x5777d92f208679db4b9778590fa3cab3ac9e2168` |  | $303,000 | $132,466 | 22142 |
| `0xd9e1ce17f2641f24ae83637ab66a2cca9c378b9f` |  | $86,510 | $326,371 | 17762 |
| `0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852` |  | $19,085 | $127,625 | 11293 |
| `0x11b815efb8f581194ae79006d24e0d814b7697f6` |  | $108,540 | $0 | 22142 |
| `0x6c6bc977e13df9b0de53b251522280bb72383700` |  | $96,909 | $0 | 22142 |
| `0x0e377be6fd5d3a5ed5478419844ea74c45f54a15` | owner side | $90,807 | $0 | 0 |
| `0xbb2b8038a1640196fbe3e38816f3e67cba72d940` |  | $86,545 | $0 | 11293 |
| `0x7a250d5630b4cf539739df2c5dacb4c659f2488d` |  | $11,548 | $38,487 | 21943 |
| `0xb07fe2f407f971125d4eb1977f8acee8846c7324` |  | $69 | $19,125 | 22142 |
| `0x8661ae7918c0115af9e3691662f605e9c550ddc9` |  | $6,763 | $7,352 | 22142 |
| `0x3b685307c8611afb2a9e83ebc8743dc20480716e` |  | $5,996 | $7,025 | 22142 |
| `0x6469b34a2a4723163c4902dbbdea728d20693c12` |  | $12,737 | $0 | 9079 |
| `0xac4b3dacb91461209ae9d41ec517c2b9cb1b7daf` |  | $2,299 | $6,007 | 22142 |
| `0x87b1d1b59725209879cc5c5adeb99d8bc9eccf12` |  | $0 | $7,461 | 22142 |

Gave an owner most of its ETH: `0xd7d870220a28d01f2fe914f06f0418c8bbe7b261` to `0xb2f6244baecd25ac4b404a8ec5643c085d1cb225` (2 of its 56 runs); `0x0e377be6fd5d3a5ed5478419844ea74c45f54a15` to `0xb32611a21beeacb2fed76350e3b77b79f05d0083` (20 of its 363 runs); `0xb32611a21beeacb2fed76350e3b77b79f05d0083` to `0xd7d870220a28d01f2fe914f06f0418c8bbe7b261` (2 of its 95 runs).

Not the owners', by the first count: `0x6c3776688dbc01f8c85eab4bcda42aefe6432f6a` $4,618.

## 0xb6e9a5463b89930b92fa90bbfe999d5adcd3045a

Holds $2,524,561 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xaa8ba7d4611437141192e7ceced531bc0a133efb` |  | $2,524,561 | $0 | 0 |

Not the owners', by the first count: `0xaa8ba7d4611437141192e7ceced531bc0a133efb` $2,524,561.

## 0xbfa8d4bed35dd92400a70de7fcbb85363962ff7d

Holds $2,497,535 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x448656923c1f96a365f417435a3bc876550d9e3c` |  | $2,497,535 | $0 | 0 |

Gave an owner most of its ETH: `0x5908b3bbef326511be7246d94e2b6274d003f5dd` to `0xb9bd7d678a3697641e966377da691c2e96cd3dab` (1 of its 1 runs).

Not the owners', by the first count: `0x448656923c1f96a365f417435a3bc876550d9e3c` $2,497,535.

## 0xf89f49e21a2bd1fb24332462cb21dc1378aa25e1

Holds $2,479,134 in priced tokens. Owners' share: 1.0%, 1.4%, 1.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $10,276,216 | $10,098,558 | 16165 |
| `0xc53cced6332d06972a7eaedc64fdf6d4af5220b8` | owner | $10,641,081 | $154 | 100 |
| minted or burned |  | $9,281,043 | $486,687 | 0 |
| `0x0cbe9bdd425a7d651e6d4fe292c8504eea4ef26d` |  | $538,647 | $6,169,016 | 100 |
| `0xcfc6d9bd7411962bfe7145451a7ef71a24b6a7a2` |  | $3,258,678 | $3,152,867 | 190 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $1,595,357 | $4,511,201 | 3124 |
| `0xe7a2f9b5fe8a3bb067c15ad08644d96b9dfdf9cb` |  | $2,920,708 | $3,075,454 | 10653 |
| `0xd01607c3c5ecaba394d8be377a08590149325722` |  | $1,972,944 | $3,936,094 | 5428 |
| `0xf2f011a57028d38b95f72080ff4451a5cb5110dd` |  | $0 | $5,419,108 | 0 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $4,410,899 | 1035 |
| `0xfbfe6b9cee0e555bad7e2e7309effc75200cbe38` |  | $0 | $3,258,678 | 142 |
| `0x308861a430be4cce5502d0a12724771fc6daf216` |  | $3,222,203 | $0 | 845 |
| `0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549` |  | $0 | $3,208,050 | 2763 |
| `0xe2d9be710756de4a3e3f3c0f013b38fe7b1e10b8` |  | $739,108 | $2,401,376 | 100 |
| `0x2c9f282067c5962c0a96719400b419add9e7293a` |  | $2,771,075 | $0 | 0 |
| `0x823efffa08f946233d2a502a1b073c5e16fea16b` |  | $1,532,424 | $150,151 | 100 |
| `0x5efc9d10e42fb517456f4ac41eb5e2ebe42c8918` |  | $791,767 | $807,313 | 2739 |
| `0x7a12d4b719f5aa479ecd60defed909fb2a37e428` |  | $1,595,357 | $0 | 1427 |
| `0x080b3a41390b357ad7e8097644d1dedf57ad3375` |  | $1,589,958 | $0 | 2763 |
| `0x16c6521dff6bab339122a0fe25a9116693265353` |  | $788,006 | $788,217 | 15552 |
| `0x90f497ec9b3118498bf49b68d20ed2da9dd746f7` |  | $0 | $1,575,979 | 0 |
| `0x82ba8da44cd5261762e629dd5c605b17715727bd` |  | $1,244,507 | $0 | 17641 |
| `0xa0d3707c569ff8c87fa923d3823ec5d81c98be78` |  | $468,226 | $460,886 | 3534 |
| `0x74a09653a083691711cf8215a6ab074bb4e99ef5` |  | $0 | $788,217 | 2739 |
| `0xd664b74274dfeb538d9bac494f3a4760828b02b0` |  | $393,990 | $394,108 | 23575 |
| `0x4391a5d92c8ef8a76e8b3a7fcf4661ad46071f4c` |  | $0 | $614,914 | 100 |
| `0xaa1a5a784be986bae07e8686566bb402c74dfe42` |  | $0 | $399,923 | 100 |
| `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` |  | $0 | $42,111 | 231 |
| `0xaf24b0edca49fb75cb9ff43eb9e049c53f9719fa` |  | $7,216 | $0 | 0 |
| `0xeac6a75e19beb1283352d24c0311de865a867dab` |  | $0 | $1,302 | 0 |

Not the owners', by the first count: `0x2c9f282067c5962c0a96719400b419add9e7293a` $2,771,075, `0x823efffa08f946233d2a502a1b073c5e16fea16b` $1,532,424, `0xcfc6d9bd7411962bfe7145451a7ef71a24b6a7a2` $105,811, `0xaf24b0edca49fb75cb9ff43eb9e049c53f9719fa` $7,216, `0x6db24ee656843e3fe03eb8762a54d86186ba6b64` $1,196.

## 0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f

Holds $2,449,475 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $4,998,805 | $0 | 0 |
| `0xc06caf009ee5d35a8823520a2ba6c40769798a78` |  | $0 | $2,549,339 | 23 |

Not the owners', by the first count: `0x28c6c06298d514db089934071355e5743bf21d60` $4,998,805.

## 0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa

Holds $12,282,529 in priced tokens. Owners' share: 16.7%, 14.6%, 2.8%. Former owners: 0x461783a831e6db52d68ba2f3194f6fd1e0087e04, 0x8c42138c925d1049ec6b29f1ecf817b1628e54ba, 0xfff1ec934079d3df0914e66556f07427545b0efa, 0x935d2fd458fdf41b6f7b62471f593797866a3ce6, 0x752cdfdffaeebe73bb1388f69f94553ade64c988, 0x58fd2603ac1e5f6d6198423336e4d9cce00a17dc, 0x1bdc42e1fbed739337dc7d56814d9ab5f6b18cfa, 0x2f6434c33374778b1fb6033f8b0b3c5e910a9b7a, 0xaafd28b87430369e2326b6133f6fdf86fea27445, 0xd939611c3ca425b4f6d4a82591eab3da43c2f4a0.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1777c6d588fd931751762836811529c0073d6376` | owner | $10,976,373 | $28,631,365 | 0 |
| minted or burned |  | $13,976,055 | $12,254,349 | 0 |
| `0xbcca60bb61934080951369a648fb03df4f96263c` |  | $8,384,391 | $8,315,161 | 1779 |
| `0x8314125c8b68af2afd0d151eb4a551e88128a2ae` |  | $16,524,455 | $69,529 | 0 |
| `0x4d03ef005e5f559fc9294a8e1cebba09284b1f82` |  | $11,870,394 | $68,500 | 0 |
| `0x4da7493c2ce2bece36e75aaddf39d5c041b6d468` |  | $9,765,636 | $0 | 0 |
| `0x95c4f5b83aa70810d4f142d58e5f7242bd891cb0` |  | $5,087,110 | $16,525 | 100 |
| `0xa79828df1850e8a3a3064576f380d90aecdd3359` |  | $1,606,465 | $3,241,404 | 5634 |
| `0x10e7449c75dbbe2d18e9f4cceec7ab6c7d1f8a30` | owner | $1,148,401 | $3,040,680 | 0 |
| `0x3dfd23a6c5e8bbcfc9581d2e864a68feb6a076d3` |  | $1,833,289 | $1,820,844 | 2428 |
| `0xb5321058e209e0f6c1216a7c7922b6962681dd77` |  | $1,833,175 | $1,799,534 | 2089 |
| `0x0764e1723b1091c0b6a5337ff9e2d7054f72a5dc` |  | $0 | $2,627,415 | 3734 |
| `0x8c42138c925d1049ec6b29f1ecf817b1628e54ba` | former owner | $539 | $1,999,008 | 0 |
| `0x04bda0cf6ad025948af830e75228ed420b0e860d` |  | $999,741 | $999,741 | 2141 |
| `0x7be40a6b612acc1c1bd29ae126abf3471361506d` |  | $0 | $1,817,708 | 100 |
| `0x989aeb4d175e16225e39e87d0d97a3360524ad80` |  | $0 | $1,641,819 | 13397 |
| `0xf403c135812408bfbe8713b5a23a04b3d48aae31` |  | $1,641,819 | $0 | 14398 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $687,526 | $639,834 | 2400 |
| `0xfcba3e75865d2d561be8d220616520c171f12851` |  | $1,116,830 | $0 | 11303 |
| `0xa5407eae9ba41422680e2e00537571bcc53efbfd` |  | $0 | $999,741 | 22180 |
| `0x54d59c4596c7ea66fd62188ba1e16db39e6f5472` |  | $999,741 | $0 | 2309 |
| `0x088c6ad16ba124f1d40fd2a3ede63ef2e8dae39f` |  | $0 | $793,182 | 2141 |
| `0x9a9b2f87835fb1918186d32ec7e18af797430142` |  | $175,134 | $593,235 | 22142 |
| `0x02950460e2b9529d0e00284a5fa2d7bdf3fa4d72` |  | $319,723 | $319,659 | 23509 |
| `0xc3d688b66703497daa19211eedff47f25384cdc3` |  | $308,812 | $299,922 | 1878 |
| `0x435664008f38b0650fbc1c9fc971d0a3bc2f1e47` |  | $299,412 | $299,703 | 22142 |
| `0xb8d08d9537fc8e5624c298302137c5b5ce2f301d` |  | $393 | $594,047 | 0 |
| `0x84828d58cd194f802e6fc1bbd09dea8b401810e9` |  | $0 | $561,837 | 0 |
| `0x0d858351a5fb419c9a3760647900d2f7ad526c83` | owner | $0 | $545,547 | 0 |
| `0x88e6a0c2ddd26feeb64f039a2c41296fcb3f5640` |  | $0 | $499,870 | 22142 |

Gave an owner most of its ETH: `0xe460c8fd3d455271819bdf5cf4d56cbbd0996e9d` to `0xef9705d917705f2c7ae734a1f77b2522134e4484` (30 of its 30 runs); `0x31d9e94bbdf1bed730184c824443ad1a0734b0d9` to `0x57c4769fb677a04ba28a57246242623c98b7dab6` (3 of its 3 runs); `0x9f8e4ee788d9b00a3409584e18034aa7b736c396` to `0x0d858351a5fb419c9a3760647900d2f7ad526c83` (15 of its 91 runs); `0x1777c6d588fd931751762836811529c0073d6376` to `0x0d858351a5fb419c9a3760647900d2f7ad526c83` (13 of its 91 runs); `0x11219d61e95fc5930762b16868ddb2c9c6fc83fa` to `0x10e7449c75dbbe2d18e9f4cceec7ab6c7d1f8a30` (4 of its 173 runs); `0x8c42138c925d1049ec6b29f1ecf817b1628e54ba` to `0x461783a831e6db52d68ba2f3194f6fd1e0087e04` (13 of its 73 runs); `0x461783a831e6db52d68ba2f3194f6fd1e0087e04` to `0x8c42138c925d1049ec6b29f1ecf817b1628e54ba` (4 of its 106 runs); `0xff50219d17083f234a37f9f85d5f1d5a05b3169f` to `0xfff1ec934079d3df0914e66556f07427545b0efa` (7 of its 89 runs); `0xd476e3f11b15d3d685871505469ddcb9f6f41eb1` to `0xfff1ec934079d3df0914e66556f07427545b0efa` (38 of its 89 runs); `0x201a00ca946d9a312902ceee012432a094503084` to `0xfff1ec934079d3df0914e66556f07427545b0efa` (8 of its 89 runs); `0xebacc96ea6449db03732e11f807188e4e57cca97` to `0x1bdc42e1fbed739337dc7d56814d9ab5f6b18cfa` (3 of its 10 runs); `0x99f4176ee457afedffcb1839c7ab7a030a5e4a92` to `0xd939611c3ca425b4f6d4a82591eab3da43c2f4a0` (23 of its 23 runs).

Not the owners', by the first count: `0x8314125c8b68af2afd0d151eb4a551e88128a2ae` $16,461,083, `0x4d03ef005e5f559fc9294a8e1cebba09284b1f82` $11,861,808, `0x4da7493c2ce2bece36e75aaddf39d5c041b6d468` $9,765,636, `0x95c4f5b83aa70810d4f142d58e5f7242bd891cb0` $5,087,110, `0x71660c4005ba85c37ccec55d0c4493e66fe775d3` $499,771, `0x8afe3eaa83f3b70e4cf2dca1e3ff621448e9a179` $342,407, `0xbfc94a95d4448c802e848c68fdd2fc0fee4a876e` $299,920, `0xd8d6ffe342210057bf4dcc31da28d006f253cef0` $286,083.

## 0x8cf4fcd6478822828d4b13bbbf49dbd40dd451a1

Holds $2,392,070 in priced tokens. Owners' share: 0.4%, 0.4%, 0.4%. Former owners: 0x338b28ec83761a267c6d94653f2f7cdaf7b4f17a, 0xc411b16adf9d237ddb4d0d96a759e99eca6828ae.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa88f0329c2c4ce51ba3fc619bbf44efe7120dd0d` |  | $2,392,078 | $2,371,861 | 1269 |
| `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` |  | $1,184,608 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $1,177,262 | $0 | 6889 |
| `0x243602f0d765d4737528741819574f0508330660` | owner side | $10,007 | $0 | 0 |

Gave an owner most of its ETH: `0x243602f0d765d4737528741819574f0508330660` to `0xc903817a2b94ce9b9912e7f013e85257bb499827` (4 of its 4 runs).

Not the owners', by the first count: `0xf30ba13e4b04ce5dc4d254ae5fa95477800f0eb0` $1,184,608, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $1,177,262.

## 0x9b397031b50eed42375c900b35679e333b1cd0fa

Holds $2,394,025 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x54d63643e678e0adc8ae7616e63de2afa6c02290.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xdc57a62bfba4cd8cb5d1883ea77018d656e007e3` |  | $3,999,064 | $0 | 100 |
| `0xb48cfe40ab635f6875b570d391dff805cf3acc32` |  | $849,880 | $0 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $493,375 | $354,620 | 16165 |
| `0x5b64bd9bef4fe5e190a262833c21353252477806` |  | $799,883 | $0 | 0 |
| `0xce84449a8ebec019ac110a4b6662e55d0fd9f228` |  | $0 | $649,859 | 0 |
| `0x54d63643e678e0adc8ae7616e63de2afa6c02290` | former owner | $0 | $440,846 | 0 |
| `0xfcc7945de0c4201d12666b60cf7bf653371d34aa` |  | $0 | $432,129 | 0 |
| `0x96aa64cc4038c04b6b16fdc1d9e899023a354505` |  | $0 | $429,889 | 0 |
| `0xf0985b843a3537d022f23b790d0a9a1fc500c7c4` |  | $9,997 | $360,892 | 0 |
| `0xa0d5a274f95decb536bbbaa922d6d0fb692a627d` |  | $370,467 | $0 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $360,106 | $0 | 0 |
| `0x46ddf76d4227baea98d88a2a59c9ac4b3d56f107` |  | $0 | $300,922 | 0 |
| `0x08e6c7d2b50bf5bb1fdcd7f03c1d2ddbc001845d` |  | $0 | $190,634 | 0 |
| `0xd0e0a1e849908e96e0367ded6c9226571332848b` |  | $0 | $160,350 | 0 |
| `0xd125e78f6c18a22dbc9639dd74f004185e412b27` |  | $0 | $149,961 | 0 |
| `0xe428d5d357993587a19937ca1635b838756f5280` |  | $149,852 | $0 | 0 |
| `0x9da4b0062d40c1f78856eaa673594d473a044b39` |  | $0 | $142,571 | 0 |
| `0xdebbb7622ad45d21eb905ebc8714c486388f0c6f` |  | $0 | $111,715 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $104,685 | 3124 |
| `0xb2242402ea4d2a55c4ebd31bfe68e1d64f4eebdd` |  | $0 | $101,974 | 23 |
| `0x5520f1edb42b5ccc5756396edc573c99c929ba88` |  | $0 | $96,036 | 0 |
| `0x0fcb61ea37453206afbf1a94d3a21f6dd9090bc6` |  | $0 | $95,225 | 0 |
| `0x108cd572e93ac73dbb2d64f540db8a2a08585045` |  | $0 | $94,299 | 0 |
| `0xe70c9756ce6a83bc197009509af96e002b380c28` |  | $0 | $90,480 | 0 |
| `0x02c171e18e9dd7e8135b52966a8232daa34bb77c` |  | $0 | $86,033 | 0 |
| `0xab9b959da2614207e62758d16ccfaa3a9892bd95` |  | $0 | $77,218 | 0 |
| `0xeec3661b06a8ff362257d8b3f2f74fb41c280e36` |  | $0 | $72,581 | 23 |
| `0x10736575335523f525fc0027417c6e65ca0c6675` |  | $0 | $70,644 | 0 |
| `0x157399c301ba9e402bab887d1bd73853045a0dae` |  | $0 | $64,981 | 45 |
| `0xca6ae701aab9a95bd26a9db8964f61433c2f9e87` |  | $50,050 | $0 | 0 |

Gave an owner most of its ETH: `0x1f09145f3cb5f6b821b305ca93e41c5c3316f53a` to `0xcf7f328d214ae2d1b7eb2d2ede3b6f69da246efb` (21 of its 21 runs); `0x3270f3e347b9be1dff0373f944dc840a288678ed` to `0xb42ce57a484fd28dc515c71e135a0e8313cdae27` (32 of its 32 runs).

Not the owners', by the first count: `0xdc57a62bfba4cd8cb5d1883ea77018d656e007e3` $3,999,064, `0xb48cfe40ab635f6875b570d391dff805cf3acc32` $849,880, `0x5b64bd9bef4fe5e190a262833c21353252477806` $799,883, `0xa0d5a274f95decb536bbbaa922d6d0fb692a627d` $370,467, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $360,106, `0xe428d5d357993587a19937ca1635b838756f5280` $149,852, `0xca6ae701aab9a95bd26a9db8964f61433c2f9e87` $50,050, `0x4f3c4ecdbcaca9de64ee34a6cb736aa2f53bb558` $14,940.

## 0x4a8db7b4404354c23accd8e4f209c691cd7b4237

Holds $2,378,274 in priced tokens. Owners' share: 0.1%, 0.3%, 0.1%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $9,658,976 | $0 | 0 |
| `0x7bb89ca70a3448384a588657d9ae62f3bf79db41` |  | $0 | $4,156,491 | 100 |
| `0x3328f6eb44f8bfdffb2dc94aad96b1ab6cdfa573` |  | $0 | $3,796,338 | 0 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $2,200,233 | $0 | 0 |
| `0xa8db5dedcf5315d6f059545b50939314530bea87` |  | $0 | $1,998,120 | 0 |
| `0xa0cd77299e8aae2bc13f25adc4e793e047197f24` | owner | $1,997,566 | $0 | 0 |
| `0xfb6835280979042c52cf55f276a577f584ac8cc3` |  | $0 | $1,498,615 | 0 |
| `0x0340c4a57b9f57ed77bb6e7ef5830afe6109817b` |  | $0 | $199,902 | 0 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $170,955 | $0 | 209 |

Not the owners', by the first count: `0x18e296053cbdf986196903e889b7dca7a73882f6` $9,658,976, `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $2,200,233, `0xce43851485f437005ef3c1821e250c4d3c53b946` $170,955.

## 0x57a8dd97d3742036da17870ab98a8143154a9a1c

Holds $2,358,348 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xbf51f24b9ac9c747b300e29d247677a2f4ae96ff` |  | $2,573,002 | $100 | 100 |
| `0x662b00511d40857073e3cfee53e614a0f1be73bd` |  | $0 | $95,074 | 0 |
| `0x9f116cc0f53ab72d417e94021506a34eefe92f1a` |  | $0 | $50,984 | 0 |
| `0xe0dae9f7ecd39a6a5b2003449622ea94b69b865d` |  | $0 | $30,057 | 0 |
| `0xbbf108ba379de250ce02e8b563590ddaa1459ad7` |  | $0 | $22,693 | 0 |
| `0xa8481bf73577fe5bfcd4725edf81026dc19919df` |  | $21,210 | $0 | 0 |
| `0x55e025d9f25bded0f873141f7b85c2498c10a685` |  | $0 | $10,843 | 0 |
| `0x7437511dadf4dbc262fd66a95d4f589f6cf0d533` |  | $0 | $9,759 | 0 |
| `0x6be30604a50fa5a34c031fb06826af1990aad342` |  | $0 | $9,142 | 0 |
| `0xbc01c5ed064dac42d0b199dccdc357b3e24f7815` |  | $0 | $7,213 | 0 |

Gave an owner most of its ETH: `0xe81524cf604b9ac144e34d764222e573c13f368e` to `0xff1a1bae65cc6040e474b2eb2f056700ceb7ba38` (47 of its 47 runs).

Not the owners', by the first count: `0xbf51f24b9ac9c747b300e29d247677a2f4ae96ff` $2,572,902, `0xa8481bf73577fe5bfcd4725edf81026dc19919df` $21,210.

## 0xb812d0944f8f581dfaa3a93dda0d22ecef51a9cf

Holds $2,387,596 in priced tokens. Owners' share: 4.4%, 0.0%, 4.0%. Former owners: 0xd0c5399f88324a34ac6a2e59ee33cbd7ef96f3ab.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $2,727,418 | $21,393,880 | 0 |
| `0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c` |  | $21,271,275 | $0 | 2309 |
| `0x6f1a1ecfaf8a14a8c42fbbe0e8de7152ce08d34c` |  | $0 | $19,371,392 | 0 |
| `0xbcca60bb61934080951369a648fb03df4f96263c` |  | $6,022,470 | $0 | 1779 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $5,615,414 | $0 | 2400 |
| `0x25f2226b597e8f9514b3f68f00f494cf4f286491` |  | $4,705,516 | $0 | 2309 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $2,929,631 | $812,195 | 2400 |
| `0xa88800cd213da5ae406ce248380802bd53b47647` |  | $2,777,179 | $0 | 4419 |
| `0x028171bca77440897b824ca71d1c56cac55b68a3` |  | $2,142,512 | $0 | 1779 |
| `0x3ed3b47dd13ec9a98b44e6204a523e766b225811` |  | $2,083,611 | $0 | 1779 |
| `0x18efe565a5373f430e2f809b97de30335b3ad96a` |  | $1,887,418 | $0 | 1853 |
| `0x0042e0df1682265bcd2a4dd5af4de4beb739cb0e` |  | $0 | $1,767,995 | 0 |
| `0x399740157391a9f1bf4e9921a8834f9bc8f2678e` |  | $1,727,754 | $0 | 7648 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $850,319 | $861,062 | 16165 |
| `0xe0ba5934fad49913365a18a08df71faaab0c0ec8` |  | $0 | $1,534,246 | 0 |
| `0x00000000008d5f1200332af8a6813cb8377b5bfd` |  | $0 | $1,346,260 | 471 |
| `0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d` |  | $610,657 | $596,203 | 2161 |
| `0xf4d34d7fdd2ed5d57c6f583237bb038fc3839d17` |  | $0 | $1,140,300 | 4916 |
| `0x1111111254fb6c44bac0bed2854e76f90643097d` |  | $1,002,228 | $0 | 21203 |
| `0x220bda5c8994804ac96ebe4df184d25e5c2196d4` |  | $0 | $1,002,212 | 21465 |
| `0xce6ced23118edeb23054e06118a702797b13fc2f` |  | $0 | $999,565 | 8381 |
| `0x84d99aa569d93a9ca187d83734c8c4a519c4e9b1` |  | $0 | $953,105 | 6149 |
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $847,062 | $0 | 209 |
| `0x6f559dc131eb2ae5e61e7a63b4fa3765c82cc86f` |  | $386,107 | $384,871 | 100 |
| `0x690c3eebf6ee237f00fc96f9766282f096c191cc` |  | $721,817 | $0 | 0 |
| `0xd5e74de4385ef0eb1bb4db05a6a504f04d92e79d` |  | $299,710 | $299,922 | 9924 |
| `0xa8c1c98aaf99a5dfc907d61b892b2ad624901185` |  | $0 | $581,849 | 5686 |
| `0xf71fc92e2949ccf6a5fd369a0b402ba80bc61e02` | owner | $182,817 | $347,713 | 0 |
| `0x8d8404f8cca4c8834ca3cab1e54887ae47724bee` |  | $0 | $401,430 | 19735 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $389,898 | $0 | 209 |

Gave an owner most of its ETH: `0xeaf6183bab3efd3bf856ac5c058431c8592394d6` to `0xf71fc92e2949ccf6a5fd369a0b402ba80bc61e02` (2 of its 238 runs); `0xf71fc92e2949ccf6a5fd369a0b402ba80bc61e02` to `0x5811d9ff80ff4b73a8f9ba42a6082fab82e89ea7` (3 of its 70 runs).

Not the owners', by the first count: `0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c` $12,153,518, `0x25f2226b597e8f9514b3f68f00f494cf4f286491` $2,767,397, `0xce43851485f437005ef3c1821e250c4d3c53b946` $847,062, `0x690c3eebf6ee237f00fc96f9766282f096c191cc` $721,817, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $389,898, `0xe26acd332dab8c64b70dc95da74b07a5265f3387` $199,938, `0x55ac902cb75cc15288d473ed8e3e185a75b3f330` $49,987, `0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae` $14,447.

## 0xad713bd85e8bff9ce85ca03a8a930e4a38f6893d

Holds $2,355,322 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x7a558f6236af7bda35942a8c80ba978e58f44693, 0x9a8542e1ccdc64a83356528c9739593c14b4e1ab, 0x32369c32113d6a85d4b71faa40ddd048187dce79, 0x5f79e5538f1dcec506319373ff34aef859ccae07, 0x5540e5e19a48172c37d3d79523ab7737c5b2033f, 0x68f54653e535e30864a0da4686f2172664548c85, 0x81a3cb4fcaf11d55bd098175399df09fb7970501.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x57bb6a8563a8e8478391c79f3f433c6ba077c567` |  | $42,728,425 | $0 | 2227 |
| `0x1d0db695f3033875d1b6a0155c38b3ee2aed3082` |  | $0 | $39,031,502 | 837 |
| `0x7397277d829522c46f1b2169fe6456e87223044d` |  | $0 | $1,341,601 | 0 |

Gave an owner most of its ETH: `0x32369c32113d6a85d4b71faa40ddd048187dce79` to `0x7a558f6236af7bda35942a8c80ba978e58f44693` (1 of its 5 runs); `0x6b406268572f5a7220ccc8b1c3837d8f37897701` to `0x7a558f6236af7bda35942a8c80ba978e58f44693` (2 of its 5 runs).

Not the owners', by the first count: `0x57bb6a8563a8e8478391c79f3f433c6ba077c567` $31,666,966.

## 0xac78061b03cf4775c0f91848528b2342c8d4d723

Holds $2,329,109 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x168ea41c1f6bb265555dd72a94ac35c108dfbd6d` | owner | $9,063,717 | $6,734,608 | 23 |

Gave an owner most of its ETH: `0x14aca5d9d6668dad094b81621c0c3be467e49f7b` to `0x168ea41c1f6bb265555dd72a94ac35c108dfbd6d` (2 of its 13 runs); `0x168ea41c1f6bb265555dd72a94ac35c108dfbd6d` to `0x3eb9b7ba68e21d6070ff4bfb4bd5ef578691f994` (6 of its 6 runs).

Not the owners', by the first count: none.

## 0x6c913c3b0f27b477fb59d8056bd6f50930818d33

Holds $2,317,145 in priced tokens. Owners' share: 3.0%, 0.1%, 3.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1d00e9eb76e261ff333ff1eb60f2eca3ba73912b` |  | $8,997,669 | $0 | 0 |
| `0xa4ac403cd3c203470b4b700fb5d92b5d396e6db9` | owner | $5,916,042 | $258,351 | 0 |
| `0xaac533a899a591c14ba15c91d0706e1ad3f9b958` |  | $0 | $3,099,197 | 0 |
| `0xd514aed8e971a63e277d9c47e64f28fab00f586a` |  | $0 | $2,919,244 | 0 |
| `0xa487feec93442055481dbdec9672f6f7472bace4` |  | $0 | $2,237,782 | 0 |
| `0x252a9cc1532b8602c52c0ff4d4e5a212175329fe` |  | $0 | $1,799,534 | 0 |
| `0x256727581ff32a6abc12562122f921aec3a6a2fe` |  | $0 | $1,768,919 | 0 |
| `0x7d5270c6dd62faf11f6bdcacef5475f6284f750e` |  | $1,199,689 | $0 | 0 |
| `0x2e3e9b1d19679a420b8a92e6cd5acac33adde947` |  | $499,560 | $499,870 | 0 |
| `0x9482f3ce35bfa6a7446d467d79b89af4548d242d` |  | $499,700 | $0 | 0 |
| `0x35cebd17b5ab6a7a18cda0e194bb3015af084199` |  | $0 | $410,974 | 0 |
| `0x261cb643300e7edbe5ad2639c0a2c4ab1a809744` |  | $0 | $371,808 | 0 |
| `0x98b2d7fe4433a52eae0a8548030241eed83c9b16` |  | $0 | $344,241 | 0 |
| `0xeec744b1a9b6b4294fcc56c4ca4ca1e04ab53be3` |  | $0 | $324,884 | 0 |
| `0x2bea9f4ebca510470129486cfae561bc258ed528` |  | $0 | $299,922 | 0 |
| `0x381b5228ad618b2449f33e8636e7894678a64dc1` |  | $299,703 | $0 | 0 |
| `0xf1bbe8996d28e3d42cee9514627a1a100b4105ca` |  | $0 | $240,754 | 23 |
| `0x69e6d613dc8677785cce03f284df36bea400f50c` |  | $0 | $204,797 | 0 |
| `0x8557cf26211b7d28008409c361c082bc55204fc9` |  | $0 | $80,002 | 0 |
| `0x0c3e1074eec7272197af070504b2b171a272eec7` |  | $0 | $79,979 | 0 |
| `0x6291050496a946645dac79c6a1f3db9df59748f1` |  | $0 | $79,979 | 0 |
| `0x135df616aa4f521cb408d44aabf6e2c235baaa8f` |  | $0 | $39,990 | 0 |
| `0xd7d33268fab850f1b04d8b6dfc81c0d0921baaad` |  | $0 | $24,994 | 0 |
| `0xfcaa153558601170ccc4da36a4137c8d44493e8d` |  | $0 | $9,997 | 0 |

Gave an owner most of its ETH: `0xa4ac403cd3c203470b4b700fb5d92b5d396e6db9` to `0xf61dcdcae28ee6b7d51f3240e39d37679463e0fd` (49 of its 49 runs).

Not the owners', by the first count: `0x1d00e9eb76e261ff333ff1eb60f2eca3ba73912b` $8,997,669, `0x7d5270c6dd62faf11f6bdcacef5475f6284f750e` $1,199,689, `0x9482f3ce35bfa6a7446d467d79b89af4548d242d` $499,700, `0x381b5228ad618b2449f33e8636e7894678a64dc1` $299,703.

## 0x8d15f64920dda38883b0bb44129c1f660392e167

Holds $2,278,030 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa9bff538a906154c80a8dbccd229f3deddfa52d6` |  | $12,808,725 | $203,281,664 | 0 |
| `0xa29e963992597b21bcdcaa969d571984869c4ff5` |  | $52,599,492 | $0 | 0 |
| `0xc333e80ef2dec2805f239e3f1e810612d294f771` |  | $27,649,323 | $154 | 0 |
| `0x3fa51a8f70e10bce13f3012a0eabdd112cf49a2e` |  | $23,092,089 | $0 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $20,689,104 | $0 | 6889 |
| `0x870d953326d016e37b5a91632851dafe3ae9d5f4` |  | $7,854,466 | $6,637,494 | 0 |
| `0xebb3ddbd56b693744b6c82897663b2bb72248ae0` |  | $13,175,266 | $0 | 0 |
| `0x121a45465bc0b5b007e39db2a02311b1efa75842` |  | $11,631,911 | $0 | 4709 |
| `0xc098b2a3aa256d2140208c3de6543aaef5cd3a94` |  | $3,797,197 | $0 | 0 |
| `0xfa453aec042a837e4aebbadab9d4e25b15fad69d` |  | $3,740,966 | $0 | 0 |
| `0x876eabf441b2ee5b5b0554fd502a8e0600950cfa` |  | $3,540,786 | $0 | 0 |
| `0x4c8cfe078a5b989cea4b330197246ced82764c63` |  | $3,309,895 | $0 | 0 |
| `0x8bae64c2030e3e69c7e07ce2eefa9b53e79cae6a` |  | $0 | $3,078,972 | 0 |
| `0x570808ba7cf505887caed646694610882708f0e6` |  | $0 | $3,078,972 | 0 |
| `0xbcd629757983463878ca06c95944b206cddb2f17` |  | $3,078,972 | $0 | 0 |
| `0x4cce7e04f88a78dd7541ee5154e340fefce4c868` |  | $3,078,970 | $0 | 0 |
| `0x979492d838ce7949a07fef25dc576ffaf6f9e23c` |  | $3,078,967 | $0 | 0 |
| `0xad62cfb9a401d8b3d48edcca716db6be884e31c5` |  | $3,078,967 | $0 | 0 |
| `0x7653388d1aa40bf5e7c110f6b159a5fcaae9e3e8` |  | $3,078,967 | $0 | 0 |
| `0xe35bbc85abe5bd55711293c5a197354abde1f5e5` |  | $3,078,967 | $0 | 0 |
| `0x1357e67355ba350e178db140aeeb5b58a1e9ad4b` |  | $3,078,960 | $0 | 0 |
| `0x2e3618ab6a3aa3663d8f2d486a956b7194b27b49` |  | $3,078,960 | $0 | 0 |
| `0x743334cb7cde03a9b0f804c99a551e3653808213` |  | $3,078,953 | $0 | 0 |
| `0x0ccd4965c7d3046bffebe869ccd5b6afecdd72dd` |  | $3,078,946 | $0 | 0 |
| `0x098738d1c94620ff4f219fe08c8da7020216d7d6` |  | $3,078,903 | $0 | 0 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $3,046,606 | $0 | 0 |
| `0xde77476908e4b41024d669de49efe7f2d3178bdc` |  | $0 | $1,539,486 | 0 |
| `0xe3a533d5f777635dfa0b58a664676c4f9ee22e77` |  | $0 | $1,539,486 | 0 |
| `0x738caa4f293583318b535906d9067fa398a9f354` |  | $0 | $1,539,486 | 0 |
| `0xf244ff2b9b75d06caa2eedfdc47416015622d0a0` |  | $0 | $1,313,445 | 0 |

Gave an owner most of its ETH: `0xc87068a44a437e25cba161be03fff2aa7f0d8f3e` to `0xb2d2ecffa02c1dd585d70ad49f54956dc6d13659` (2 of its 106 runs); `0xa4958de9ad6982d39dd625e59977321467b1ff58` to `0xb2d2ecffa02c1dd585d70ad49f54956dc6d13659` (72 of its 106 runs); `0x699dda734f1546bade87ae7c98ad8b4362901b77` to `0x366917c33b5db91c62500c0bc93b31213630bdba` (2 of its 23 runs).

Not the owners', by the first count: `0xa29e963992597b21bcdcaa969d571984869c4ff5` $52,599,492, `0xc333e80ef2dec2805f239e3f1e810612d294f771` $27,649,169, `0x3fa51a8f70e10bce13f3012a0eabdd112cf49a2e` $23,092,089, `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $20,535,156, `0xebb3ddbd56b693744b6c82897663b2bb72248ae0` $13,175,266, `0x121a45465bc0b5b007e39db2a02311b1efa75842` $11,631,911, `0xc098b2a3aa256d2140208c3de6543aaef5cd3a94` $3,797,197, `0xfa453aec042a837e4aebbadab9d4e25b15fad69d` $3,740,966.

## 0xc15ba74898532e6c9694fe1994772f544f69bfab

Holds $2,260,398 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xd4d59a5202184fb00e604cc32e1e7c44e822d274, 0x40b46a6c2defdcfc1b6cfb667cd0c024f1ffbba9, 0x9640909bb46329f60fff98329508af87b8ba6530, 0xaa2e0c5c85acb7717e58060ab3c96d2b184ee07c, 0x4173b0e71ea1f23be5d40207032e19e474582378, 0x28bb9385a588ef4747264d19b9a9f1603591680c, 0x20a0cccaa3e9b481ccdcc640e7514ff703468d07, 0x027c9e0edc95a7b09b5d633507544defe8bc78e3.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x72aad06fe2dbe9fa0d4eff4edf6257dbccb2908f` |  | $0 | $6,009,293 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $2,650,719 | $2,728,850 | 16165 |
| `0x0fa394da27a611aad1b11a636e3dbbf7e52b3bcd` |  | $4,169,488 | $0 | 0 |
| `0x9bdbdaf240b18f79154a08f1fd46a40790775bbf` |  | $3,868,440 | $0 | 0 |
| `0x184f86ee7c85f41881bc5721a0486bba0dcff9c0` |  | $3,461,273 | $0 | 0 |
| `0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae` |  | $0 | $1,699,590 | 5176 |
| minted or burned |  | $1,023,844 | $640,133 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $0 | $999,741 | 2400 |
| `0x3cf63891928b8ceebb81c95426600a18cd59c03f` |  | $4,869 | $788,105 | 21438 |
| `0xd9a406dbc1a301b0d2ed5ba0d9398c4debe68202` |  | $739,188 | $0 | 18706 |
| `0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8` |  | $644,360 | $0 | 2400 |
| `0x9403de4457c3a28f3ca8190bfbb4e1b1cc88d978` |  | $0 | $559,557 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $366,930 | $0 | 3124 |
| `0x5108ef86cf493905bcd35a3736e4b46decd7de58` |  | $326,114 | $0 | 100 |
| `0x163407fda1a93941358c1bfda39a868599553b6d` |  | $0 | $311,273 | 100 |
| `0x8fd1d40c0ee4de80cdec8c9e9dabd19f0fd5c2cc` |  | $0 | $233,779 | 0 |
| `0xd51d2c8411173c5699fde24c8a948b09043710d6` |  | $0 | $144,134 | 0 |
| `0x0dd45ded4dda49aa1eb5c421df54b51d1201e2ab` |  | $0 | $142,463 | 0 |
| `0x666b8ebfbf4d5f0ce56962a25635cff563f13161` |  | $0 | $129,616 | 100 |
| `0xd95abd3c6cff408f7c22329540ef67e7405857b2` |  | $85,776 | $0 | 0 |
| `0x56d1570e912417ff303e5d2f79050d4b5141d46b` |  | $0 | $84,672 | 100 |
| `0x5427fefa711eff984124bfbb1ab6fbf5e3da1820` |  | $77,573 | $0 | 20574 |
| `0x3dcb7cfbb431a11cabb6f7f2296e2354f488efc2` |  | $0 | $71,382 | 100 |
| `0x242e0fa5d92a29c08bb20e2d41fc140ac85db548` |  | $0 | $57,985 | 0 |
| `0x569e29276a2c7c480c043af76f858116e4825af2` |  | $0 | $49,988 | 0 |
| `0xf83985490a6a070f64737d4a39eeec062155344a` |  | $0 | $49,987 | 0 |
| `0x35ad557587d0a644dde0e43335a32c81fa20c1a9` |  | $0 | $37,990 | 0 |
| `0x9eb73db082a0d0ef58be9ca28d658c37877789f0` |  | $37,602 | $0 | 0 |
| `0x46ddf76d4227baea98d88a2a59c9ac4b3d56f107` |  | $0 | $36,740 | 0 |
| `0x2fee231b46140486156bdafdaff128927ce5484f` |  | $0 | $34,988 | 100 |

Gave an owner most of its ETH: `0x56d1570e912417ff303e5d2f79050d4b5141d46b` to `0x9d7694627fff8bc7dacc43f57a62c5a2485511ef` (13 of its 13 runs); `0xf3579dd85f900e5b18ba01fdb5f3f397d761848a` to `0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d` (32 of its 32 runs); `0x88215a2794ddc031439c72922ec8983bde831c78` to `0xaa2e0c5c85acb7717e58060ab3c96d2b184ee07c` (1 of its 1 runs); `0x28bb9385a588ef4747264d19b9a9f1603591680c` to `0x4173b0e71ea1f23be5d40207032e19e474582378` (5 of its 5 runs); `0x7ced0c6906a35581e8d16d5aefee4a825ec09550` to `0x027c9e0edc95a7b09b5d633507544defe8bc78e3` (4 of its 4 runs).

Not the owners', by the first count: `0x0fa394da27a611aad1b11a636e3dbbf7e52b3bcd` $4,169,488, `0x9bdbdaf240b18f79154a08f1fd46a40790775bbf` $3,868,440, `0x184f86ee7c85f41881bc5721a0486bba0dcff9c0` $3,461,273, `0x5108ef86cf493905bcd35a3736e4b46decd7de58` $326,114, `0xd95abd3c6cff408f7c22329540ef67e7405857b2` $85,776, `0x5427fefa711eff984124bfbb1ab6fbf5e3da1820` $77,573, `0x9eb73db082a0d0ef58be9ca28d658c37877789f0` $37,602, `0x710477218a0cdd3e7ebf40c8b2dbea333b8db703` $12,497.

## 0x7d5fa1a59c0cb75f9e34a8ee80c79fee8ccedb16

Holds $2,190,221 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xbc1edb5c364de22ee79651549c412f87015eb48a` |  | $1,011,057 | $15 | 0 |
| `0x94da93139004708b3715417df0c88d0cfe15e50f` |  | $999,229 | $3 | 0 |
| `0x508fed0f9db173df8c7714ea076f6fd7ec4706ff` |  | $179,953 | $0 | 0 |

Gave an owner most of its ETH: `0xe679cedc945f96a3057037b94dc397ea5c71d055` to `0x3b92fedea0201320f441f54ef89b0878e4c31943` (1 of its 1 runs); `0xcb4c1633e28a4fbe8bb4276eac9a3d34875a1d2c` to `0x11083a0069911058ba08ef6e1a311447414731de` (2 of its 2 runs).

Not the owners', by the first count: `0xbc1edb5c364de22ee79651549c412f87015eb48a` $1,011,041, `0x94da93139004708b3715417df0c88d0cfe15e50f` $999,226, `0x508fed0f9db173df8c7714ea076f6fd7ec4706ff` $179,953.

## 0x22ba28b589013497c91a7f3b0f33e2732e62ff5d

Holds $2,184,791 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x5c35900f5e1e0398aa8e2330dca0f0e4962d829c.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x0c8977fe02f0f2014d8d7ba700cbbe8fd92d0b00` |  | $8,448,709 | $15,859,503 | 0 |
| `0x66679aeae32d62fefd482ff3215d171345e9ad2c` |  | $0 | $6,492,958 | 0 |
| minted or burned |  | $3,186,418 | $2,081,182 | 0 |
| `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` |  | $5,142,858 | $0 | 6889 |
| `0xf89d7b9c864f589bbf53a82105107622b35eaa40` |  | $3,362,141 | $0 | 0 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $1,625,759 | $1,636,921 | 2400 |
| `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` |  | $2,344,915 | $0 | 0 |
| `0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd` |  | $623,317 | $623,310 | 1909 |
| `0x0b925ed163218f6662a35e0f0371ac234f9e9371` |  | $606,604 | $606,549 | 2400 |
| `0x4b38896aa2a4fe20af651d68e821b37be64aca7f` |  | $545,595 | $545,595 | 100 |
| `0x6a000f20005980200259b80c5102003040001068` |  | $710,821 | $339,445 | 24562 |
| `0xab782bc7d4a2b306825de5a7730034f8f63ee1bc` |  | $1,041,065 | $0 | 0 |
| `0x18e296053cbdf986196903e889b7dca7a73882f6` |  | $951,071 | $0 | 0 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $451,283 | $452,015 | 2400 |
| `0xa39afa61fa00beef131277855002d1a1585ce69d` |  | $424,235 | $410,290 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $546,862 | $249,002 | 16165 |
| `0x6131b5fae19ea4f9d964eac0408e4408b66337b5` |  | $0 | $720,103 | 18652 |
| `0x911a055fdcce4d8c6d2b06d44b7dcbdd526377e3` |  | $0 | $703,907 | 0 |
| `0xd2674da94285660c9b2353131bef2d8211369a4b` |  | $674,927 | $0 | 0 |
| `0x5e8c8a7243651db1384c0ddfdbe39761e8e7e51a` |  | $295,297 | $295,297 | 2400 |
| `0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0` |  | $0 | $585,986 | 6492 |
| `0x651641299c7ec0aa44ad7ed9b7e12702fed2022f` |  | $518,650 | $0 | 0 |
| `0x111111125421ca6dc452d289314280a0f8842a65` |  | $464,158 | $0 | 24294 |
| `0x111116056ad60f0f4fb52d60852f9acd2fafca11` |  | $0 | $461,184 | 22545 |
| `0x8f10b468b06c6fd214b65f87778827f7d113f996` |  | $457,709 | $0 | 13529 |
| `0xa1abfa21f80ecf401bd41365adbb6fef6fefdf09` |  | $446,258 | $0 | 0 |
| `0x62425cd6bdcb6bfe51558ea465b063486b70dc9f` |  | $405,055 | $0 | 0 |
| `0x8fa129f87b8a11ee1ca35abd46674f8b66984d4a` |  | $396,594 | $0 | 0 |
| `0xad85405cbb1476825b78a021fa9e543bf7937549` |  | $363,307 | $0 | 0 |
| `0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8` |  | $168,620 | $168,619 | 2400 |

Gave an owner most of its ETH: `0xb24c9eccd52e6aee8c5099f217662f546713c069` to `0x93a3ef00c8fe6c22957f4f0590ab64dc9cdbbac8` (3 of its 60 runs); `0x8da3547931fee5f11c8ed8efc5766cb5d1dbdab4` to `0x93a3ef00c8fe6c22957f4f0590ab64dc9cdbbac8` (56 of its 60 runs).

Not the owners', by the first count: `0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43` $5,124,542, `0xf89d7b9c864f589bbf53a82105107622b35eaa40` $3,362,141, `0x260b364fe0d3d37e6fd3cda0fa50926a06c54cea` $2,344,915, `0xab782bc7d4a2b306825de5a7730034f8f63ee1bc` $1,041,065, `0x18e296053cbdf986196903e889b7dca7a73882f6` $951,071, `0xd2674da94285660c9b2353131bef2d8211369a4b` $674,927, `0x651641299c7ec0aa44ad7ed9b7e12702fed2022f` $518,650, `0xa1abfa21f80ecf401bd41365adbb6fef6fefdf09` $446,258.

## 0x825ff1d1f6abafea49e1a4583f359e12e5d6f181

Holds $2,172,747 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xb7437c41d9cf62ff3a226833c480eab4c8601ae1` | owner side | $2,172,743 | $0 | 0 |

Gave an owner most of its ETH: `0xb7437c41d9cf62ff3a226833c480eab4c8601ae1` to `0xf0cc471a927220d6ca8109492ef3e48319bdb1d6` (3 of its 3 runs).

Not the owners', by the first count: none.

## 0xd75c8f23c850da92f224d7e87e130b9ba5e3163d

Holds $2,169,797 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x65388bd906beb005ca7a07ad90278497e4e5cad9, 0xfdfae384234507038342fc7c12c6425a66dcc9e0.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2262ddf294e5c91bc740a31355a4abac17ba69bf` |  | $4,522,693 | $0 | 23 |
| `0xda615611239dbef608a16457b42b433512dc13ac` |  | $0 | $302,158 | 0 |
| `0xd7c1dec5e5d1b17b4e1c50afba9966179541e5c1` |  | $0 | $285,714 | 0 |
| `0x0b4cb09af4b596ee4e0256d8255e7d75bccfa50c` |  | $0 | $285,015 | 0 |
| `0x45581afc002cb6823f4b0150e5af426eb521fe55` |  | $0 | $276,440 | 0 |
| `0x228a8d58d48519bf2f239b8022608b46693270a7` |  | $0 | $276,434 | 0 |
| `0x8cd7ddf2c8bfb07cb25d45e6abbb19019b5e3aa7` |  | $0 | $223,142 | 0 |
| `0x9effa88fd72af78a3ea8e614732b546f4921cfe3` |  | $0 | $223,141 | 0 |
| `0x013b24aa3fc54d58042bf71900b6602e42fd612f` |  | $0 | $223,102 | 0 |
| `0x96db7d21107378a3cfb18f21413a872531eb35a8` |  | $0 | $221,115 | 0 |
| `0x37bd0268ebc36e79747dafa0a1122e73db322642` |  | $0 | $130,241 | 0 |
| `0x944a78c5063e9c025539e44a9238c6fff43a1e9f` |  | $107,853 | $0 | 23 |
| `0x796188d050658c704084398c1b7c6c21b49cc5cb` |  | $0 | $7,170 | 0 |
| `0xf2212be2f1a6ec4ba62ed3fff68004027ce34bf6` |  | $0 | $6,967 | 0 |

Gave an owner most of its ETH: `0x91b22f299c5f5399f19f1694597f01866ed3f5e3` to `0x14e4d0daa48b4fb5a72025096973e0862d08f2f5` (20 of its 20 runs); `0x3fd70e9c965e393e032bf84a277cda914471f1b9` to `0x65388bd906beb005ca7a07ad90278497e4e5cad9` (1 of its 1 runs).

Not the owners', by the first count: `0x2262ddf294e5c91bc740a31355a4abac17ba69bf` $4,522,693, `0x944a78c5063e9c025539e44a9238c6fff43a1e9f` $107,853.

## 0x92e4629a4510af5819d7d1601464c233599ff5ec

Holds $2,163,216 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x3300f198988e4c9c63f75df86de36421f06af8c4` |  | $25,055,171 | $0 | 2085 |
| minted or burned |  | $6,489,833 | $5,117,083 | 0 |
| `0x19891541842162ad4311f14055e7221406213d67` |  | $0 | $8,889,639 | 100 |
| `0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847` |  | $0 | $6,654,192 | 100 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $0 | $6,255,830 | 170 |
| `0xd5ff8bdef23fc3c8ff6815c6b4051f9809c877a5` |  | $0 | $3,999,229 | 0 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $3,686,584 | 2972 |
| `0xf057afeec22e220f47ad4220871364e9e828b2e9` |  | $3,654,970 | $0 | 100 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $3,527,931 | $0 | 0 |
| `0xdfbc82d27aa60e9f55bdfe043a881c18520b71f1` |  | $0 | $1,383,406 | 100 |
| `0x28cb0a37b83445b381fc5c131f49973be62c7759` |  | $1,199,690 | $0 | 100 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $999,741 | $0 | 209 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $616 | $588,876 | 16165 |
| `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` |  | $485,512 | $0 | 100 |
| `0xeaef8fb615a7d5ab6a356dec0549fd749460e970` |  | $0 | $424,918 | 100 |
| `0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a` |  | $299,952 | $10 | 100 |
| `0xbebc44782c7db0a1a60cb6fe97d0b483032ff1c7` |  | $100,070 | $100,074 | 21199 |
| `0xc0c3cdc28faf24067ba517a5dfcb2311c85938ed` |  | $0 | $144,962 | 0 |
| `0x941e65bba6d5ff9f2c5005e1bb283ad5273adea8` |  | $0 | $144,912 | 0 |
| `0x777a1a4d4a1b9a166f4cd96421bc051cac67ad69` |  | $0 | $125,967 | 0 |
| `0x34327b5dcedc2501d7b15a8a289bf08334068a0f` |  | $0 | $122,968 | 100 |
| `0xf83b285456810b9cf787a76ab3e909a67e9a33aa` |  | $0 | $115,620 | 0 |
| `0x613c297a2975fc9893725560aa4ee3107d46022d` |  | $0 | $106,602 | 0 |
| `0x1e37955fa16efd93a131f4464bb5f18527aca596` |  | $0 | $99,974 | 0 |
| `0x09ddb1031a31ac82ef276ab8ea67c0941ef27c02` |  | $0 | $99,974 | 0 |
| `0xc0d0b4b56e027e5c17c097df31a057acf0961d8e` |  | $0 | $99,901 | 0 |
| `0x840b26c96cccdde60d15b8979ebbc75560267034` |  | $0 | $89,977 | 0 |
| `0xcd531ae9efcce479654c4926dec5f6209531ca7b` |  | $89,977 | $0 | 0 |
| `0x41626ba92c0c2a1ad38fc83920300434082b1870` |  | $0 | $79,985 | 0 |
| `0x09b1f8f5a029516c478c482b712cbdc81b3b097e` |  | $0 | $74,984 | 23 |

Gave an owner most of its ETH: `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` to `0xcd36f55ec7df25bc454af331539bc972b2329705` (65 of its 65 runs); `0xcd36f55ec7df25bc454af331539bc972b2329705` to `0xeac3ffe16da735e50237deaa85694d586019e8b7` (32 of its 32 runs); `0x8dbc9ba71c340f00518f29fad98f5e9f7fd1d5cb` to `0xe8a31cda649efeef42283f0c9b42faa5f0857724` (1 of its 1 runs); `0xe755f8236a63025e34f018ba8f67ae0e61a66b14` to `0x1172a59c7c96de47ac7b58d31328b9417362ad80` (23 of its 85 runs).

Not the owners', by the first count: `0x3300f198988e4c9c63f75df86de36421f06af8c4` $18,231,361, `0xf057afeec22e220f47ad4220871364e9e828b2e9` $3,654,970, `0x28cb0a37b83445b381fc5c131f49973be62c7759` $1,199,690, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $999,741, `0x3c5142f28567e6a0f172fd0baaf1f2847f49d02f` $485,512, `0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a` $299,942, `0xcd531ae9efcce479654c4926dec5f6209531ca7b` $89,977, `0x6fe588fdcc6a34207485cc6e47673f59ccedf92b` $50,098.

## 0x3da767e41e159a96a3e3b409c2f4f6f60599e230

Holds $2,158,016 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xcedca8181decd04edf158c1fb83ea17556ac85f2` |  | $2,755,888 | $0 | 0 |
| `0x9af852462d8c61fbe4f42b631b8baf81710d2606` |  | $0 | $562,361 | 0 |
| `0x1e4e5a271067090c639d858429835d99422a1155` |  | $0 | $29,970 | 0 |
| `0x35aba16510685678d9e7dbf8e54b73d34767ace6` |  | $0 | $5,550 | 0 |

Not the owners', by the first count: `0xcedca8181decd04edf158c1fb83ea17556ac85f2` $2,755,888.

## 0x79e2923ffc2d8164728b671ebd4af725f62b9da2

Holds $2,147,872 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x1fccc097db89a86bfc474a1028f93958295b1fb7, 0xdf000240e04f0dc445611b52c322a48742e26923.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x652d96a7f2fe3a0fc727b2e81f7215a861d82609` |  | $2,147,872 | $1 | 0 |

Gave an owner most of its ETH: `0x8589d31245e868a1379547016b0dcf2ae4abffcd` to `0x1fccc097db89a86bfc474a1028f93958295b1fb7` (1 of its 1 runs).

Not the owners', by the first count: `0x652d96a7f2fe3a0fc727b2e81f7215a861d82609` $2,147,872.

## 0x51e509e457dbdee47dd7d062a3ef61202c3317b6

Holds $2,144,666 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x145f63b0a41dc0e816bd20edfd2e8c1dce5d74ab` |  | $99,168,821 | $0 | 0 |
| `0x8406661650e71874f3a99403dd10c9f3730f76e5` |  | $75,507,234 | $0 | 0 |
| `0xe89261b3053f06db103c9f81764f952e028e1a5b` |  | $0 | $55,673,025 | 45 |
| `0xb470a3e2af122bf45c259b2f46e9144d9d9c434f` |  | $0 | $39,974,403 | 0 |
| `0xd28602cda470431edfea3c2ddd5fa364166db707` |  | $0 | $22,416,192 | 45 |
| `0x50a3a8e197d25283a2037b5faacfa2aa13f318c3` |  | $19,414,617 | $0 | 0 |
| `0xd15d022c18f31b265e87661eae96bf5e3f2506f0` |  | $0 | $16,567,984 | 100 |
| `0x43720ed4a9aff82746cb82f3e7a31c625c9bfd04` |  | $0 | $3,545,365 | 100 |
| `0xef55f440af4e1e0a76a3f871aeb16544ff356b1b` |  | $2,735,452 | $0 | 0 |
| `0xf655fe97250f827b6a5229913f7365724c6c6a2d` |  | $1,505,427 | $0 | 0 |
| `0xd12ba36ba10b027179b5c690216c8f20305cbd65` |  | $0 | $999,742 | 0 |
| `0xdcc00ccec811c0c2745044ae9559bda4edc4cc38` |  | $0 | $754,828 | 0 |
| `0x654de8a1b6f2b2f8de8c32b7b5b50d401d3fc897` |  | $752,728 | $0 | 0 |
| `0x81f5c897b8c40fc741dd8b529d9e640ed8b4420f` |  | $45,988 | $676,751 | 0 |
| `0xbd5032f48b42efc70d5c4fd8848c21674c45fb95` |  | $0 | $651,893 | 0 |
| `0x75b9b3e6771c39fb830ef400c1375070059d176c` |  | $0 | $616,878 | 0 |
| `0xc5e37608dc62dff12def4f66f7272b5919e1eae3` |  | $0 | $611,880 | 0 |
| `0xadc584eebd2c3af1910d4df6d8e732c7301b1a82` |  | $0 | $521,519 | 0 |
| `0x88bb9412a382af834eb87d0aa3e207ba13d78768` |  | $0 | $516,530 | 0 |
| `0x8923bd41c361b0eace2697d597a179dc8f8a1184` |  | $0 | $516,499 | 0 |
| `0xa930723d9e0fc84f1cf593f0a51fe22304341ef0` |  | $0 | $501,464 | 0 |
| `0x762bfafb4153d76de1f460461f98a5c3bc1f1886` |  | $0 | $478,442 | 0 |
| `0x11b3b318cc162694a3cdd5fad3d5b5ebe08a8b52` |  | $0 | $471,386 | 0 |
| `0x6aab00e5534c9ef5cb50fc7f51df57bd223f05f4` |  | $0 | $466,386 | 0 |
| `0x1c0ea47c2bf5e0adc703e3fe3f8bcf813300bf4f` |  | $0 | $466,303 | 0 |
| `0xd42c320e193f47803c77f898f2ca4b4089ca8da1` |  | $0 | $462,880 | 45 |
| `0x19ca6e85a1f9ee46aed4a615126a16bf8a98d9cd` |  | $0 | $451,351 | 0 |
| `0xc5623a1409873b45f1a78fb8a37a45f0d131fa7d` |  | $0 | $451,346 | 0 |
| `0x4f850b385d2600e3cc2ce3e40efb818fcbbfd81e` |  | $0 | $451,315 | 0 |
| `0xaab0c97ead7b715e831befb9ce963e0579dab20f` |  | $0 | $451,266 | 0 |

Gave an owner most of its ETH: `0xf132e472df6aa505aa5218ecf9839bfb2326b9e5` to `0x632f6514f3f8fb3fa3d583532d9d90c19f858b5f` (32 of its 534 runs); `0x92e62ade93a765a6b5f667d9c7f01f42b3b5470a` to `0x632f6514f3f8fb3fa3d583532d9d90c19f858b5f` (222 of its 534 runs); `0x071ef811f17057be47d92495a1da28d6b02f624a` to `0x92e62ade93a765a6b5f667d9c7f01f42b3b5470a` (5 of its 60 runs); `0x632f6514f3f8fb3fa3d583532d9d90c19f858b5f` to `0x92e62ade93a765a6b5f667d9c7f01f42b3b5470a` (34 of its 60 runs); `0xa1286d6a3373755a0672fa80ab4457166835b377` to `0xd1dd74ddbdd3bccac342c3ce88bcedd4f5365b13` (34 of its 271 runs).

Not the owners', by the first count: `0x145f63b0a41dc0e816bd20edfd2e8c1dce5d74ab` $99,168,821, `0x8406661650e71874f3a99403dd10c9f3730f76e5` $75,507,234, `0x50a3a8e197d25283a2037b5faacfa2aa13f318c3` $19,414,617, `0xef55f440af4e1e0a76a3f871aeb16544ff356b1b` $2,735,452, `0xf655fe97250f827b6a5229913f7365724c6c6a2d` $1,505,427, `0x654de8a1b6f2b2f8de8c32b7b5b50d401d3fc897` $752,728, `0x82b3e30d22ac5a9002e9f30f15429e9617f06ee6` $280,301, `0x30238b895c21fb98d8f776ebbfa7a149d6d1d01e` $70,396.

## 0xf2beb771e75a19bd5e308609be7a2d65da27b6ce

Holds $2,201,561 in priced tokens. Owners' share: 3.3%, 3.7%, 2.4%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| minted or burned |  | $3,704,457 | $2,216,728 | 0 |
| `0x43cad7f807a53fa6fecf19135a667cc1d27c443e` |  | $4,032,933 | $0 | 100 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,757,817 | $1,241,146 | 16165 |
| `0xb9a9d0f43d6094cd1645f25a3ebf9a4ba447264b` |  | $170,991 | $2,255,706 | 100 |
| `0x37305b1cd40574e4c5ce33f8e8306be057fd7341` |  | $1,766,953 | $0 | 0 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $1,564,135 | $0 | 170 |
| `0xa188eec8f81263234da3622a406892f3d630f98c` |  | $0 | $1,564,135 | 2972 |
| `0xae7ab96520de3a18e5e111b5eaab095312d7fe84` |  | $0 | $1,494,854 | 1035 |
| `0xf86141a5657cf52aeb3e30ebcca5ad3a8f714b89` |  | $0 | $1,261,179 | 2733 |
| `0x889edc2edab5f40e902b864ad4d7ade8e412f9b1` |  | $330,989 | $329,412 | 2497 |
| `0x66a9893cc07d91d95644aedd05d03f95e1dba8af` |  | $471,579 | $0 | 19499 |
| `0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c` |  | $228,053 | $225,814 | 2400 |
| `0x93e5fdea32f4533946f0840938e533b22dc586bd` | owner side | $105,050 | $232,450 | 23 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $327,141 | 3124 |
| `0x23878914efe38d27c4d67ab83ed1b93a74d4086a` |  | $140,029 | $135,829 | 2400 |
| `0x427bdc452721f259a8326a5c4c2e885ece3cd3ab` |  | $15,391 | $247,820 | 0 |
| `0xa8bc31a181d55cdaa136d0d21119152047aa931f` |  | $0 | $259,933 | 0 |
| `0xd0a61f2963622e992e6534bde4d52fd0a89f39e0` |  | $0 | $242,035 | 3693 |
| `0xbc65ad17c5c0a2a4d159fa5a503f4992c7b545fe` |  | $0 | $199,948 | 163 |
| `0x53ca722a3486423ddb21a66d29c6c3b44cda56d6` |  | $164,786 | $0 | 0 |
| `0xcb6dbe2441d13350bca9f8e85effaa7f2f2fc80e` |  | $0 | $120,969 | 23 |
| `0x56534741cd8b152df6d48adf7ac51f75169a83b2` |  | $0 | $89,330 | 22142 |
| `0xe2e7a17dff93280dec073c995595155283e3c372` |  | $42,983 | $42,976 | 163 |
| `0xe395f95f54908675bf175d077d64ffe70238a040` |  | $0 | $76,980 | 23 |
| `0x9a772018fbd77fcd2d25657e5c547baff3fd7d16` |  | $0 | $35,408 | 22142 |
| `0x4585fe77225b41b697c938b018e2ac67ac5a20c0` |  | $0 | $33,197 | 22142 |
| `0x99ac8ca7087fa4a2a1fb6357269965a2014abc35` |  | $0 | $30,351 | 22142 |
| `0x000000000004444c5dc75cb358380d2e3de08a90` |  | $0 | $19,038 | 24009 |
| `0x08b6bd82080fc66de059e259991923232f94b859` |  | $3,077 | $0 | 100 |
| `0xb596b15fe2d06075347198a32041318922146bc4` |  | $3,066 | $0 | 100 |

Gave an owner most of its ETH: `0x93e5fdea32f4533946f0840938e533b22dc586bd` to `0x1e703c5744f783306bf5c784be9e94138d9a1c33` (105 of its 105 runs).

Not the owners', by the first count: `0x43cad7f807a53fa6fecf19135a667cc1d27c443e` $4,032,933, `0x53ca722a3486423ddb21a66d29c6c3b44cda56d6` $164,786, `0x08b6bd82080fc66de059e259991923232f94b859` $3,077, `0xb596b15fe2d06075347198a32041318922146bc4` $3,066.

## 0xa8ce33317718afdb403c93c9b583d1a5ba3edee0

Holds $2,107,735 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x130463c8c0a1ab771f89437a970f217ece1ae8a5` |  | $3,350,424 | $0 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $2,996,714 | $0 | 0 |
| `0x9696f59e4d72e237be84ffd425dcad154bf96976` |  | $2,628,505 | $0 | 0 |
| `0xca41a5f66d9895605608f55d4b071a8e172d481b` |  | $999,010 | $999,741 | 100 |
| `0x21a31ee1afc51d94c2efccaa2092ad1028285549` |  | $1,927,275 | $0 | 0 |
| `0x28c6c06298d514db089934071355e5743bf21d60` |  | $1,329,660 | $0 | 0 |
| `0x94b5f4253ee3af182cfb463f186859d9a1978441` | owner | $0 | $1,054,449 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $1,034,527 | $0 | 0 |
| `0x0c3195a5998514ccfbbfafb2efb823d27e0acd16` |  | $0 | $1,015,718 | 0 |
| `0x97c55d7c0dbb92cf2a83e68ecb6d30850e7cc143` |  | $0 | $999,010 | 0 |
| `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` |  | $915,487 | $0 | 209 |
| `0x3307b1090323a2b09d4b233786ade155e995f48f` |  | $899,109 | $0 | 0 |
| `0xc0e43ddb8d74c7e051e9dd7abf3ba24ec7da5a48` |  | $849,158 | $0 | 0 |
| `0x2faf487a4414fe77e2327f0bf4ae2a264a776ad2` |  | $809,786 | $0 | 0 |
| `0x20624690bddc3bcdec0a51d2f217bd5b1fc17380` |  | $0 | $726,909 | 0 |
| `0xe5d57b3546663edeca885cf5e4e4fc318cc51168` |  | $0 | $609,710 | 100 |
| `0x7f2dd75d972ea38757d0aae0c166b5450aa345a3` |  | $0 | $608,097 | 0 |
| `0x191745be650de8a58011e023adb80e120f660829` |  | $0 | $566,926 | 0 |
| `0xb224228b0fe71cebf95ee25339166cd626759b52` |  | $0 | $499,505 | 0 |
| `0xf45bbee696e479e20d0392c9c4f0096e08b0fd3e` |  | $0 | $474,449 | 0 |
| `0x9bd9da2c5e4c7ca5d81a9c5d5dfb42e64c4466ef` |  | $0 | $401,082 | 100 |
| `0xdc2f48f5b303d7412aa5ab8e02a178534b560a18` |  | $179,953 | $199,948 | 0 |
| `0xd352ecf29e187543199989ebc6c432bd3206853e` |  | $0 | $365,671 | 0 |
| `0xa9460e265e7a81bcd0bd15cca071490e2cbd9089` |  | $0 | $359,644 | 0 |
| `0x7a040a52331b321212e57fb49a4bb97b3f5782a4` |  | $349,836 | $0 | 0 |
| `0xf24c3581ceb1f8bf573b880556c19343a06d6922` |  | $0 | $340,658 | 0 |
| `0x5e31010e12f2142acb6a592614cfbee47636e4c5` |  | $0 | $318,168 | 0 |
| `0x121f53567139153641850e5d18c0766caa6842c0` |  | $0 | $304,745 | 0 |
| `0x170e385f95fe551ba82c93853266ca942eb1f2be` |  | $299,922 | $0 | 0 |
| `0xfa7371ff70ff3564c1b1ffe2b91b46bf602b50e7` |  | $0 | $299,703 | 0 |

Gave an owner most of its ETH: `0xe78b47fb14801ac35051e76da1cbd24185746a11` to `0x86559542869a59b727207453d4ed99682ca437cf` (50 of its 461 runs); `0xabb8188b9ea5769d4dafcf5e8509f51ef32b3b8d` to `0x86559542869a59b727207453d4ed99682ca437cf` (164 of its 461 runs); `0x36918ea141ab7c69d59e0fc1faff290d92500f87` to `0xab19246acddb34c10d3aea72fc9b9c076ae45586` (3 of its 25 runs).

Not the owners', by the first count: `0x130463c8c0a1ab771f89437a970f217ece1ae8a5` $3,350,424, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $2,996,714, `0x9696f59e4d72e237be84ffd425dcad154bf96976` $2,628,505, `0x21a31ee1afc51d94c2efccaa2092ad1028285549` $1,927,275, `0x28c6c06298d514db089934071355e5743bf21d60` $1,329,660, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $1,034,527, `0xee7ae85f2fe2239e27d9c1e23fffe168d63b4055` $915,487, `0x3307b1090323a2b09d4b233786ade155e995f48f` $899,109.

## 0xa394577e7293d6f919477f295777ac5547e4b1ff

Holds $2,101,620 in priced tokens. Owners' share: 84.0%, 84.0%, 84.0%. Former owners: 0x8ba4623f3d1096ed342529cf14d8edfb66eafa25.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x67cc0809c5fd43a63f6dac0b341b4de2a190b0fd` | owner | $7,621,230 | $0 | 0 |
| `0xb3ddea66157eb387983e60fde54866640ee564be` |  | $0 | $2,997,050 | 0 |
| `0x9b389fbf603c1c8bdce0d9a5a51440ab04567cec` |  | $0 | $2,146,473 | 0 |
| `0xc6c238ddf7c3da162bb916fe1ebf3230df4e6062` |  | $0 | $1,498,530 | 45 |
| `0x56534741cd8b152df6d48adf7ac51f75169a83b2` |  | $433,640 | $433,640 | 22142 |
| `0xd193933337901aca93139fbeafe80dc23a9c392f` |  | $787,580 | $0 | 0 |
| `0x18e31f87b1c7a7e0cad7151215fddb9109b15610` |  | $0 | $555,877 | 0 |
| `0xc34d1a73b9181f6eae01917186cad70a77ebb7cc` | owner side | $545,702 | $0 | 0 |
| `0xd78d199f8c402e7b5cc2abe278df0412400a3bae` |  | $336,965 | $0 | 18148 |
| `0x6cc8dcbca746a6e4fdefb98e1d0df903b107fd21` |  | $7,135 | $0 | 0 |

Gave an owner most of its ETH: `0xc34d1a73b9181f6eae01917186cad70a77ebb7cc` to `0x227982fac9e83ee495394ea22ae89019f26a49cf` (8 of its 8 runs).

Not the owners', by the first count: `0xd193933337901aca93139fbeafe80dc23a9c392f` $787,580, `0xd78d199f8c402e7b5cc2abe278df0412400a3bae` $336,965, `0x6cc8dcbca746a6e4fdefb98e1d0df903b107fd21` $7,135.

## 0xb1feb2f07356cb9e440ce83988d88a36e5e85912

Holds $2,081,021 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: 0xc43f96a61942764de3351b112b896e7a0035775a.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x102cd2e4077c8f3717ac96a853b1c4c3e6178563` | owner side | $2,864,712 | $21,941 | 0 |
| `0x4bd23b4c092c60d5878c83e96b78de4047e2510a` |  | $0 | $749,806 | 0 |
| `0x2aaf0d97288940dfc555cefe4e6af6581b752fa2` |  | $0 | $11,944 | 0 |
| `0xc43f96a61942764de3351b112b896e7a0035775a` | former owner | $870 | $870 | 0 |

Gave an owner most of its ETH: `0x102cd2e4077c8f3717ac96a853b1c4c3e6178563` to `0xc43f96a61942764de3351b112b896e7a0035775a` (6 of its 8 runs).

Not the owners', by the first count: none.

## 0xeb7861c5c419e177631da3aec97b47f60a8b7871

Holds $2,073,531 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xce43851485f437005ef3c1821e250c4d3c53b946` |  | $1,149,702 | $0 | 209 |
| `0xd9188a1f280d81558ec2c9879800163dfc02aa51` |  | $415,661 | $0 | 0 |
| `0xf3e9fdd1ae54e5ad88ee540855f83cf3918f4385` |  | $307,897 | $0 | 0 |
| `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` |  | $200,133 | $0 | 0 |

Gave an owner most of its ETH: `0x8764d179ae878bd954d58c33ea97f04d6ebb832c` to `0xa890ca5102e64f2b2a847b164e6c0023a3d157a3` (1 of its 1 runs).

Not the owners', by the first count: `0xce43851485f437005ef3c1821e250c4d3c53b946` $1,149,702, `0xd9188a1f280d81558ec2c9879800163dfc02aa51` $415,661, `0xf3e9fdd1ae54e5ad88ee540855f83cf3918f4385` $307,897, `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` $200,133.

## 0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9

Holds $2,064,081 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xd5bd05eb42ec1c981b5de077b950ef09f46a648d, 0x5e8420a1e3aa2a57653256509bf6be26088649de, 0xc5c896d3c5ff2cfe0d9d645356b40668afa3817e, 0x87c8de749df2e8f79e92c91f0042e62f13d33945, 0x4e1f823f6aa7204be6f8045a7739ffd897df7ae8, 0x199b51f2c5f3d0de5d302e6ff11cd454225075d5.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x32e7ff3a316c2764e00a85336538b92b1baed3c2` |  | $7,296,866 | $0 | 100 |
| `0x53a3e447dde448c0846c8dc78ef1b4d0485ce13a` |  | $0 | $3,773,157 | 0 |
| `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` |  | $3,773,157 | $0 | 0 |
| `0x221269d755ae271aa22cbb061d4ba5ff8770bbcf` |  | $0 | $2,299,404 | 100 |
| `0x6e57181d6b4b7c138a6f956ad16daf4f27fc5e04` |  | $0 | $549,858 | 0 |
| `0xc6aec68dd6272efcbc74fb5308fe7f070437465e` |  | $0 | $399,161 | 0 |
| `0xe0fe88fe291c05f417da9e5efd03bbedd63859e2` |  | $0 | $309,668 | 0 |
| `0x1b8c07350224eff561ff24a59958b230f78ed812` |  | $0 | $249,752 | 0 |
| `0xbaf1821963f682db4f14285b124468a4dfc1e122` |  | $0 | $179,963 | 100 |
| `0x2e4cc3b827b78ca4ada6462e98be12ba58ba4a82` |  | $0 | $179,812 | 0 |
| `0xa6e8772af29b29b9202a073f8e36f447689beef6` |  | $0 | $94,975 | 100 |
| `0xa0f42c785a038dd82f6578d21a049c946b2dd4d4` |  | $0 | $90,037 | 0 |
| `0x796f09c9667a49bdb2bac2c8f1c2ee3c7576a93f` |  | $0 | $79,832 | 0 |
| `0x59f2ec9dc5c02d66bd7bd86ca4f68fed83aad2c4` |  | $0 | $74,981 | 100 |
| `0x3dcb7cfbb431a11cabb6f7f2296e2354f488efc2` |  | $0 | $71,691 | 100 |
| `0x524197832b71580880bc3c025e200617a0f1fa05` |  | $0 | $69,982 | 100 |
| `0xe37da2d07e769b7fcb808bdeaeffb84561ff4eca` |  | $0 | $63,964 | 100 |
| `0xe83a7861e0dd1187826ba2ef4eba2216c407bb4c` |  | $0 | $59,984 | 100 |
| `0x9926769e853e55a813bc420531a8c2fb34abb99c` |  | $0 | $59,984 | 0 |
| `0x6b2484ec28b6e21208420b74dd94468e6419bd73` |  | $0 | $58,435 | 45 |
| `0x0e89ad5eb8d6419782f6250a60257725a0d4e8da` |  | $0 | $51,987 | 23 |
| `0x8f0f345c908c176fc829f69858c3ad6fdd3bee9a` |  | $0 | $49,987 | 0 |
| `0x8e15eb650acfaab2fd1d4099549ccb268d9723a2` |  | $0 | $49,970 | 0 |
| `0xe1ca83d92317e4cfb506a1d12e82bf52ab597a10` | owner | $0 | $43,989 | 0 |
| `0xcc4138615108c285b8a20d90ed71a448cdee01cb` |  | $40,343 | $0 | 0 |
| `0x1e789eafaaa1eeea49b9008b8f18cb536a26d545` |  | $0 | $35,241 | 0 |
| `0x2d5a450830b1783d231afb1ada64f5178328d4d6` |  | $0 | $34,991 | 100 |
| `0xe482a34768fe7aa89f6bc6a912988ec829e3548a` |  | $0 | $24,134 | 0 |
| `0x7291a5aa55886900c460bf4366a46820f40476fb` |  | $0 | $10,266 | 100 |
| `0xa683ed57e43de4daf2cd9505157049a172ea8140` |  | $0 | $9,997 | 0 |

Gave an owner most of its ETH: `0x199b51f2c5f3d0de5d302e6ff11cd454225075d5` to `0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552` (3 of its 3 runs); `0xeaba5420f26afe5134f216818aa89d7e399170af` to `0xd5bd05eb42ec1c981b5de077b950ef09f46a648d` (1 of its 1 runs).

Not the owners', by the first count: `0x32e7ff3a316c2764e00a85336538b92b1baed3c2` $7,296,866, `0x3d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232` $3,773,157, `0xcc4138615108c285b8a20d90ed71a448cdee01cb` $40,343.

## 0xb19f8bb3d37cb0b8c4c7f3019fa7ba83aa44e295

Holds $2,051,979 in priced tokens. Owners' share: 83.8%, 100.0%, 12.4%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x89463e22e98ca1f241c474e170255b4fd25cc167` | owner | $2,470,178 | $4,995,150 | 0 |
| `0x9564a1ddedda2e394cc95bb9845f7fca14734207` |  | $5,054,476 | $0 | 0 |
| `0xd4f72de6199fc2c40bdcbede296691441c405ab4` |  | $0 | $1,538,672 | 0 |
| `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` |  | $1,479,347 | $0 | 0 |
| `0x8f638e3181dfce70b19c777ea999388d79b79539` |  | $0 | $1,146,857 | 0 |
| `0xa1abfa21f80ecf401bd41365adbb6fef6fefdf09` |  | $356,553 | $0 | 0 |
| `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` |  | $202,763 | $0 | 0 |
| `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` |  | $169,343 | $0 | 0 |

Not the owners', by the first count: `0x9564a1ddedda2e394cc95bb9845f7fca14734207` $5,054,476, `0xdfd5293d8e347dfe59e90efd55b2956a1343963d` $1,479,347, `0xa1abfa21f80ecf401bd41365adbb6fef6fefdf09` $356,553, `0x56eddb7aa87536c09ccc2793473599fd21a8b17f` $202,763, `0x1ab4973a48dc892cd9971ece8e01dcc7688f8f23` $169,343.

## 0x82c4e45148b055de903b4c8f3980dcce9180f846

Holds $2,042,462 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` |  | $1,999,690 | $0 | 209 |
| `0x2cc9a42048dfa08c67a3f1abff02e79fa8bccbcf` |  | $42,783 | $0 | 0 |

Not the owners', by the first count: `0x2744dfd9898f0babbc570cc594bbbc84b487a22b` $1,999,690, `0x2cc9a42048dfa08c67a3f1abff02e79fa8bccbcf` $42,783.

## 0x506bf5765f67eb3a5b8ab1419853cb87171509ff

Holds $2,037,853 in priced tokens. Owners' share: 11.3%, 11.3%, 11.3%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51` |  | $2,642,498 | $599,406 | 100 |
| `0xb8356a14e2610315f4d6604c71738c7f2ef7aa2a` |  | $0 | $799,208 | 0 |
| `0x2819c144d5946404c0516b6f817a960db37d4929` |  | $349,753 | $0 | 0 |
| `0x7df25ed19086f00e0539c7c9a2a6234e0689905e` | owner | $229,772 | $0 | 0 |
| `0x4a7d3de6aaa39528bfee8d55c83fe25667ef3367` |  | $137,569 | $0 | 0 |
| `0x1cd6009f6540cc8c94204f15ace0cdce6c43ec47` |  | $76,974 | $0 | 0 |

Not the owners', by the first count: `0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51` $2,642,498, `0x2819c144d5946404c0516b6f817a960db37d4929` $349,753, `0x4a7d3de6aaa39528bfee8d55c83fe25667ef3367` $137,569, `0x1cd6009f6540cc8c94204f15ace0cdce6c43ec47` $76,974.

## 0xf22af478de03f7c9fea3a02e4d2d658f4228318d

Holds $2,015,274 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x067823401127ca6647481c68011805b90d42231e, 0x34b6ca118e1e665ff4583c39615d864ad2c19c7a.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x4905288e14f8f8ad21fa1662943475ccd2072651` |  | $4,148,915 | $0 | 5705 |
| `0xa4d15886fccda9b896ffbecde2433ff61f42a895` |  | $0 | $3,848,715 | 100 |
| `0x37de57183491fa9745d8fa5dcd950f0c3a4645c9` |  | $2,284,546 | $0 | 14107 |
| `0x49f4527e1443c86eabf22ead1e4bba36eea9ebf2` |  | $0 | $615,794 | 0 |
| `0xa1ab7a4aa264745912db261536291336f7e543ac` |  | $46,185 | $0 | 0 |

Gave an owner most of its ETH: `0x2b839174fe62466067c22e2a4c8054071f9d8d68` to `0x5b72e13f78feb8f5b44392f2e32940d4f37fa313` (2 of its 4 runs); `0x260d0f8a3ab8d086d9e6f654036f707b9c24aee3` to `0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe` (3 of its 3 runs).

Not the owners', by the first count: `0x4905288e14f8f8ad21fa1662943475ccd2072651` $4,148,915, `0xa1ab7a4aa264745912db261536291336f7e543ac` $46,185.

## 0x0fbf251c79b649caf381fde4ff0dd4df14ccfd22

Holds $4,174,535 in priced tokens. Owners' share: 100.0%, 100.0%, 100.0%. Former owners: none.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x728ac133a5c9250a61f7b27abbe7a823e786ff66` | owner | $56,591,349 | $43,412,193 | 0 |
| minted or burned |  | $42,249,879 | $42,460,655 | 0 |
| `0x0650caf159c5a49f711e8169d4336ecb9b950275` |  | $33,404,281 | $33,286,050 | 5705 |
| `0xa3931d71877c0e7a3148cb7eb4463524fec27fbd` |  | $27,109,240 | $33,575,500 | 170 |
| `0x173e314c7635b45322cd8cb14f44b312e079f3af` |  | $6,300,854 | $6,288,307 | 5705 |
| `0x99cd4ec3f88a45940936f469e4bb72a2a701eeb9` |  | $3,987,020 | $5,957,778 | 163 |
| `0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb` |  | $1,060,725 | $1,049,728 | 15623 |
| `0x0084e3c31055dbde417acde052fb1ceda813fdb0` | owner | $0 | $499,904 | 0 |
| `0x2621cc0b3f3c079c1db0e80794aa24976f0b9e3c` |  | $5,654 | $4,344 | 11293 |

Gave an owner most of its ETH: `0x728ac133a5c9250a61f7b27abbe7a823e786ff66` to `0x0c0164b0784762ef331f541a6791ec087e8c133f` (3 of its 3 runs); `0xf18421db08692073b4372335d39a18929b9c9b33` to `0x728ac133a5c9250a61f7b27abbe7a823e786ff66` (13 of its 71 runs); `0x106680cc4622d3ea2ef1d2c257297607074e46d6` to `0x728ac133a5c9250a61f7b27abbe7a823e786ff66` (3 of its 71 runs).

Not the owners', by the first count: none.

## 0x9f3efb49279790a9271d00c33c30e6e56bc3f461

Holds $2,001,138 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0xa774a9b63d87757f4908cabf79cd550c969de062, 0x33ab11c413b76e10197da60bcda4b9a5a9a2c3f4.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0xa6871939e46e654a3d2642085916276921898c67` |  | $5,093,517 | $924 | 100 |
| `0xa04eb9024d0378b48805a099e9c3d24209d76499` |  | $20,645 | $2,329,616 | 0 |
| `0x8b821ff8eff5476afdad6a0360984f889fe4b967` |  | $0 | $531,123 | 0 |
| `0xf372692e7ce2358089e36e74e1d918d08d7afbbd` |  | $0 | $153,949 | 0 |
| `0x5ae2fcba7c9ccf8d685a4e8a2c5d9b63d3ab7104` | owner side | $54,036 | $59,555 | 0 |
| `0xadec69a6a8bcee695760b928a3436d9385bc78a9` |  | $27,007 | $26,171 | 0 |
| `0x5fe6b43ee876c48a7a0d52fe7c96ea87525c442e` |  | $34,257 | $0 | 100 |
| `0x28384ed6525c5299e0ea4ca6be3a7b4401ad9f44` |  | $0 | $30,459 | 0 |
| `0x87be0ae7875decb646e7e2ef4f1fb1f5b63681a7` |  | $0 | $24,160 | 0 |
| `0x0b9b0b5f39c6aea6bb083d2a9c96acdd3d5cfbd9` |  | $2,203 | $11,546 | 0 |
| `0x531968ace381bd038152c5e32fcaa7a052fa630a` |  | $11,228 | $0 | 0 |
| `0x2fe190f7bbded4b3b300b5f67bc5f7f703782a3f` |  | $0 | $10,911 | 0 |
| `0xb57a204fb351ca78c0e47b29ddcf176bcd886545` |  | $0 | $10,880 | 0 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $6,295 | $3,146 | 16165 |
| `0xd49c8cf66d817f834dbfbcca2c64b6d53e2eb66b` |  | $0 | $8,076 | 100 |
| `0xa3ae6c6a1ca466ed119a1665757d8f7f6baf8cff` |  | $0 | $5,111 | 23 |
| `0xff9e6df56d2f6083a25e47af28390228cd96e06f` |  | $0 | $4,976 | 0 |
| `0x121978493f8c66207dcec61ce0efdce76ca7130f` |  | $0 | $4,942 | 0 |
| `0x0891eb2dc9afff2f3ad086b898b7a3789d4a3df8` |  | $0 | $4,632 | 23 |
| `0xa774a9b63d87757f4908cabf79cd550c969de062` | former owner | $0 | $4,123 | 0 |
| `0x0f489f8b26c2a2935f6e6359804ba25a28721640` |  | $0 | $3,564 | 0 |
| `0xe9c838d243c995ce0ac25cc80c4575ba4989c731` |  | $0 | $3,533 | 0 |
| `0x33ab11c413b76e10197da60bcda4b9a5a9a2c3f4` | former owner | $0 | $3,366 | 0 |
| `0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2` |  | $0 | $3,215 | 3124 |
| `0x9eee21638fb426251e56ba7cf254e223c0b95451` |  | $0 | $2,777 | 0 |
| `0x751f81fb82f2ef9e9c80bbfccf5ea7a7eb4c3aa3` |  | $0 | $1,663 | 0 |
| `0xa5c435b65f17268e22c21cc146f6428da62547ad` |  | $0 | $1,374 | 0 |
| `0xd83aa66027ee807f93bd6bd70612038689f05c37` |  | $0 | $1,331 | 0 |
| `0xd01fbced144bc55389ba6162da3b1baf27b30713` |  | $0 | $1,167 | 0 |
| `0xda01feb0ed3d397fc03ba73780472dc7db64ef4d` |  | $0 | $1,121 | 0 |

Gave an owner most of its ETH: `0x4eba7bb65ceeb73f5e5294eb9017dd7145368de9` to `0xb291eafd7d32efb296828067d1f2979ef0d8774b` (1 of its 1 runs); `0x5ae2fcba7c9ccf8d685a4e8a2c5d9b63d3ab7104` to `0x6fa8671535924e0ea5d4f90ca1a2af0f89a00709` (4 of its 41 runs).

Not the owners', by the first count: `0xa6871939e46e654a3d2642085916276921898c67` $5,092,593, `0x5fe6b43ee876c48a7a0d52fe7c96ea87525c442e` $34,257, `0xadec69a6a8bcee695760b928a3436d9385bc78a9` $27,007, `0x531968ace381bd038152c5e32fcaa7a052fa630a` $11,228.

