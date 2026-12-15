[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT voucher mints stop if the voucher signer's account takes real code

Contract: SignatureERC721 0x74677bfdd1d1f8a8719832dae448b0d51cfba24a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x07d2bf02c760b7606edd5df3d71c7ab1fd6972f6#code)

Why this severity: Breaks only if the signer key moves to real code; the owner can grant the signer role to a new key first.

What happens: Wabi Sabi Pass mints NFTs to a buyer who presents a voucher signed with ECDSA by a holder of its signer role. If that signer's account moves to real code, new vouchers stop working; an EIP-7702 delegation keeps working.

What the team can do: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x74677bfdd1d1f8a8719832dae448b0d51cfba24a#code) recovers the voucher's signer with ECDSA and requires it to hold the signer role.
- [grantRole and revokeRole](https://etherscan.io/address/0x74677bfdd1d1f8a8719832dae448b0d51cfba24a#code) let an admin replace the signer; the owner can make itself an admin.
