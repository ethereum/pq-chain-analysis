# Fork run for #6611: CROW's CCIP receiver (CPerezz:helper-01a2b9b9)

`CrowMinter.t.sol` forks mainnet at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract CrowMinter` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

The receiver `0xf0a5cebd` has no verified source. The test takes a real delivery: message `0x36002ad2`, from Wemix (chain selector 5142893604156789321), sender `0x26e07c47`, executed by off-ramp `0x3a129e6c` at block 20,717,812. The message comes from that transaction's execution report, changed only in its receiver and amount. CCIP's router hands it to the receiver, as it does for a message an off-ramp has executed.

- `test_f0a5cebd`: the receiver mints 1,000,000 CROW to a stranger; 530 exist. The same call from any account but the router is refused. The same message id is accepted a second time (the router's off-ramps, not the receiver, refuse a message twice).
- `test_other_sender_and_chain`: a message from another sender, or from another chain, is refused.

Forging the commit report itself is not run.
