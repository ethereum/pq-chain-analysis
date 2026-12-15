[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Stored signers must be replaced before their accounts take real code

Contract: unnamed 0x287ed35ece368ad559ed6e493167c0d69889361a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code)

Why this severity: Once configured, signatures fail only if a signer's account takes real code; the owner can replace the signer first.

What happens: registerUser recovers an ECDSA signer and requires it in the signer mapping. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. This implementation is dormant: its database is unset, so registerUser reverts; its live owner can set it and replace signers.

What the team can do: Replace any signer key with setBifrostAddr before that signer's account takes real code.

Evidence:
- [The bytecode](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) recovers a signer with ecrecover and requires it in the signer mapping.
- [setBifrostAddr](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) lets the live owner 0x570ae8…8aef, an account without code, replace a signer key.
- [setDB](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) lets the live owner set the unset database; until then registerUser reverts.
