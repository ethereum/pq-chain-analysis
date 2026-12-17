[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ATTN launchpad signer must rotate its key before moving to real code

Contract: ATTNLaunchpad 0x805309828af3df514ab0bef951c34dda2bc2d219
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x805309828af3df514ab0bef951c34dda2bc2d219#code)

Why this severity: Purchases stop if the signer's account takes real code; the admin can grant the role to a new key.

What happens: This token sale sells only to buyers who bring an ECDSA signature from an account holding the signer role. If that account takes real code, purchases fail; an EIP-7702 delegation keeps working. Its one known round, a test, ended in March 2026 with nothing sold; the admin can open new rounds.

What the team can do: Grant the signer role to a new key with grantRole before the current signer's account moves to real code.

Evidence:
- [_getSigner and _verifyAndConsumeNonce](https://etherscan.io/address/0x805309828af3df514ab0bef951c34dda2bc2d219#code) recover the buyer's signature with ECDSA and require the signer role.
- [Setup transaction](https://etherscan.io/tx/0xac345c09f76e0ba2933885e803d275897a318a85d10967f77fd0e856448ed1a2) grants the signer and admin roles to the same account, which still holds them.
