[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ProjectSale signer must rotate its key before moving to real code

Contract: ProjectSale 0x86b6ae1c53e737bb34ea3f275dcb750fd892e635 · project finceptor
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code)

Why this severity: Nothing breaks unless the signer moves its account to real code, and its admin can replace the key first.

What happens: The register and deposit functions need an ECDSA signature from a signer-role account. If that signer takes real code, its signatures fail and both calls revert until a new key gets the role; an EIP-7702 delegation still works. The sale ended in September 2025 and is sold out; admins can reopen it.

What the team can do: Grant the signer role to a new key and revoke the old one before moving the signer account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code) recovers each register and deposit signature with ECDSA and checks the signer role.
- [`grantRole` and `revokeRole`](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code) let the role's admin replace the signer; the admin can also set new sale times and raise the cap.
- The [sale rounds](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635) ran from 12 to 23 September 2025 and the sale is sold out, with 72 participants.
