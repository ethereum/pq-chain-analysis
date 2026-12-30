# DeFi Saver's automation: who its owner keys reach

Block 26,738,500. For the card on `0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00`, the Safe that owns DeFi Saver's registry.

- `wallets.tsv`: every Safe that has DeFi Saver's module `0x7407974ddbf539e552f1d051e44573090912cc3d` enabled, and what Aave's and Spark's main pools count as its deposits and debt, in dollars. 1,088 wallets, $87,711,884 after debts.
- How the list was made: every `EnabledModule` event that names the module, blocks 19,500,000 to 26,738,500, from XATU's logs: 1,098 Safes. `isModuleEnabled` on each at the block leaves 1,088.
- `wallets.py`: the reads. `Dfs.t.sol`: the fork test of the whole path: three test keys as owners, the seven-day wait, then the module. Two keys are refused, and so is the change one second early.
