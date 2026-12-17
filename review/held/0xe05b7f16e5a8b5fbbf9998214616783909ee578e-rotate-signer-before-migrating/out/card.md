[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Commoners whitelist signatures fail once a signer's account takes real code

Contract: Proxy 0xe05b7f16e5a8b5fbbf9998214616783909ee578e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code)

Why this severity: Signatures from a signer whose account takes real code fail; the admin can replace that signer with setAuth.

What happens: The proxy runs Commoners; whitelist mint checks signatures from stored signers. It is uninitialized with whitelist mint off; the admin can initialize, open minting and replace them with setAuth. A signer whose account takes real code stops working until replaced; an EIP-7702 delegation still works.

What the team can do: Call setAuth to replace any authorized signer before moving that signer's account to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code) requires saleStatus 1 and a signature that recovers to an address in the stored auth set.
- [setAuth](https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code) is admin-only and sets any address in the signer set; the admin account has no code and has sent transactions.
- The [proxy](https://etherscan.io/address/0xe05b7f16e5a8b5fbbf9998214616783909ee578e#code) delegates to Commoners; it is uninitialized and whitelist minting reverts at this block.
