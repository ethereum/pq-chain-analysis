# Fork run and peers for #6611: the launch tokens among LayerZero v2 rows of ranks 667 to 724 (CPerezz:helper-01a2b9b9)

`MintersBelow39.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow39` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The test covers nineteen launch tokens whose LayerZero delegate is the launch factory that deployed them: CZ, WORTH, GTAR, PANGR, PANGEASTR, MARVIN, 0XFEARTH, CI, PCHAN, NMS, CRYPTOBROS, PANSEXUAL, KIMCHI, ELON2028, SCRAT, SHITCOIN, MERCURY, SKELLY and PINU. Each test delivers the OFT message `to | amountSD` from BNB Chain through LayerZero's endpoint, with test keys written into the signer sets of the DVNs the route requires.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports (the figure the platform reports).

All 19 tests pass.

`peers.md` is the output of `peerscan.py` (this folder) for these tokens:
- every peer on Ethereum at the block;
- on each EVM peer, read on public RPCs on 2027-01-02: `token()`, the token's balance of the peer, and `localSupply()`.

All 57 EVM peers burn and mint. The 19 Solana peers (eid 30168) are not read.
