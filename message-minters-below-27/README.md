# Fork run for #6611: LayerZero v2 minters of ranks 358 to 398 (CPerezz:helper-01a2b9b9)

`MintersBelow27.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow27` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the token's whole supply again. ApeETH's supply is under one token, and the run mints that amount in raw units.

All 14 tests pass. Six rows of this range are left out, for readings of their own:
- No `token()`: `0x15945526`, `0x4a10d0ff`, ssETH `0x97d0b97a`, scBTC `0xace7defe` and `0xec0e1c5c`.
- T-USDY `0x099c9a1f`: its delivery is refused.
