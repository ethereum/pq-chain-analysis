[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MetaPopit minter's signing key must be replaced before it takes real code

Contract: MetaPopitPublicSaleMinter 0xe7510c211e829f4182220f508a4ece1b0433df3d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe7510c211e829f4182220f508a4ece1b0433df3d#code)

Why this severity: Nothing breaks unless the authorizer key's account takes real code, and the admin can replace that key first.

What happens: Buyers mint here with a signature, recovered with ECDSA, from a key that holds the authorizer role. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale window closed in April 2022, and the admin or operator can reopen it.

What the team can do: Grant the authorizer role to a new key and revoke the old one before moving the authorizer key's account to real code.

Evidence:
- [isAuthorized](https://etherscan.io/address/0xe7510c211e829f4182220f508a4ece1b0433df3d#code) recovers the mint signature with ECDSA and accepts it if the signer holds the authorizer role.
- The [admin](https://etherscan.io/address/0x92deb1a25a2e43867600c5db449562e68161e71d) can grant that role to a new key and revoke the old one.
