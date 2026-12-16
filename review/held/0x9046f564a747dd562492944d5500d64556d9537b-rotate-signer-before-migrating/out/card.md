[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LRDClaim stops accepting its verifier key once that signer takes real code

Contract: LRDClaim 0x9046f564a747dd562492944d5500d64556d9537b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code)

Why this severity: Works until the verifier account takes real code; the owner can replace the stored key with changeVerifier.

What happens: LRDClaim releases LRD from its bank wallet on a signature by its stored verifier key. When the verifier account takes real code, ecrecover returns nothing and exchanges revert until the owner replaces the key. At this block the bank holds no LRD, so exchanges fail; the owner can change the bank.

What the team can do: Replace the verifier key with changeVerifier before the verifier account takes real code; an EIP-7702 delegation still works.

Evidence:
- The [verified source](https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code) recovers the signer with ecrecover and requires it to equal the verifier stored for that id.
- [changeVerifier](https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code) and addVerifier are owner-only and replace or add a stored verifier key.
- At the block the stored verifier [0x68d2…](https://etherscan.io/address/0x68d239c712b88a862168c561ee144a870f72135d) has no code and the bank wallet holds 0 LRD.
