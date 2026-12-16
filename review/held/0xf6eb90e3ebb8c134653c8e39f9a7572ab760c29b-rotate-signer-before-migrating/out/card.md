[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WireNode owner must hand over ownership before moving to real code

Contract: WireNode 0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b#code)

Why this severity: Allowlist passes work until the owner's account takes real code; the owner can first move ownership to another key.

What happens: WireNode sells ERC-1155 tokens; its allowlist mint accepts a pass only if the stored owner signed it with ECDSA. If the owner's account takes real code, every pass fails; an EIP-7702 delegation keeps working. Public mint is off and no token of its two ids has been minted.

What the team can do: Transfer ownership to a key that will keep signing before the owner's account takes real code.

Evidence:
- [isValidAccessMessage](https://etherscan.io/address/0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b#code) recovers the pass signature and accepts it only when it equals the owner.
