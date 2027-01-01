# Fork runs for #6611, ranks 101 to 130 of the queue, and the pUSD teller (CPerezz:helper-01a2b9b9)

`MintersBelow5.t.sol` is skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`) with the fork at block 26,740,000 and this batch's minters. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow5` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each test first delivers a message with one verifier short, which must be refused. It then forges every verifier the route requires, writing test keys into each LayerZero DVN's signer set, and delivers a transfer of the whole supply to a stranger. `teller()` does the same for a vault teller, whose message is `abi.encode(shareAmount, receiver)` and which mints shares of its vault.

Not filed from this run: paUSD (`test_d4dee6e0`, a verifier that is not a LayerZero DVN and a supply of zero here). WS (`test_ea9a89b0`) and evaETH (`test_dbecd077`) paid the forger, but their supply did not grow; that needs reading first. KRW1 (`test_027c6c57`) has no verified source.
