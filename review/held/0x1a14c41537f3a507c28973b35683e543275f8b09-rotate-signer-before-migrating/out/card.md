[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sales721 purchases stop if the server key it trusts moves to real code

Contract: Sales721 0x1a14c41537f3a507c28973b35683e543275f8b09
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code)

Why this severity: Breaks only if the server key's account takes real code; the owner can replace the key first.

What happens: Sales721 sells NFTs in flash sales; each purchase needs a signature it recovers with ECDSA and compares with a stored server key. Here the key is unset and no sale exists yet; the owner can set the key. If the key's account takes real code, purchases stop; an EIP-7702 delegation keeps working.

What the team can do: Replace the server key with setServerAddress before moving that key's account to real code.

Evidence:
- [purchase](https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code) requires ecrecover of the signed hash to equal serverAddress.
- [setServerAddress](https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code) lets the owner replace the server key at any time.
