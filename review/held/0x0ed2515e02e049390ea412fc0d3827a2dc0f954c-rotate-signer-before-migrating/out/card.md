[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Red envelope claims stop if the signer key's account moves to real code

Contract: RedEnvelope 0x0ed2515e02e049390ea412fc0d3827a2dc0f954c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code)

Why this severity: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer first.

What happens: Claimants open its ETH envelopes with a password and an ECDSA signature from one stored signer key. If that key's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation still works. Creators reclaim their ETH after a day unsigned. It holds no ETH now.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- [openEnvelope](https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code) requires that the signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code) lets the owner, an account with no code, replace the signer.
