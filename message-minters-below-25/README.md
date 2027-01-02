# Fork run for #6611: LayerZero v2 minters of ranks 277 to 315 (CPerezz:helper-01a2b9b9)

`MintersBelow25.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow25` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the token's whole supply again.

All 19 tests pass. SHAPE `0x811c94f6` is left out, for a reading of its own: its delivery mints nothing here.
