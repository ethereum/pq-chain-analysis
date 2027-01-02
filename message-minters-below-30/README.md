# Fork run for #6611: LayerZero v2 minters of ranks 421 to 475 (CPerezz:helper-01a2b9b9)

`MintersBelow30.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow30` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.
- BSU and VUSD have no supply at the block, so their tests (`go1`) mint 1,000 tokens instead.

All 17 tests pass. Left out, for readings of their own:
- pxETH (`0x1a1c292d`, `0x01d26518`, `0xaaa55490`), seiyanETH `0xb52c7d88` and WPAXG `0xee98730a`: their runs revert.
- GS `0x64d3cae3`: it is at its `MAX_SUPPLY`, and a forged delivery reverts with `GS: MAX_SUPPLY`.
