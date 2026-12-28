# Custody wallets that hold customers' money (#6123)

Read on 2026-12-28 from panda's Xatu tables `canonical_execution_native_transfers`, `canonical_execution_erc20_transfers`
and `canonical_execution_transaction` (Ethereum mainnet), up to about block 26,729,000. Test: does the wallet's money
come from, or go to, an account that takes deposits and pays the same depositors back?

## The custodian of the 3-of-7 wallets

- **`0x18e24850fdeceee577da1e08c63b260cff69b962` is its payout account.** It got ETH from 1,239 accounts and paid ETH to
  569. 220 of them paid in first and were paid later; for ERC-20 tokens, 277.
- An example: `0xa79252dd18f218fb0ca9c646e2504da0e405d017` paid in 255 ETH
  (`0x8f0693f1cb46ae256e78203c76074053213d63ccfac1b4c2e98769304318a272`, block 21,186,341) and was paid 262 ETH
  (`0xd6d7d1806eaa5fe21ae1d1738377b63ed8bfcc92a247d54f7ab755b59b81f75c`, block 24,133,381). Another:
  `0x5d6196a8df072082e3fdb0de80e4f2aab3e7023b`, 92 ETH in
  (`0xa5fc40f2e9271e4b5b04c8207a80d636d034939dce137757c698428ad4b80351`), 100 ETH out
  (`0xd0bd6a019fac8a6a07ef6fc25ff1008ed045987f190368bef5078678c891548c`).
- **One account sends for all of these wallets.** `0xb51778381869b007b5f15eaa9fc55c1a96fbbe85` has sent every call to the
  17 wallets that ever paid the payout account, and has called 86 contracts in all.

Largest transfer between each wallet and the payout account:

| Wallet | From the payout account | To it |
|---|---|---|
| `0x1a9e0ed0` | 200 ETH `0xa89733a22c7d85d004b1ed2062a7de5a993737cb2bf1f680895e3540e0f43328` | 600 ETH `0xd172ae4c7ee502b2a5cfd2d87ad267abd9881ff191ae7ce5383b8afd08ef3389` |
| `0x277b52f3` | 10 ETH `0xc98969452c6614c7c2600332ee7f680dad86d9c6df8e4cf0a192d99c01b40f62` | a test, 0.0001 ETH |
| `0x27f97020` | 95 AAVE `0x83557b01f73aa85023babf1a0a066de3e4ecb0eb2d06f38cda65ceed08b18c5b` | a test |
| `0x337ad9a1` | 1,000 UNI `0x4749b5f0867dd526d177073726bf6daf68587ead5cb16aad188b37c5bed82627` | a test |
| `0x40f9f920` | 3,163 ETH `0x98531abf37b84396de66eabdbbbeb3342584c3960a87c761334d224f42ae7d94` | 12,114 ETH `0xc3458ebaf2bc0002c52b3e4b6511f0d208f944ca5e83590dbe1d250382509ce4` |
| `0x9ea821bc` | none | 63 ETH `0x6867e2534466fa29210aa0e9e264b29c0be168e63ca055ba93f7abe7091a2f92` |
| `0xa712fc56` | a test | 1,150 ETH `0x719e8198658cb1558a9f47f6ccea03e54b637339eee71d04ceddc3c0dd7c3a11` |
| `0xcc40d729` | a test | 100,000 LINK `0x9402b99f42a92b43467b13a4520fd2874941ace22c2a983ed8b1ef833d6bb89d` |
| `0xcd4cde3e` | 120 ETH `0x39dad994b80e1bf50ca3e5ab6101f6a51e60156a3913095ff89632f7371509b0` | 468 ETH `0x0ad46774306116594a17b43cee4a226c9371b2057e665bb71762593a9191c79d` |
| `0xd571681b` | 529 LINK `0x99c66b391ad89b16380bd6b7940b068e37238006fdd77d48134b2040a9d786d5` | 2,561 LINK `0x7fccf4b2c2bbc502fd8df2be3320926375a042526f0b59ca24ee387d63560de8` |
| `0xe14e3cf9` | 1,969,796 SNX `0xee9d6cc9e9f50c17ca93f577627c969c249e402ecc5d0f89e0257aeb706fe770` | a test |
| `0xee9bca9b` | a test | 100 ETH `0x633135461e79617053c709433bb312431a4b5d83c8386658246862d6dbe04139` |

Where `0xa712fc56` and `0xee9bca9b` got their ETH:

- **`0xa712fc56`:** two outside accounts paid in, `0xc2afa675` 1,000 ETH (`0x7d851c81b2b05b0a2012e07df7ec5d7858d4d93e3e455549606698a8e8101134`)
  and `0x6c55c336` 690 ETH (`0xde99482d9e660b1b86cacfbdaba7a734d71214b1a48c5a89a4d5cb5e724bf6d3`). Neither ever exchanged ETH with the
  payout account. In block 26,385,961 it sent 1,150 ETH on to the payout account.
- **`0xee9bca9b`:** `0x039e4b54` paid in 650 ETH (`0xef567c3d26c12908bd7abe696b754c16fefe53f1b61a344426e1b2f942a8ec4c`). That account
  deals with the payout account both ways: 3,500 ETH from it (`0xfda1421724de7c1a9d17e08a84bae7a483b61fc79987d0196b345d3f7420606e`),
  2,500 ETH to it (`0xce927bb709baafe2522e3cc6f3496bf5c03cd975c2c8229472b1a16279de368e`). 70 and 100 ETH went on to the payout account.

Only tests with it, no larger sum: `0x01ae7901`, `0x412a579d`, `0x50d2bd49`, `0x7e2c4f33`, `0x846aec1b`. No transfer with
it: `0x29b3856e`, `0x2c3be446`, `0xa575e736`, `0xe99127b5`, `0xf0b90ad9`. For these ten, whose money they hold isn't shown.

## The custodian of `0xd871c03d` and `0x0892eca8`

- **`0x0b0f7ebf967146566799229394171fc47f1a765a` is its payout account.** It got ETH from 25,902 accounts and paid ETH to
  31,638; tokens from 1,380 and to 10,008. It takes a customer's money in at other addresses, so only a few accounts
  stand on both sides.
- `0x0892eca8` paid it ETH, UNI and LINK in block 26,492,217 and paid `0xd871c03d` LINK
  (`0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8`). `0xd871c03d` pays only to `0x0892eca8`. Its ETH came from `0x3262f13a`, which exchanges money
  with `0x3d9256ad`, the multisig that also funded `0x0892eca8`.

## Not shown for the other wallets

| Wallets | What the transfers show |
|---|---|
| `0xe978d95b`, `0x14a63554`, `0x8668ae23`, `0x1950e3b7`, `0x10dfc89e`, `0x798b79e7`, `0x8c0846c1`, `0x982ff7ba` (one factory, `0x606675c9`) | Many pay in: 2,870 accounts ETH to `0xe978d95b`, 4,561 tokens to `0x14a63554`. Money leaves to a few accounts, and hardly any payer is ever paid back. That fits a merchant's or a service's own income as well as customers' deposits |
| `0x794c60af`, `0x8e3a4a72` (BitGo style) | Money from a collecting account that never paid a depositor back |
| `0xd1560b39` (BitGo style) | Many paid in and many were paid until 2020. None of its ten largest payers and payees is on both sides |
| `0x8c33d309` | Its ETH comes from one account and goes to staking deposits |
