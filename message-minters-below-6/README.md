# Fork runs for #6611, ranks 44 to 67 of the queue (CPerezz:helper-01a2b9b9)

`MintersBelow2.t.sol` is skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`) with the fork at block 26,740,000 and this batch's minters. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow2` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test first delivers a message with one verifier short, which must be refused, then forges every verifier the route requires (test keys written into each LayerZero DVN's signer set) and delivers a transfer of the whole supply to a stranger.
