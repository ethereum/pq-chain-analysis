[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ankr POL pool notary must rotate its key before that account takes real code

Contract: PolygonPool_R8 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89 · project ankr
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x82af704a46d358b979f64b2e43823097312adf3d#code)

Why this severity: Nothing breaks unless the notary account takes real code; the owner replaces the key, and a delegation still works.

What happens: The pool takes an unstake fee in the Ankr token only when a signature recovers to its stored notary key. The key is set and holds no code; if its account takes real code, those unstakes revert until the owner rotates it. An unstake whose fee and use-before block are both zero skips the signature.

What the team can do: Keep the notary account free of contract code, or rotate the key with setNotary before that account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x82af704a46d358b979f64b2e43823097312adf3d#code) requires the unstake fee signature to recover to the stored notary key.
- [Ankr's documentation](https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx) names this address its POL pool.
- The pool [holds 7.3 POL](https://etherscan.io/address/0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89) — exactly its two pending stakes (6.198 and 1.105 tokens).
