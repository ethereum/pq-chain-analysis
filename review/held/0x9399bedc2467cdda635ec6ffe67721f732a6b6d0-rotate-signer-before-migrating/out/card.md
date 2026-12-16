[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SportsIcon Lionesses mints stop if its fixed whitelist signer takes real code

Contract: SportsIconLionesses 0x9399bedc2467cdda635ec6ffe67721f732a6b6d0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code)

Why this severity: Breaks only if the fixed whitelist signer's account takes real code; no function can replace the key.

What happens: A mint accepts only an ECDSA signature that recovers to one whitelist signer set at deployment. No function replaces it, and the code never asks it to validate a signature. Minting is open: 299 of 1,000 tokens; if the signer's account takes real code, mints fail; an EIP-7702 delegation works.

What the team can do: Keep the whitelist signer's account free of real code; if it must take real code, deploy a replacement collection with a new signer first.

Evidence:
- [mint](https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code) recovers the signature with ECDSA and requires the signer set at deployment; it never asks a contract to validate.
- [The whitelist signer](https://etherscan.io/address/0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd) has no code; no function changes it and the code holds no ERC-1271 check.
- [Minting is open](https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code): 299 of 1,000 tokens exist, and a test mint with a matching signer succeeds in a simulated call.
