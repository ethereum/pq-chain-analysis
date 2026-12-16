[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFTViralERC1155: vouchers stop redeeming if the minter takes real code

Contract: NFTViralERC1155 0x86e63de7695d28c57dd52a832cd1fa7206ff1033
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code)

Why this severity: Works until the minter's account takes real code; the admin can replace the minter key first.

What happens: A buyer redeems a mint voucher whose ECDSA-recovered signer must hold the minter role, paying the price to its payee. If the minter's account takes real code, vouchers stop redeeming; the admin can replace the key first. An EIP-7702 delegation keeps working.

What the team can do: Grant MINTER_ROLE to a new key and revoke the old minter key before that account takes real code.

Evidence:
- [Verified source](https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code) recovers the voucher signer with ECDSA and requires the address to hold the stored minter role; no ERC-1271 check is present.
- [AccessControl](https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code) lets the minter role's admin grant and revoke the role, so the key can be replaced.
- [0x332d95451626910bac3d21a1df84fa6e0e5d06ac](https://etherscan.io/address/0x332d95451626910bac3d21a1df84fa6e0e5d06ac#code) holds the minter and admin roles at the block and has no code.
