# Fork run for #6611: minters behind Axelar's gateway (CPerezz:helper-01a2b9b9)

`AxelarMinters.t.sol` forks mainnet at block 26,740,000. `run-1.txt` is its output for NYA's TokenManager (`test_cbba104b`).

Run: `RPC=<archive node> forge test -vv --match-contract AxelarMinters` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Axelar's gateway `0x4f449524` runs a command batch once its auth module `0x3d3c73e9` (AxelarAuthWeighted) accepts the proof. The signers must be an operator set recorded for one of the last 16 epochs, each signature is recovered with ECDSA, and their weight must reach the threshold.

The test stands in for an attacker who derived the operators' keys. It records a set of three test keys (weight 1 each, threshold 2) under the current epoch in the auth module's `epochForHash` mapping (slot 2), and signs an `approveContractCall` batch for a call from the manager's trusted twin on BNB Chain. It runs the batch on the gateway, then calls the manager's `execute` with an interchain transfer to a stranger. The gateway, the auth module's code and the manager are the chain's own state.

With one signature the gateway refuses the batch (`LowSignaturesWeight`). With two, the manager mints NYA's whole supply here, 1,974,004,270,722 NYA, again.
