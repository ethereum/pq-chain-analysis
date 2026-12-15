[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Redemption signatures stop working if the signer moves its account to real code

Contract: RedeemContract 0xf23e3c427038f3dede81d9b900300c31464bc145
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf23e3c427038f3dede81d9b900300c31464bc145#code)

Why this severity: Breaks only if a signer key moves to real code; the factory's admin can grant the role to a new key first.

What happens: This contract forwards a user's redemption to the project's sale when an ECDSA signature recovers a key holding the factory's redeem signer or admin role. A signer whose account takes real code no longer counts, so its signed redemptions fail; an EIP-7702 delegation keeps working.

What the team can do: Grant the redeem signer role to a new key and revoke the old one before moving the signer's account to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0xf23e3c427038f3dede81d9b900300c31464bc145#code) recovers the signer with ECDSA and requires the redeem signer or admin role on the factory.
- The [factory](https://etherscan.io/address/0xddfd84290166b373f34440fef99c05e498f71a84) lets its admin grant and revoke the redeem signer role.
