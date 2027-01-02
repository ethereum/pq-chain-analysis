# Fork run for #6611: the launch tokens among LayerZero v2 rows of ranks 423 to 473 (CPerezz:helper-01a2b9b9)

`MintersBelow29.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow29` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The test covers fourteen launch tokens whose LayerZero delegate is the launch factory that deployed them: 1NU, PI10, DRIFT, FLAT, DINU, CHAT, OWED, ONE (`0x514cbad9`), ASTEROID, FORGE, CIRCLEJERK, OMNI (`0x90844781`), MAKERS and VBTCV. Each test delivers the OFT message `to | amountSD` from BNB Chain through LayerZero's endpoint, with test keys written into the signer sets of the DVNs the route requires.
- With one verifier short, the delivery is refused.
- With every verifier forged, the stranger is minted the amount `totalSupply()` reports. That is the figure the platform reports, not the sum of the balances on Ethereum.

All 14 tests pass.
