[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT whitelist signer must rotate its key before moving to real code

Contract: MasonBase 0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code)

Why this severity: Whitelist mints stop if the signing key moves to real code; the owner can replace the key first.

What happens: This NFT sale lets whitelisted buyers mint only with an ECDSA signature from one stored signing key, which the owner can replace. If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Both sales are off and nothing is minted yet.

What the team can do: Replace the signing key with setSigningAddress before moving that key's account to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code) recovers the buyer's signature with ECDSA and reverts unless it matches the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code) lets the owner, an account without code, replace the signing key.
