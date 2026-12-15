[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Savings book stops distributing if its signer moves to real code

Contract: VACPrivateSavingBook 0xe4f2af9ee22ae0e264217d95f71f38a03c915799
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe4f2af9ee22ae0e264217d95f71f38a03c915799#code)

Why this severity: Breaks only if the signer's account takes real code; the admin can install a new signer first.

What happens: This savings book sends USDT to its cash-flow contract when an operator presents an ECDSA signature from one stored signer key. If the signer's account takes real code, distributions stop until the admin sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with updateSigner before the signer's account moves to real code.

Evidence:
- [distrubute](https://etherscan.io/address/0xe4f2af9ee22ae0e264217d95f71f38a03c915799#code) requires the ECDSA-recovered address to equal the stored signer; the admin replaces it with updateSigner.
- It holds no USDT and has distributed nothing to its current [cash-flow contract](https://etherscan.io/address/0x1582018eff5f6101ab20cd4a3834539e3cf3a2f5).
- The [admin](https://etherscan.io/address/0xab219949c71b82d96366819e9d649ec8a5e0003e) is an account without code that has sent 148 transactions; it can also withdraw tokens directly.
