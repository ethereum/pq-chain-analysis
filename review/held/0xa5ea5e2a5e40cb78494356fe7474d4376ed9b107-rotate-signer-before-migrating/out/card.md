[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
REP FLEX NFT mints stop if its signer moves to real code unrotated

Contract: REPERC721Upgradeable 0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code)

Why this severity: Breaks only if the signer moves its account to real code; the admin can add a new signer first.

What happens: This NFT mints only with an ECDSA signature from an account holding its signer role. It is not paused and no tokens exist yet. If the signer's account takes real code, minting stops; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigner and remove the old one before moving the signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code) recovers each mint signature with ECDSA and requires the signer role.
- An [admin](https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code) can add and remove signers with addSigner and removeSigner.
