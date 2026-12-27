[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Certificate NFT stops minting if its voucher signer moves to real code

Contract: CompanionNFT 0xd2c710a1934a15ab62facacaae90f8e71f2c8543
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd2c710a1934a15ab62facacaae90f8e71f2c8543#code)

Why this severity: Breaks only if the voucher signer's account takes real code; an admin can grant the role to a new key first.

What happens: This NFT mints a certificate to a caller holding a voucher signed with ECDSA by a voucher signer or an admin. If that signer's account takes real code, its vouchers are refused until an admin grants the role to another key; an EIP-7702 delegation keeps working. Nothing has been minted yet.

What the team can do: Grant VOUCHER_SIGNER_ROLE to a new key and revoke the old one before the voucher signer's account takes real code.

Evidence:
- [mintWithVoucher](https://etherscan.io/address/0xd2c710a1934a15ab62facacaae90f8e71f2c8543#code) recovers the voucher's signer with ECDSA and requires it to hold the voucher signer role.
- The [admin](https://etherscan.io/address/0xc11bc3c2f9fed21dac0bdba94c8857c4a3cb807c), a key account, can grant and revoke that role.
