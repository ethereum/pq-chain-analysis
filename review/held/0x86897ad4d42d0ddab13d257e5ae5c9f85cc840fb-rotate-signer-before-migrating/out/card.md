[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token sale refuses signed purchases if its validator key takes real code

Contract: ALPHA_IDO 0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code)

Why this severity: Nothing breaks unless the validator's account takes real code, and the operator can replace that key first.

What happens: Signed purchases need an ECDSA signature from a stored validator key that the operator can replace. Its sale windows closed in July 2025, and the operator can reopen them. If the validator's account takes real code, signed purchases fail until the key is replaced; an EIP-7702 delegation still works.

What the team can do: Set a new validator key with setSignatureValidator before the current validator's account moves to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code) recovers the buyer's signature with ECDSA and compares it with the stored signatureValidator.
- [setSignatureValidator](https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code) lets the [operator](https://etherscan.io/address/0xbedc6b8863ced24568967cdb08460fceefb5c4ae) set a new validator key.
