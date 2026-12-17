[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Nvest launches stop if the platform signer's account takes real code

Contract: NvestFactory 0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 12 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code)

Why this severity: Launches need the signer key's ECDSA signature; the owner can replace it, so the holder must rotate before migrating.

What happens: Creators pay a launch fee here; each launch needs the creator's and the platform signer's signatures. Its signature is recovered with ecrecover against a stored key the owner can replace. If that account takes real code, launches stop until the key is replaced; an EIP-7702 delegation keeps working.

What the team can do: Rotate the signer key with setSigner before that account takes real code; an EIP-7702 delegation can keep the current key.

Evidence:
- The [launch code](https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code) recovers the platform signer's signature with ecrecover and requires the stored signer's key.
- [setSigner replaces the stored signer](https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code); the same account is owner, relayer and signer today and holds no code.
- A [real launch](https://etherscan.io/tx/0x1281242bc7a233393750501a5f3442cfe5393553cc41dead0fd6a7ed6a9f885d) succeeded through this factory, and launches are not paused.
