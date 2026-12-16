[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant redemption burn trusts a signer key that stops at real code

Contract: UserRedemption 0x8e43de2cbbd0624e1177e772d34f6edecdbecfef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.

What happens: Its burn accepts only an ECDSA signature from the signer in storage; if that account takes real code the signature is refused, while an EIP-7702 delegation still works. The owner can replace the signer with changeSigner. The path is dormant: the token it transfers has no code at the block.

What the team can do: Call changeSigner from the owner account to replace the signer before that signer's account takes real code.

Evidence:
- [burn](https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code) recovers the signer with ECDSA and requires it to equal the signer kept in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code) replaces the signer; only its owner [0x306d…a324](https://etherscan.io/address/0x306d96a3d28910693ae9ee8fb41fe660f98ca324), an account without code, can call it.
- The signer is [0x23e3…0830](https://etherscan.io/address/0x23e37184aba67f7f2865c94985d139f183f40830), an account without code; the token it transfers [0x5cb1…17b3](https://etherscan.io/address/0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3) has none at the block.
