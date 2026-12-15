[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bonfire signed burns stop if its signer key moves to real code

Contract: Bonfire 0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code)

Why this severity: Works until the signer key moves to real code; the admin, a 2-of-6 Safe, can replace that key first.

What happens: Bonfire burns old Dice and World Pass NFTs and mints new ones when a request carries an ECDSA signature of one stored signer key. If that key's account takes real code, signed burns stop; a delegation keeps working, and dice-only and Scarred burns need no signature.

What the team can do: Replace the burn signer with setAllowedSigner before that key's account moves to real code.

Evidence:
- [bonfireBurn](https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code) recovers the request's signer with ECDSA and accepts it only if it equals allowedSigner.
- [setAllowedSigner](https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code) lets the admin role, held by a 2-of-6 Safe, replace the signer key.
