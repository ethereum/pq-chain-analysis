[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Payroll owner must rotate its key before that account takes real code

Contract: Payroll 0x9989c0c19db60f6243c1009371612233aa4711d1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code)

Why this severity: Nothing breaks unless the owner's account takes real code, and transferOwnership can replace the key first.

What happens: Payroll approves relayed calls only when an ECDSA signature recovers to its owner, which transferOwnership can replace. If the owner's account takes real code, recovery returns nothing and relayed calls are refused; an EIP-7702 delegation still works. No salary exists yet; direct calls still work.

What the team can do: Call transferOwnership to move ownership to a new key before the owner account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [The verified source](https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code) recovers the approval signature with ECDSA and approves a relayed call only when it equals the stored owner.
- [The owner](https://etherscan.io/address/0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8) is an active account with no code; transferOwnership replaces it and other callers are refused.
- [The contract](https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code) has no salary yet (nextSalaryId is 1) and holds no ETH at the block.
