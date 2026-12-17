[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
UKRAINE permit and signed delegation stop for accounts with real code

Contract: Ukraine 0x662989a9b0b5e0d794bbe2a2c090af999b7dad64
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code)

Why this severity: Holders with real code lose the signed permit and delegation; direct approve and delegate remain, nothing is locked.

What happens: A UKRAINE holder sets an allowance by signed permit or approve, and delegates votes by signed delegateBySig or delegate. Permit and delegateBySig recover the signer with ecrecover; an account with real code loses both, approve and delegate still work, and an EIP-7702 delegation keeps them.

What the team can do: Tell holders that permit and delegateBySig fail once their account takes real code; approve and delegate by direct call still work.

Evidence:
- [permit](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code) recovers the holder with ECDSA and requires the result to equal the owner argument.
- The [verified source](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code) shows delegateBySig recovering the signer with ECDSA; approve and delegate need no signature.
- At the block [totalSupply](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#readContract) reads 44,000,000 UKRAINE and the contract is not a proxy and has no upgrade function.
