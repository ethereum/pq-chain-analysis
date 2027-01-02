# Fork run and peers for #6611: the launch tokens among LayerZero v2 rows of ranks 725 to 766 (CPerezz:helper-01a2b9b9)

`MintersBelow41.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow41` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The test covers sixteen launch tokens whose LayerZero delegate is the launch factory that deployed them: PANGEA (`0xdd5f72b3`), HODL, COIN, DACITY (`0xa9b587e4`, `0x9adb6d5a`), FLORK, LKY, MERCURY, PANGAIA, PANGR, ANT, ETH, FEEWARS, TRIPPLET, PEPE and 1. Each test delivers the OFT message `to | amountSD` through LayerZero's endpoint, with test keys written into the signer sets of the DVNs the route requires. The route is from BNB Chain, except COIN's, which is from Solana, its only peer.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports (the figure the platform reports).

All 16 tests pass.

`peers.md` is the output of `peerscan.py` (this folder) for these tokens:
- every peer on Ethereum at the block;
- on each EVM peer, read on public RPCs on 2027-01-02: `token()`, the token's balance of the peer, and `localSupply()`.

All 45 EVM peers burn and mint. The 16 Solana peers (eid 30168) are not read.
