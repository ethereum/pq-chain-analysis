[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WTAO permit stops working for holders whose accounts take real code

Contract: WTAO 0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code)

Why this severity: A way of signing is lost for holders whose accounts take real code; approve by direct call remains, nothing is locked.

What happens: A holder sets an allowance by signed permit or by calling approve. Permit recovers the holder with ecrecover and requires it to equal the owner; an account with real code loses permit while approve still works; an EIP-7702 delegation keeps it. At the block supply is 0 and the token is not paused.

What the team can do: Tell holders that permit fails once their account takes real code; approve by direct call still works.

Evidence:
- [permit](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code) recovers the holder with ECDSA and requires the result to equal the owner argument.
- [approve](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code) sets the caller's allowance with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#readContract) reads 0 and the token is not paused.
