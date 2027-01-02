# Fork run for #6611: LayerZero v2 minters of ranks 798 to 858 (CPerezz:helper-01a2b9b9)

`MintersBelow42.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow42` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.
- LSD, TPTP, TOFT (`0x9ace7a72`) and BYTE have no supply at the block, so their tests (`go1`) mint 1,000 tokens instead.

All 30 tests pass. Left out, for readings of their own:
- USDC `0x240c56cc`: its run reverts.
- SATURN `0x8888f7de`: its `totalSupply()` is near 2^256, so the test's mint overflows.
- The launch tokens of these ranks: they are filed separately.

`peers.md` is the output of `peerscan.py` (this folder) for HELIO `0xf08796eb` (no owner, the dead address as delegate) and PHTEST `0xed11b975` (a Pharos launch token).
- It reads every peer on Ethereum at the block.
- On each EVM peer, it reads `token()`, the token's balance of the peer and `localSupply()`, on public RPCs on 2027-01-02.

Every EVM peer it lists burns and mints.
