[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT whitelist mint stops if its signing key's account takes real code

Contract: HannahGrey 0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c#code)

Why this severity: Breaks only if the signing key's account takes real code; the owner can set a new key first.

What happens: This NFT's whitelist mint is open, with 22 of 500 tokens minted, and accepts a minter only with an ECDSA signature from one stored signing key. If that key's account takes real code, whitelist mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Set a new signing key with setSigningAddress before the current key's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c#code) recovers the whitelist signature with ECDSA and requires it to equal the stored signing key.
- Only the [owner](https://etherscan.io/address/0xb77973fb8fdc505a9099eb5c13590be6144e9c22), an account without code, can replace the key with setSigningAddress.
