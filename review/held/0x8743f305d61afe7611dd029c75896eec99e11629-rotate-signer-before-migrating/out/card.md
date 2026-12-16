[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFTSale never initialized; signer key must rotate before it takes code

Contract: NFTSale 0x8743f305d61afe7611dd029c75896eec99e11629
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code)

Why this severity: Breaks only if the signer account takes real code after setup; the owner can set a new signer first.

What happens: This NFTSale is uninitialized: no owner or signer, no name or supply, no ETH. Anyone can initialize it and become owner with a signer they choose. Presale and token-phase requests then need that signer's ECDSA signature; the owner can set a new signer before it takes real code.

What the team can do: Before a signer account takes real code, set a new signer with setSigner; initialize the sale with a signer that can be replaced.

Evidence:
- [initialize](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code) is public with its initializer guards unset, so anyone can set up the sale with an owner and signer.
- [presale](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code) requires a signature recovering with ECDSA to the stored signer; setSigner is owner-only.
- [The sale](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#readContract) reports owner() and signer() zero, empty name and maxSupply 0.
