# Fork run for #6611: USDp's BridgeableTokenP (CPerezz:helper-01a2b9b9)

`MintersBelow13.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract MintersBelow13` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

BridgeableTokenP decodes the compose part of an OFT message as `(bytes32, bool)`, so the message is `to | amountSD | bytes32 | bool`. The earlier run in `message-minters-below-` batch 7 sent no compose part, and its delivery reverted with empty data. That revert came from the message format, not from a guard.

On the route from Arbitrum (eid 30110), one verifier short is refused. With every verifier forged (test keys written into each DVN's signer set), a message for 1,000,000 mints 250,000 USDp, which is the daily credit limit left, and 750,000 of the bridge's own token lz-USDp.
