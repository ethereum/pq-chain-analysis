[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
YUGE sale refuses signatures from its signer once that account has real code

Contract: YugeSale 0x572fa103beb8ec75f20565bdff17fb08508093ca
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the administrator can grant the role to a new key.

What happens: The YUGE sale sells YUGE for ETH, USDC or USDT. Each buy or claim needs one ECDSA signature from a signer-role holder; that holder has no code today. If it takes real code (an EIP-7702 delegation still works), the sale refuses its signatures until the administrator grants the role to a new key.

What the team can do: Grant the signer role to a new key before the current signer's account takes real code.

Evidence:
- The [sale's code](https://etherscan.io/address/0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e#code) recovers each signature with ECDSA and counts it only when the recovered account holds the signer role.
- A [buy](https://etherscan.io/tx/0x3ad8eb1b82fc3fe3695284e4201457e46aa3869b268839e44ac1d70a7464b725) on 2026-11-05 took 5 USDT and sent 13,874.78 YUGE; with the signer's role removed, the same call fails the signature check.
- The signer [0x9225283cd170ea88142e62f2c87b833e77b02ef6](https://etherscan.io/address/0x9225283cd170ea88142e62f2c87b833e77b02ef6) has no code and has never sent a transaction; the [administrator](https://etherscan.io/address/0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b) can grant the role to a new key.
