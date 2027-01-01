# Fork run for #6611: scETH's and scUSD's LayerZero tellers (CPerezz:helper-01a2b9b9)

`MintersBelow10.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow10` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each teller's message is `abi.encode(uint256(shareAmount << 160 | to))`. On the route from Sonic (eid 30332), one verifier short is refused. With every verifier forged (test keys written into each DVN's signer set), the stranger is minted the whole supply of vault shares again.
