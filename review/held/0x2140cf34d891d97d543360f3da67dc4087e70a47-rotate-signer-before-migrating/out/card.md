[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge minting stops if its approver or notary key moves to real code

Contract: BridgeMinter 0x2140cf34d891d97d543360f3da67dc4087e70a47
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code)

Why this severity: Breaks only if the approver or notary account moves to real code; the owner can replace either key first.

What happens: This bridge mints Elevate Bridged Token to a receiver only when both the stored approver key and the stored notary key sign the transfer with ECDSA. If either key's account moves to real code, its signature stops matching and minting stops; an EIP-7702 delegation keeps working.

What the team can do: Replace the approver or notary key with setApprover or setNotary before moving that key's account to real code.

Evidence:
- [bridge](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) requires a signature recovered with ecrecover from both the approver and the notary before it mints.
- [setApprover and setNotary](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) let the owner, an account that has sent transactions, replace either key.
