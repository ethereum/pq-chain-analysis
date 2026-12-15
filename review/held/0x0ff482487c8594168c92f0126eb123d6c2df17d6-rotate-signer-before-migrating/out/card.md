[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trait oracle stops taking updates if its signer's account takes real code

Contract: ArtblocksOracle 0x0ff482487c8594168c92f0126eb123d6c2df17d6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can replace the signer first.

What happens: This oracle records NFT traits and accepts new traits and updates only with an ECDSA signature from one stored oracle signer. If that signer's account takes real code, its signatures stop counting and no update is accepted; an EIP-7702 delegation keeps working.

What the team can do: Replace the oracle signer with setOracleSigner before that key's account takes real code.

Evidence:
- [_requireOracleSignature](https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code) recovers the signer with ECDSA and requires it to equal the stored oracleSigner.
- [setOracleSigner](https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code) lets the owner, an account with no code, replace the signer.
