[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Relationship storage admins must rotate their keys before moving to real code

Contract: RelationshipStorageV2Upgradable 0xf4b306fa2a554111be655c9368626da92ba776d9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf4b306fa2a554111be655c9368626da92ba776d9#code)

Why this severity: Breaks only if an admin's account takes real code, and the other admins can replace that key first.

What happens: This upgradeable proxy has six admins; three signatures upgrade it or change admins. ECDSA recovers signatures to an admin; addAdmin and removeAdmin replace admins. An admin whose account takes real code stops counting; four do, freezing upgrades and admin changes. EIP-7702 delegations still work.

What the team can do: Replace any admin key with addAdmin and removeAdmin before its account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [The contract](https://etherscan.io/address/0xf4b306fa2a554111be655c9368626da92ba776d9#code) recovers admin signatures with ECDSA and accepts only an admin; three of its six admins must sign an upgrade or admin change.
- In a [simulated state](https://etherscan.io/address/0xf4b306fa2a554111be655c9368626da92ba776d9#code), three test keys given the admin role sign addAdmin, removeAdmin and upgradeToWithSig; without the role they revert NotAdmin.
- The [creation transaction](https://etherscan.io/tx/0xa8d05b834db7a12cb5dcd83205aaba61a807bafef25c132e54a5ce3f0114c83e) sets six admins and a three-signature threshold; all six admin accounts have no code at the block.
