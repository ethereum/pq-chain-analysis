# Can the signed function still run?

For each of the 32 cards in `runs.json`, one call of its signed function at the card's block, from an account that never used the contract. `ecrecover` (address 1) is replaced by a few bytes of code that return the contract's signer, so the signature test passes for any signature. Everything else is the real contract with its real state: every flag, window, phase, cap and counter on the path has to let the call through. All calls pass (2026-12-28).

`run.py` runs them again. It needs a node that lets `eth_call` replace a precompile. Some nodes ignore the replacement; the call then stops at the signature test, which says nothing about the rest of the path. Behind one RPC address both kinds can answer, so `run.py` tries each call up to 40 times.

Two runs also set other state, listed in `other_state`:

- `reachtreasuryredemption-64ec3852`: the caller's token balance and approval.
- `ooc-test-bfe55ae1`: the time the contract stores, set before the end of its mint. With the stored time as it is at the block, the call is refused with "Out of time".
