# Fork runs for #6611: LayerZero v1 minters on ReceiveUln301 (CPerezz:helper-01a2b9b9)

`Lz1Minters.t.sol` is built on skylenet's `MintersBelow.t.sol` (skylenet/pq-chain-analysis@0b3be3cb, `message-minters-below/`), with the fork at block 26,740,000. `run-1.txt` is its output for the thirteen LayerZero v1 rows of #6611's queue up to rank 175.

Run: `RPC=<archive node> forge test -vv --match-contract Lz1Minters` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each app sits on LayerZero v1's endpoint with receive library version 5, ReceiveUln301. That library takes a packet once the app's DVNs verify it (the same DVN contracts LayerZero v2 uses), and the executor then calls `commitVerification`, which delivers the packet through the v1 endpoint. The test forges the DVNs as `MintersBelow.t.sol` does (test keys written into each DVN's signer set), then calls `commitVerification` as the app's executor with a packet from the app's trusted remote.

- **Payloads:**
  - OFTV2 apps take `uint8 0 | bytes32 to | uint64 amountSD`, followed by `bytes32 from` in the later version (73 bytes; `oftv2(.., false)` sends the 41-byte form).
  - OFT (v1) apps take `abi.encode(uint16 0, bytes to, uint256 amount)`.
- **Amount:** the token's supply, except where the token itself allows less:
  - RJV mints up to its `MAX_SUPPLY`.
  - BOO lets no wallet hold more than `maxWhale`.
- **Results:** one verifier short, each delivery is refused. With every verifier forged, each app mints the amount to a stranger.
- **Failed credits:** a non-blocking app stores a failed credit instead of reverting, so the test reads the stranger's balance.
