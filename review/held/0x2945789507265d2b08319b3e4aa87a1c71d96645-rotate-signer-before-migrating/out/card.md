[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
AlbaCodeStore upload signers must rotate their keys before moving to real code

Contract: AlbaCodeStore 0x2945789507265d2b08319b3e4aa87a1c71d96645
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code)

Why this severity: Dormant and uninitialized; nothing breaks unless a signer's account takes real code, and its key can be replaced first.

What happens: The signed upload path is dormant: this uninitialized implementation has no upload signers. Anyone can initialize it, become manager and set upload signers. Uploads need a signer's ECDSA signature; a signer whose account takes real code is refused until replaced; EIP-7702 delegations still work.

What the team can do: Initialize it with a manager you control and replace any upload signer's key with changeSigners before that signer takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) checks uploads with ECDSA against the upload signers set, and changeSigners replaces the set.
- The initializer slot is 0 and [initialize](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) succeeds from any address, granting manager and admin roles.
- The EIP-1967 proxy [0xa596abad907afd1424c83bfb4475e9aa4bce3d24](https://etherscan.io/address/0xa596abad907afd1424c83bfb4475e9aa4bce3d24#code) runs this code and holds the initialized state; it is the address in use.
