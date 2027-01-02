# Fork run for #6611: Dinari's diamond, the LayerZero minter of its dShares (CPerezz:helper-01a2b9b9)

`MintersBelow15.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow15` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The diamond `0xf60f689e` receives LayerZero messages through an unverified facet (`0x981e269a`), so the message format comes from a real delivery: transaction `0x7048d5f8d11677f9bb2afd1c9e9e00ee7a153b4cce371ab941922c3bbe1d9e4f` (block 25,823,609, from eid 30385), which minted 0.0498 NVDA. The message is `abi.encode(bytes32 assetId, address to, uint256 amount)`, with the amount in 9 decimals. Asset id `0x0196ea6d…` is NVDA.

On the route from eid 30385, one verifier short is refused. With every verifier forged (test keys written into each DVN's signer set), the message mints 21.86 NVDA, the token's whole supply here, again.
