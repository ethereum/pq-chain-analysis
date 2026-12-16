[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sacrifice claim stops accepting signatures if the signing key takes real code

Contract: GGSacrifice 0x8cf70100ee87a3105a4db1b5a941e3e43b004a94
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cf70100ee87a3105a4db1b5a941e3e43b004a94#code)

Why this severity: Nothing breaks unless the signing key moves its account to real code, and the owner can replace it first.

What happens: The claim is closed at the block; the owner can reopen it. Seekers holders then send their NFTs to a dead address with a signature from the stored signer. If that signer takes real code, sacrifice reverts for every signature until the owner replaces the key; an EIP-7702 delegation keeps working.

What the team can do: Replace the signing key with setSigner before that key's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8cf70100ee87a3105a4db1b5a941e3e43b004a94#code) recovers the signature with ECDSA and requires it to match the stored signer in sacrifice.
- The [owner](https://etherscan.io/address/0x8a02bef07e96b9a89cdd5870b550f158835cdfe5) can replace the signer with setSigner and reopen the closed claim with setOpen.
- The stored [signer](https://etherscan.io/address/0xbead558c7ed28278b2113e3bfb7811029647ccaa) is an account without code at the block.
