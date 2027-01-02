# Fork run for #6611: LayerZero v1 minters of ranks 176 to 244 on ReceiveUln301 (CPerezz:helper-01a2b9b9)

`Lz1Minters2.t.sol` is the test of [`lz1-minters/`](https://github.com/ethereum/pq-chain-analysis/tree/935e7e3a/lz1-minters) with the next eleven LayerZero v1 rows of #6611's queue, with the fork at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract Lz1Minters2` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Each app sits on LayerZero v1's endpoint with ReceiveUln301 as its receive library. That library takes a packet once the app's DVNs verify it, and the executor then calls `commitVerification`. The test forges the DVNs (test keys written into each DVN's signer set) and delivers a packet from the app's trusted remote.

- **Payloads:**
  - The OFTV2 apps (LBR, PLUG, MZERO, OMNI2.0, ENTER, TESTOFT, NFTE) take `uint8 0 | bytes32 to | uint64 amountSD`, the 41-byte form.
  - The OFT (v1) apps (GRAPE, VAL, TUP, Volta) take `abi.encode(uint16 0, bytes to, uint256 amount)`.
- **Results:** one verifier short, each delivery is refused. With every verifier forged, each app mints its token's whole supply again to a stranger.
