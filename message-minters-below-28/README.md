# Fork run for #6611: LayerZero v2 minters of ranks 314 to 419 (CPerezz:helper-01a2b9b9)

`MintersBelow28.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow28` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.

For the launch tokens PCAT, YEE, OMNI, CYBER, ONE, PEPE and PANGEA (`0x3379bb6c`), `totalSupply()` is the figure the platform reports, not the sum of the balances on Ethereum.

All 17 tests pass. SuperUSD `0x91c6ea9c` and sBTCN `0xead02409` are left out, for readings of their own: they are tellers with no `token()`.
