[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unlock key transfers stop if a locksmith account moves to real code

Contract: KeyManager 0x9a1f43090307034dbfbe2ba20320ce815ff046d4 · project unlock-protocol
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1d135f35fbae00f943b893627ee6440658c91ed9#code)

Why this severity: Breaks only if a locksmith moves its account to real code; the owner can add a new locksmith first.

What happens: Unlock's KeyManager lends a membership key to the caller only with a transfer code signed by a locksmith, a key the owner lists. If a locksmith moves its account to real code, its codes are refused until the owner adds another locksmith; an EIP-7702 delegation keeps working.

What the team can do: Add a new locksmith with addLocksmith, and remove the old one, before a locksmith's account moves to real code.

Evidence:
- [transfer](https://etherscan.io/address/0x1d135f35fbae00f943b893627ee6440658c91ed9#code) recovers the code's signer with ECDSA and reverts unless it is a listed locksmith.
- The [owner](https://etherscan.io/address/0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9), a multisig needing 4 confirmations, adds and removes locksmiths.
