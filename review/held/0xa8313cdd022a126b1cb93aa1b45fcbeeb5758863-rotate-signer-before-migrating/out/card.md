[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Authority's signed subject changes stop if its account moves to real code

Contract: unnamed 0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863#code)

Why this severity: The authority account moving to real code stops its signed claims; the key is replaceable first.

What happens: Subject changes need the stored authority: its call or signed claim; a 2026-11-17 call added one. If that account takes real code, its signature stops counting; a 7702 delegation still recovers. The key is replaceable first: the authority stages a pending one, which accepts it; one is staged.

What the team can do: Replace the stored authority key before its account takes real code: the authority stages a new one and that address accepts it.

Evidence:
- The [code this address runs](https://etherscan.io/address/0x4ef190de1c6b0e9eee97faaed0a49de197c484bc#code) checks signed changes against the authority it stores.
- [A signed claim call](https://etherscan.io/tx/0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762) succeeded, and this contract's event names the stored authority.
