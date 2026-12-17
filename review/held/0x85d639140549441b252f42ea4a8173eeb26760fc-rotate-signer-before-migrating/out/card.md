[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MemeTournament signer keys must be replaced before moving to real code

Contract: MemeTournament 0x85d639140549441b252f42ea4a8173eeb26760fc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code)

Why this severity: Works until a role signer moves to real code; the access manager can grant the role to a new key first.

What happens: MemeTournament lets an NFT owner enter a tournament or claim a reward only with an ECDSA signature from a key holding the participation or reward role; one key outside the deployer holds both. A role key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Grant the signing roles to a new key with updateRole before 0x4c0bc5f9…8ee3 or the deployer moves its account to real code.

Evidence:
- [participate and claim](https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code) recover the EIP-712 signer with ECDSA and require it to hold the participation or reward role.
- [updateRole](https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code) lets the access manager grant roles; the deployer, an account without code, holds every role.
- [Role grant](https://etherscan.io/tx/0xb88e596581bd8f16297067a53360ef64b70926f0095927e07d97926f13aae0af): the deployer gives both signing roles to 0x4c0bc5f9…8ee3, an account without code.
