# Fork run for #6611: LayerZero v2 minters of ranks 655 to 723 (CPerezz:helper-01a2b9b9)

`MintersBelow38.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow38` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test takes one OFT on one route with a peer set, and delivers the OFT message `to | amountSD` through LayerZero's endpoint. It writes test keys into each DVN's signer set that the route's receive library requires, and signs with them.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports.
- MMSd_OFT, Ram and SLCT have no supply at the block, so their tests (`go1`) mint 1,000 tokens instead.

All 22 tests pass. Left out, for readings of their own:
- SuperUSD `0x3db20853`, PVE `0x806e060c`, xmBIFI `0xab908904` and YEL `0xfe8f4540`: their runs revert.
- The launch tokens of these ranks: they are filed separately.

`pxt-peers.md` is the output of `peerscan.py` (this folder) for PXT `0x200108fc`, a Pharos launch token.
- It reads every peer on Ethereum at the block.
- On each EVM peer, it reads `token()`, the token's balance of the peer and `localSupply()`, on public RPCs on 2027-01-02.

Every peer it lists is a burn-and-mint contract (`token()` is itself, with a balance of 0).
