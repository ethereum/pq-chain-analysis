[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Primitive position holders whose accounts take real code lose permit

Contract: PrimitiveManager 0x54522da62a15225c95b01bd61ff58b866c50471f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The manager mints its position tokens to users' accounts; an owner approves an operator over them by signed permit or by a direct call. An owner whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and the direct call still works.

What the team can do: Tell holders that permit stops once their account takes real code; a direct setApprovalForAll call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [setApprovalForAll](https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code) grants the caller's own operator approval with no signature.
