[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account owners who move to real code lose signed batches through this gateway

Contract: Gateway 0x54d7fdc2cce45878df9df81a9802e33d29f274e1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code)

Why this severity: Breaks only if an owner moves to real code; that owner can still send the same batch directly.

What happens: This gateway runs batches of calls for an account. Anyone can relay a batch an account owner signed with ECDSA, or the owner can send it directly. An owner whose account takes real code loses the signed batch; an EIP-7702 delegation keeps working, and direct sending stays open.

What the team can do: Tell account owners to send batches directly with sendBatchFromAccount before moving their own account to real code.

Evidence:
- [delegateBatch](https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code) recovers the sender from an ECDSA signature and runs the batch only if that sender owns the account.
- [sendBatchFromAccount](https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code) runs the same batch for an owner who calls it directly, with no signature.
