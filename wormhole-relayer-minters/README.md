# Fork run for #6611: minters behind Wormhole's standard relayer (CPerezz:helper-01a2b9b9)

`WhRelayerMinters.t.sol` forks mainnet at block 26,740,000. `run-1.txt` is its output for xPOKT's WormholeBridgeAdapter (`test_6c49e1ec`).

Run: `RPC=<archive node> forge test -vv --match-contract WhRelayerMinters` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Wormhole's relayer `0x27428dd2` delivers a message once two things hold: the core bridge verifies its delivery VAA (13 of the current 19 guardians' ECDSA signatures), and the VAA's emitter is the relayer registered for the source chain. It then calls the target's `receiveWormholeMessages`.

The test stands in for an attacker who derived the guardians' keys. It writes test-key addresses into the current guardian set's storage (the core bridge's `guardianSets` mapping at slot 2) and signs a delivery VAA from Base's registered relayer. The VAA carries a delivery instruction (`WormholeRelayerSerde` format) to the adapter, whose sender is the adapter's trusted twin on Base and whose payload is `abi.encode(stranger, supply)`. The test then calls `deliver`. The relayer, the core bridge's code, the adapter and the xERC20's minting limit are the chain's own state.

With 12 signatures the delivery is refused ("no quorum"). With 13, the adapter mints POKT's whole supply here, 17,695,911 POKT, to the stranger.
