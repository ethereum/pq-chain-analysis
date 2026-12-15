[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ENS resolver rejects gateway answers if its signer moves to real code

Contract: NameflickENSResolver 0x1a801add97b35b17ba9968986ceacd2cd6e74834
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code)

Why this severity: Breaks only if a signer moves its account to real code; the owner can add a new signer and remove the old one first.

What happens: This ENS resolver sends name lookups to an offchain gateway and accepts an answer only if a key in its signer list signed it with ECDSA. If a signer's account takes real code, its answers stop verifying; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigners and remove the old one before moving a signer's account to real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code) recovers the gateway's ECDSA signature and requires the signer to be in the owner-managed list.
