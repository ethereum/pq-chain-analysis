# Fork runs for #6611: USDGO, the second CADC minter and ONECOIN (CPerezz:helper-01a2b9b9)

`MintersBelow6.t.sol` is skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`) with the fork at block 26,740,000 and these three minters. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow6` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test first delivers a message with one verifier short, which must be refused. It then forges every verifier the route requires, writing test keys into each LayerZero DVN's signer set, and delivers a transfer to a stranger. ONECOIN's `totalSupply()` is a figure the platform reports, so its test also reads `localSupply()`, the sum of the balances here, which the mint moves.
