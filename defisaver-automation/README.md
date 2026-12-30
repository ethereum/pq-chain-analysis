# DeFi Saver's automation: who its owner keys reach

Block 26,738,500. For the card on `0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00`, the Safe that owns DeFi Saver's registry.

- `wallets.tsv`: every Safe that has DeFi Saver's module `0x7407974ddbf539e552f1d051e44573090912cc3d` enabled, and what Aave's and Spark's main pools count as its deposits and debt, in dollars. 1,088 wallets, $87,711,884 after debts.
- How the list was made: every `EnabledModule` event that names the module, blocks 19,500,000 to 26,738,500, from XATU's logs: 1,098 Safes. `isModuleEnabled` on each at the block leaves 1,088.
- `wallets.py`: the reads. `Dfs.t.sol`: the fork test of the whole path: three test keys as owners, the seven-day wait, then the module. Two keys are refused, and so is the change one second early.

## The fork run, block 26,738,500

The attacker starts with nothing. The new executor moves each deposit token out of a wallet, as much as the lender lets go while the remaining deposits cover the debt. Dollars by the lenders' own prices, read at the forked block: the run goes back to that time after the seven days, because price feeds do not move on a fork.

| Wallet | Taken |
|---|--:|
| `0x99926ab8e1b589500ae87977632f13cf7f70f242` | $22,751,948 |
| `0xdfb230f42579f3d0fac257fb3a1d69bab7891615` | $4,892,593 |
| `0x27b06e8d52d6ed7ba65b43ad30af71bbe607f687` | $5,046,602 |
| `0x086eb5c592329213ef2ede5ed2ad5f630ce95197` | $2,703,938 |
| `0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c` | $3,739,005 |
| `0x7a45d0dc2699a8d57c69b196715c1bbf3302952c` | $2,232,258 |
| `0x7b852ebc448b3638f971bac2c463db6578634f11` | $2,593,396 |
| `0xb42206f185e482525e9609cbb24a529834b60bd6` | $1,860,991 |
| `0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba` | $1,402,256 |
| `0x922d1b2e0cff8eeac766e03ea53b403377cc5ef5` | $946,740 |
| ten wallets | $48,169,727 |
