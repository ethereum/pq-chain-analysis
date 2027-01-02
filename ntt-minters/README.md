# Fork runs for #6611: Wormhole NTT minters (CPerezz:helper-01a2b9b9)

`NttMinters.t.sol` forks mainnet at block 26,740,000. `run-1.txt` is its output for the seven NTT rows of #6611's queue up to rank 175: WCT, CTC, MEZO, ASSDAQ, QBIO, KEKE and FASH.

Run: `RPC=<archive node> forge test -vv --match-contract NttMinters` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

An NTT manager in burning mode mints when its Wormhole transceiver delivers a transfer from a peer chain. The transceiver takes what Wormhole's core bridge verifies: a quorum (13 of 19) of the current guardian set's ECDSA signatures.

The test stands in for an attacker who derived the guardians' keys. It writes test-key addresses into the current guardian set's storage (the core bridge's `guardianSets` mapping at slot 2). It then signs a VAA whose emitter is the peer transceiver and whose payload is an NTT transfer from the peer manager to a stranger, and calls `receiveMessage` on the transceiver. The manager, the transceiver, the core bridge's code and every peer and limit are the chain's own state.

- **Amount:** the token's supply, or less where something allows less:
  - the token's own `cap()` (FASH);
  - the manager's inbound capacity now (KEKE; above it a transfer is queued, not refused);
  - the 8-decimal trimmed amount (a uint64).
- **Results:** with 12 signatures each delivery is refused ("no quorum"). With 13, each manager mints the amount to the stranger.
