[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Offchain resolver refuses a signer whose account takes real code

Contract: OffchainResolver 0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code)

Why this severity: Nothing breaks unless a stored signer's account takes real code; the owner Safe can replace that signer first.

What happens: This ENS resolver, set to the development environment, sends lookups to its gateway URL and accepts answers only when ECDSA recovers a signer in its stored set. If a stored signer's account takes real code, its answers fail until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace any stored signer with setSigners and removeSigner before that signer's account takes real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code) recovers the gateway signature with ECDSA and reverts unless it is a stored signer.
- [setSigners and removeSigner](https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code) let the owner, a 3-of-5 Safe, replace a signer.
- The stored signer [0xd0e0…2115](https://etherscan.io/address/0xd0e06f86f772262f957f5c89bdaff419461d2115) is listed at the block and holds no code.
