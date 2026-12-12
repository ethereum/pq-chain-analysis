[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A signer whose account takes real code loses its relayed operations

Contract: unnamed 0xbdd3e80c97d443314bee0af74c903863f7dc319d
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 2 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xbdd3e80c97d443314bee0af74c903863f7dc319d#code)

Why this severity: Nothing is locked: a signer whose account takes real code keeps the direct call; only the relayed signature path stops.

What happens: This account runs batches of calls from signed operations, or from a direct call by the owner or an allowed signer. A signer whose account takes real code cannot sign here; the direct call stays. At block 26,438,999 the signed path is live: the owner is an allowed signer and an operation ran.

What the team can do: Tell signers to run operations with executeOperation once their account takes real code; a relayed signature stops.

Evidence:
- The [account's code](https://etherscan.io/address/0xbdd3e80c97d443314bee0af74c903863f7dc319d#code) recovers each operation signature with ECDSA and accepts it only from the owner or an address in its stored allowlist.
- The [owner](https://etherscan.io/address/0x49fae1adbbd4aa92c41204449fd0bdf8e48c262f) has no code and is an allowed signer; it runs the same operation by a direct call with no signature.
- The account [executed that operation](https://etherscan.io/tx/0x1fa15da5c174332e2657f1d5d06f7629729a7523c30e47b4dc507199ae26eeb4) at block 26,114,002, and its own check accepts the owner's signature for it.
