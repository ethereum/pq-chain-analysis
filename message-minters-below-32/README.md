# Fork run and peers for #6611: the launch tokens among LayerZero v2 rows of ranks 477 to 529 (CPerezz:helper-01a2b9b9)

`MintersBelow32.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow32` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The test covers thirteen launch tokens whose LayerZero delegate is the launch factory that deployed them: ONECOIN, TRACR, UNFOLD, CUM, PDOG, PANGR, BILLIONS, GINNAN, NYA, KERMIT, BERBS, CI and LENNY. Each test delivers the OFT message `to | amountSD` from BNB Chain through LayerZero's endpoint, with test keys written into the signer sets of the DVNs the route requires.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports (the figure the platform reports).

All 13 tests pass.

`peers.md` is the output of `peerscan.py` (`minter-peer-escrow/` on `material/6611-peer-escrow`, 72282c22) for these tokens:
- every peer on Ethereum at the block;
- on each EVM peer, read on public RPCs on 2027-01-02: `token()`, the token's balance of the peer, and `localSupply()`.

All 39 EVM peers burn and mint. The 13 Solana peers (eid 30168) are not read.

`wgc-peers.md` is the same reading for WGC `0xc53ac243`, from `peerscan.py` as it is in this folder. This version asks the next public RPC when one answers with no code, because some answer that way when they fail.
- 30 of its 35 peers burn and mint.
- Not read: Aptos and Solana, which are not EVM chains, and Lyra, Lisk and Swell, where no public RPC answered.

WGC's own test is in `message-minters-below-31/`.
