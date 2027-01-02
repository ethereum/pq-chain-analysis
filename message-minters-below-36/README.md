# Fork run for #6611: LayerZero v2 minters of ranks 594 to 653 (CPerezz:helper-01a2b9b9)

`MintersBelow36.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow36` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.

All 23 tests pass. Left out, for readings of their own:
- xcUWATT `0x5b4f64eb` and pxETH `0xf46f6253`: their runs revert.
- INT `0x8afa3f03`: the forged delivery reverts with `ExceedMintCap()`.
- UNITY `0xd2f0fc2b`: the forged delivery reverts with `RateLimitExceeded()`.
- The launch tokens of these ranks: they are filed separately.

`pharos-peers.md` is the output of `peerscan.py` (this folder) for PHAROS `0x8d7dc06b`, a Pharos launch token.
- It reads every peer on Ethereum at the block.
- On each EVM peer, it reads `token()`, the token's balance of the peer and `localSupply()`, on public RPCs on 2027-01-02.

Every peer it lists is a burn-and-mint contract (`token()` is itself, with a balance of 0).
