[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Market's indexer keys must be replaced before they move to real code

Contract: unnamed 0xc33f8610941be56fb0d84e25894c0d928cc97dde
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xc33f8610941be56fb0d84e25894c0d928cc97dde#code)

Why this severity: Works until an indexer account moves to real code; the admin can grant the role to a new key first.

What happens: Its bulk withdraw and bulk transfer of escrowed items need a signature from a key that holds its indexer role. Two keys hold that role. If one moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

What the team can do: Grant the indexer role to a new key and revoke the old one before an indexer account moves to real code.

Evidence:
- The [implementation's bytecode](https://etherscan.io/address/0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4#code) recovers the signer and requires that it hold the indexer role, else it reverts.
- Through the [proxy](https://etherscan.io/address/0xc33f8610941be56fb0d84e25894c0d928cc97dde#readProxyContract), two keys hold the indexer role and one admin key can grant and revoke it.
