[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
An owner whose account takes real code loses signed batches here

Contract: unnamed 0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 14,537 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code)

Why this severity: Signed batches stop for an owner that moves to real code; it can still run them by direct call.

What happens: This contract runs batches signed by one of its owner keys, recovered with ECDSA and checked against its owner list with a rising nonce. If a signing owner's account moves to real code, its signed batches revert; an EIP-7702 delegation keeps working. Owners still run the same batches by direct call.

What the team can do: Before a signing owner's account moves to real code, have it send its batches by direct call, or sign with another owner key.

Evidence:
- In [this transaction](https://etherscan.io/tx/0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af) an owner-signed step recovers 0x33e5…9f53; with real code at that address the transaction reverts.
- The [contract's code](https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code) is unverified; owners also run the same batches by direct call, checked against the caller, not a signature.
