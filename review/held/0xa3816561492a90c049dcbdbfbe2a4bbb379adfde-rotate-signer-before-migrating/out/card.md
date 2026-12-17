[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
StakingManager boost deposits stop if the signer's account takes real code

Contract: StakingManager 0xa3816561492a90c049dcbdbfbe2a4bbb379adfde
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code)

Why this severity: Breaks only if the trusted signer's account takes real code; the owner can replace the key first.

What happens: The proxy's depositBoost requires an ECDSA recovery to equal the stored trusted signer. The signer is unset; the live owner can set one and staking is open. If the signer's account takes real code, depositBoost reverts until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Set the trusted signer with setTrustedSigner, and replace it before that account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [StakingManager](https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code) recovers each boost signature with ecrecover and compares it with trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code) is owner-only; the owner has no code and has sent transactions.
- [The proxy](https://etherscan.io/address/0xa3816561492a90c049dcbdbfbe2a4bbb379adfde#readContract) reports trustedSigner() zero, owner() 0xE9EE…, endBlock() 32,689,000 and holds the staked HGD tokens.
