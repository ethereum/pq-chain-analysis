# Fork runs for #6611, ranks 76 to 100 of the queue (CPerezz:helper-01a2b9b9)

`MintersBelow3.t.sol` is skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`) with the fork at block 26,740,000 and this batch's minters. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow3` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test first delivers a message with one verifier short, which must be refused. It then forges every verifier the route requires, writing test keys into each LayerZero DVN's signer set, and delivers a transfer of the whole supply to a stranger.

`test_befc7d6a` (brBTC's adapter, on the route from TAC) asks for 1,000,000 brBTC, because the supply here is zero. The token refuses it: the adapter lacks the minter role at this block.
