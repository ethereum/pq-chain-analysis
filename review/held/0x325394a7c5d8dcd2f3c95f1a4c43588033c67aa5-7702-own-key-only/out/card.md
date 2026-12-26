[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
This account's logic stops working if the account moves to real code

Contract: unnamed 0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5#code)

Why this severity: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.

What happens: This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its one function makes a call only on a signature that recovers the account itself. As real code the account could neither sign for that function nor send transactions.

What the team can do: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.

Evidence:
- [The logic](https://etherscan.io/address/0xb8a63f07d599f67c41440246f401bc6adbefcad7#code) runs a call only when the signature recovers the account; a test with another key is refused.
- [The account](https://etherscan.io/address/0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5) delegates to this logic and holds no ETH.
