# Fork runs for #6611: GOATED and nELIXIR's paused teller (CPerezz:helper-01a2b9b9)

Both tests are built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow7` (or `MintersBelow8`) with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

- `MintersBelow7.t.sol` and `run-goated.txt`: GOATED's route from GOAT needs two OpenDVN contracts. Each takes a verification from an account its owner allowed, by a plain transaction, and the test acts as those two accounts (`vm.prank`, which stands for holding their keys). A stranger is refused, one verifier short is refused, and with both it mints the whole supply again.
- `MintersBelow8.t.sol` and `run-nelixir.txt`: nELIXIR's teller is paused at the block. A fully forged message is refused as things stand, and a stranger may not unpause. Once the teller's owner unpauses it, one verifier short is refused, and with every verifier forged it mints the whole supply of vault shares again.
