# Forged payouts on bridge contracts (#5740)

`fx.py` runs a forged signature against a deployed contract with one `eth_call`:

1. `forged(...)` traces the call on a local fork with dummy signatures and reads the hashes handed to `ecrecover`.
2. It signs those hashes with test keys.
3. It sends the call to the node with a state override that puts the test keys where the real signers stand, in storage (`stateDiff`) or in the code (`code`).
4. `R.sol` is a caller that makes several calls in a row and returns the last answer, usually the attacker's balance.

`skip` says how many hashes earlier calls in the list check first. `r2.py` and `r5.py` are worked examples: fixed keys in code, signers in storage, and vaults behind a proxy.

`RPC=<archive node> FORK=<anvil at block 26,720,000> python3 r2.py`
