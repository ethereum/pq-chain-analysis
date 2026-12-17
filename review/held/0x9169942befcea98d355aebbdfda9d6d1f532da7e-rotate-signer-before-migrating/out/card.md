[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MultisigIssuer owner keys must rotate before their accounts take real code

Contract: MultisigIssuer 0x9169942befcea98d355aebbdfda9d6d1f532da7e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code)

Why this severity: Nothing breaks until an owner's account takes real code, and the other owners can replace that key first.

What happens: A minimal proxy of a RuBa mint issuer: signatures must recover by plain ECDSA to stored owners. Two of its three owners must sign; an owner whose account takes real code loses its signature until the others swap in a fresh key. Its burn allowance shows signed mints have already run.

What the team can do: Replace any owner key with addOwner and removeOwner before that account takes real code; a 7702 delegation keeps working.

Evidence:
- The [verified source](https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code) recovers each signature with plain ECDSA and reverts unless it matches a stored owner.
- `addOwner` and `removeOwner` let the current owners swap a key by signed call ([code](https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code)).
- Its three owner accounts hold no code today ([proxy](https://etherscan.io/address/0x9169942befcea98d355aebbdfda9d6d1f532da7e)).
