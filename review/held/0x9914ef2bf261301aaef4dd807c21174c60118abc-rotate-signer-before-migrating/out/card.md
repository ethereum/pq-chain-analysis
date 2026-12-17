[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SushiFarmToken uninitialized; rotate admin keys before accounts take real code

Contract: SushiFarmToken 0x9914ef2bf261301aaef4dd807c21174c60118abc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code)

Why this severity: Uninitialized; once set up, an admin account with real code is refused until the owner replaces it.

What happens: SushiFarmToken's buy takes ECDSA-signed quotes from any key in its admins set. It is uninitialized: owner and admins are unset, supply is zero, and anyone can initialize it. An admin with real code stops recovering, so its quotes fail until the owner replaces it; an EIP-7702 delegation still works.

What the team can do: Call initialize, then replace any admin key with setAdminPermission before that key's account takes real code.

Evidence:
- [buy](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code) recovers the signer with ECDSA and requires admins[recovered] to be true.
- [setAdminPermission](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code) is onlyOwner and sets or clears any admin key.
- At the block [the contract](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#readContract) has no owner, zero supply and an unset initializer; initialize succeeds from any caller.
