# Fork run for #6611: sSuperUSD's live LayerZero teller (CPerezz:helper-01a2b9b9)

`MintersBelow9.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow9` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The teller `0xb8cbcb50` runs the code of the verified LayerZeroTeller `0x1d43214f`; the two differ only in one constructor-written address and the metadata hash. Its message is `abi.encode(uint256(shareAmount << 160 | to))`. One verifier short, the message is refused. With every verifier forged (test keys written into each DVN's signer set), the stranger is minted the whole supply of vault shares again.
