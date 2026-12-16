[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
collectibleds minting stops once the owner's account takes real code

Contract: collectibleds 0x2bf3a72ce029412f24145238f8cedfe5d46e0354
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354#code)

Why this severity: Works until the owner's account takes real code; the owner can transfer ownership to a new key first.

What happens: Minting needs the owner's ECDSA signature over the token URI, caller and nonce. The owner has no code and can transfer ownership to a new key. Once the owner's account takes real code, its signatures stop recovering and minting fails until the key is replaced; an EIP-7702 delegation still works.

What the team can do: Transfer ownership to a new key before moving the owner's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354#code) recovers the signer with ECDSA and requires it to equal the stored owner before minting to the caller.
- [The owner](https://etherscan.io/address/0xda49994e683cc25b5a7c1f82ac3ede10b74f2798) is an account with no code and can call `transferOwnership` to replace itself.
- [The contract](https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354) has minted one collectible; further mints need the owner's signature.
