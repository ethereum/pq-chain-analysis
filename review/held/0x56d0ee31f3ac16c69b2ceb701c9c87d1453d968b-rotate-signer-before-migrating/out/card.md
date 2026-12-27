[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Receipt checks stop if the issuer key moves to real code unrotated

Contract: ReceiptControllerPublic 0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b#code)

Why this severity: Breaks only if the issuer account moves to real code; the owner can authorize a new issuer first.

What happens: It approves a receipt for minting only if an authorized issuer signed it with ECDSA. One authorized issuer is the owner's own account, which has no code. If it moves to real code, its signatures stop counting until the owner adds another key; an EIP-7702 delegation keeps working.

What the team can do: Authorize a new issuer key with setIssuer before moving the issuer account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b#code) recovers the receipt signature with ECDSA and requires an authorized issuer.
- The [owner](https://etherscan.io/address/0x03cfde06db9dd820ab0f467e43f93026afb2d277) is an authorized issuer and can add or remove issuers with setIssuer.
