[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BurnMarket's signed entries fail for a signer whose account takes real code

Contract: BurnMarket 0x825058ef7517b02c6049bbdb1eba44ff9e632f3d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code)

Why this severity: No sale has a signer now; one set later stops counting once its account takes real code, and the owner can replace it.

What happens: BurnMarket sells and raffles items; a sale with a stored signer admits only entries that signer signed with ECDSA. No sale sets a signer and all 112 had ended by 24 November 2023; the owner can add or edit sales. A signer whose account takes real code stops counting; a 7702 delegation still works.

What the team can do: Set a new signer with updateItem before a sale signer's account moves to real code; no sale sets a signer today.

Evidence:
- [_checkSignature](https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code) compares a sale's stored signer with the ECDSA signer of the entrant, sale id and quantity.
- [updateItem](https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code) lets the owner, a plain account at the block, replace any sale and its signer.
- [items](https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code) holds 112 sales, none with a signer; the last closed on 24 November 2023.
