# Fork runs for #6611: Hyperlane warp-route minters (CPerezz:helper-01a2b9b9)

`HyperlaneMinters.t.sol` forks mainnet at block 26,740,000. `run-1.txt` is its output for CENT (`test_bbde7efb`).

Run: `RPC=<archive node> forge test -vv --match-contract HyperlaneMinters` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

A warp-route token mints when Hyperlane's Mailbox delivers a message that the token's security module (ISM) verifies. CENT's module is an aggregation that needs both of its modules. The first is a merkle-root multisig whose validators are fixed in its own code, a MetaProxy clone. The second is of the type that checks no signature; its code has `blacklist` and `blacklistedIds`, and the test gives it an empty part.

The test stands in for an attacker who derived the validators' keys. It writes test-key addresses over the validators' addresses in the multisig clone's code (each found exactly once), signs the checkpoint of a message from BNB Chain's enrolled router with those keys, and calls `Mailbox.process`. The Mailbox, the aggregation module, the token and its router are the chain's own state.

With one signature fewer than the threshold, the delivery is refused. With the threshold met, the message mints 143,745,587 CENT, the supply here, again.

## xSPACE (`test_0720747c`, `run-2.txt`)

`run-2.txt` is the output with the xSPACE test added; CENT's result is unchanged. xSPACE's router (a HypXERC20 that mints the xERC20 `0x1d149816`) uses an aggregation module that needs one of its two modules. One of them is a TrustedRelayerIsm, which passes any message whose Mailbox processor was its trusted relayer, the plain key `0xaeaf0efb`.

The test delivers a message from Base's enrolled router as that key, standing in for an attacker who recovered it, with a metadata part only for the relayer module. It mints xSPACE's whole supply here, 3,254,643 xSPACE, to a stranger. The same message delivered by another account is refused (`!verify`).
