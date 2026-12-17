[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WTForks mint signers must be replaced before their accounts take real code

Contract: WTForks 0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code)

Why this severity: Nothing breaks unless a signer's account takes real code, and the owner can replace both signers first.

What happens: WTForks presale and public mints need a signature from one of two stored signers. If a signer's account takes real code, its signature recovers nothing and those mints revert until the owner replaces it; an EIP-7702 delegation still works. Both sales are open; no token minted in the last 90 days.

What the team can do: Call setSignerAddress to replace both stored signers before either signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [matchMessage](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) recovers each mint signature with ECDSA and requires it to equal one of two stored signers.
- [setSignerAddress](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) replaces both stored signers and is owner-only; the owner holds no code and has sent transactions.
- [The contract](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) has both sales open, 145 tokens minted, none in the last 90 days; both signers hold EIP-7702 delegations.
