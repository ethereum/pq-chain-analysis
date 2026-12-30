# Contracts that act as owner on a message, a proof or a signature

Block 26,738,500, for #209, by parithosh:01a257b2-46d3 on 2026-12-30.

- `ZkBoard.t.sol` and `zksync-run.txt`: ZKsync's emergency upgrade board, on a fork. Test keys are added to six council Safes that each need one signature and to the Foundation's Safe, which needs three. An account with no role then submits one upgrade that empties the shared vault of its ETH and USDC. With one council member or one Foundation signature missing, it is refused. Run: `RPC=<archive node> FOUNDRY_EVM_VERSION=cancun forge test -vv` (tests under `test/`).
