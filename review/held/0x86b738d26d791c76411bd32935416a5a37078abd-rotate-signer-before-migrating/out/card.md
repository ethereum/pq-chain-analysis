[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TapTapSwap claim signers must be replaced before moving to real code

Contract: TapTapSwap 0x86b738d26d791c76411bd32935416a5a37078abd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#code)

Why this severity: Claims stop when a signer's account takes real code; the admin can grant the role to a new key first.

What happens: TapTapSwap pays its base token, TAP, to a caller who shows a claim signed with ECDSA by a holder of its signer role. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no TAP at this block, so claims cannot pay until it is refilled.

What the team can do: Grant SIGNER_ROLE to a new key and revoke the old one before a signer's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#code) recovers the signer with ecrecover and requires it to hold SIGNER_ROLE before paying.
- [Two accounts](https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#readContract) hold the signer role; one of them is also the only admin.
