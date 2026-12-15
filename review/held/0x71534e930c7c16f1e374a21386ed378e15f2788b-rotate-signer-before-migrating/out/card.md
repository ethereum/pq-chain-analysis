[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Referral payouts stop if the claim signer's account takes real code

Contract: unnamed 0x71534e930c7c16f1e374a21386ed378e15f2788b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x71534e930c7c16f1e374a21386ed378e15f2788b#code)

Why this severity: Breaks only if the signer moves its account to real code; the admin can set a new signer first.

What happens: This proxy pays USDT claims to callers holding an ECDSA signature of its stored signer, a plain key account. If that account takes real code, claims fail until the admin sets a new signer; an EIP-7702 delegation keeps working. It is not paused and holds no USDT or ETH.

What the team can do: Set a new signer with setSigner before the current signer key's account moves to real code.

Evidence:
- The [implementation](https://etherscan.io/address/0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba#code) recovers the claim signature with ecrecover and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x71534e930c7c16f1e374a21386ed378e15f2788b#code) replaces the signer; only the admin role may call it, and the signer address holds that role.
