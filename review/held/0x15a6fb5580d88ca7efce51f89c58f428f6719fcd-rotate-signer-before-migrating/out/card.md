[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account owners who move to real code lose signing for their accounts

Contract: PersonalAccountRegistry 0x15a6fb5580d88ca7efce51f89c58f428f6719fcd
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code)

Why this severity: Breaks only if an owner moves to real code; direct calls stay open and another owner key can be added.

What happens: Each personal account answers signature checks by asking this registry whether an ECDSA signature recovers to one of its owners. An owner whose account takes real code stops passing; an EIP-7702 delegation keeps working, and direct calls stay open. No account has been deployed through it yet.

What the team can do: Tell account owners to add another owner key with addAccountOwner before moving their own account to real code.

Evidence:
- [isValidAccountSignature](https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code) recovers the signer with ECDSA and accepts it only if it is a current owner of the account.
- [executeAccountTransaction](https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code) lets a current owner act for the account by calling it directly, with no signature.
