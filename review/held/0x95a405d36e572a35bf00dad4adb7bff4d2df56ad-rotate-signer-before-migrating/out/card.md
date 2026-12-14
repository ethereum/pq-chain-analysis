[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Alba mint signers must rotate their keys before their accounts take real code

Contract: AlbaDelegate 0x95a405d36e572a35bf00dad4adb7bff4d2df56ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code)

Why this severity: Nothing breaks until a signer moves that account to real code; the manager can replace the key before that.

What happens: Alba collections delegate mint approval to this contract. An approval counts only when its signature recovers by ECDSA to a stored signer key; the set holds one key. When a signer's account takes real code, its approvals fail until the manager replaces the key; an EIP-7702 delegation keeps working.

What the team can do: Replace the mint signer key with changeMintSigners before that signer's account takes real code.

Evidence:
- [verifyMint](https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code) checks each mint approval against the stored signer set, recovering the signature by ECDSA.
- [changeMintSigners](https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code) replaces the stored set and is open only to the manager role.
- [The proxy](https://etherscan.io/address/0x95a405d36e572a35bf00dad4adb7bff4d2df56ad) stores the live signer set in its own storage: one mint signer key, replaceable by the one manager key.
