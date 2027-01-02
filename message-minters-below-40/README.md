# Fork run for #6611: LayerZero v2 minters of ranks 726 to 797 (CPerezz:helper-01a2b9b9)

`MintersBelow40.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow40` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.
- lskETH-OFT, TOFT, bBSC-STABLE and KILO (`0xfcd05460`) have no supply at the block, so their tests (`go1`) mint 1,000 tokens instead.

All 29 tests pass. Left out, for readings of their own:
- soBTC `0x20ec4b17` and hlUSDC `0x3d3e1eca`: their runs revert.
- PVE `0x5a8c37da`: the forged delivery reverts with `RateLimitExceeded()`.
- The launch tokens of these ranks: they are filed separately.

`helio-peers.md` is the output of `peerscan.py` (this folder) for HELIO `0xebd757a1`, which has no owner and the dead address as its delegate.
- It reads every peer on Ethereum at the block.
- On each EVM peer, it reads `token()`, the token's balance of the peer and `localSupply()`, on public RPCs on 2027-01-02.

Its three peers (BNB Chain, Base, Robinhood) burn and mint.
