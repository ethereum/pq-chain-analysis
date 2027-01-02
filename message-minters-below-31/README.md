# Fork run for #6611: LayerZero v2 minters of ranks 476 to 531 (CPerezz:helper-01a2b9b9)

`MintersBelow31.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow31` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.
- AG has no supply at the block, so its test (`go1`) mints 1,000 tokens instead.

All 24 tests pass. Left out, for readings of their own:
- rariETH `0x5cce6cb6`, pxETH `0x96b6aae5` and hwUSD `0xffd5fff7`: their runs revert.
- The launch tokens of these ranks: they are filed separately.
