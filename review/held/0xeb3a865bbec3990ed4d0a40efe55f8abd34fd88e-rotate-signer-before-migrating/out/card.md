[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Art sale extension must rotate its reveal key before it takes real code

Contract: ARTBYJARTHURDRAWINGS_EXTENSION 0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code)

Why this severity: Nothing breaks unless the reveal key's account takes real code, and the owner can replace that key.

What happens: This extension reveals tokens for minting only with a signature from its stored randomizer key. Idle since its last reveal window closed in February 2023; the owner could restart it. If that key's account takes real code, reveals fail until the key is replaced; an EIP-7702 delegation works.

What the team can do: Replace the randomizer key with configure_contract before that key's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [rollDice](https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code) recovers the signature with ECDSA and reverts unless it matches the stored randomizer address.
- [configure_contract](https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code) replaces that key for the owner or an admin; giveaway lets them mint without a signature.
- The [collection](https://etherscan.io/address/0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb#code) lists this extension; it holds no ETH and a mint costs 0.1 ETH.
