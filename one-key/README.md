# Contracts of $10M or more that obey one plain key

Fork runs at block 26,738,500. Each test sends one call as the key's account (`vm.prank`, which stands in for a transaction signed with the forged key) and changes nothing else. Before it, the same call from another account must fail. `RPC=<archive node> forge test --match-contract OneKey -vv` gives the outputs here.

| Test | Contract | Key | Call |
|---|---|---|---|
| `test_hotwallet` | 0xa9d1e08c | controller 0x7830c87c | `batchTransferMultipleERC20`, `batchTransferETH` |
| `test_vault446`, `aa1`, `dd2`, `1b1` | four payout vaults | owners 0x52c904ab, 0xc5588fa2 | `upgradeToAndCall` with code that sends the money |
| `test_vault_admin_role` | 0xaa10db88 | admin 0xa5d62a25 | `grantRole` twice, `transferErc20` |
| `test_rlusd` | 0x8cf3439d | owner 0xe7461fa8 | `withdrawReserve` twice |
| `test_factory` | 0x4f3a473f, vault 0x4f089403 | admin 0x026e3e35 | `update`, new code for every vault |
| `test_gateway` | 0x77777777 | owner 0x2a6a8646 | `upgradeToAndCall` |
| `test_omni` | 0x1715a3e4 | owner 0x610094ab, a key that has never signed on Ethereum | `setBridgeContract`, then releases through the test's own bridge |
