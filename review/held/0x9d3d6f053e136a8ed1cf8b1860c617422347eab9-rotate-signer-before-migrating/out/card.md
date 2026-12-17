[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Rotate the CRD airdrop admin key before its account takes real code

Contract: CRDNetworkAirdropV3 0x9d3d6f053e136a8ed1cf8b1860c617422347eab9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code)

Why this severity: Works until the admin account takes real code; the owner can rotate the key first.

What happens: CRDNetworkAirdropV3 holds 33,093,000 CRD and pays each address once 3,000 CRD when its stored admin key signs the claim with ECDSA. The owner can replace the admin key with resetAdmin. If the admin account takes real code first, claimReward rejects every signature until a new admin is set.

What the team can do: Call resetAdmin from the owner account to replace the admin key before that signer's account takes real code.

Evidence:
- [Verified source](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) recovers the claim signature with ecrecover and requires it to equal the stored admin.
- [resetAdmin](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) lets the owner replace the admin key; at the block the owner and admin accounts have no code.
- The [verified source](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) pays 3,000 CRD per claim from a pool of 33,093,000 CRD.
