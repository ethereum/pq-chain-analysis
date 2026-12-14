[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token permit fails for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c#code)

Why this severity: Only a holder who moves its own account to real code loses permit; approve from the holder still works.

What happens: This Curve gauge token accepts a permit only if ECDSA recovers the owner; it asks no ERC-1271 wallet. A holder whose account takes real code loses permit; approve from the holder still works, and an EIP-7702 delegation keeps working. No gauge token exists, so permit is dormant; deposits stay open.

What the team can do: Approve spenders with approve, not permit, from any holder account that has moved to real code.

Evidence:
- [permit](https://etherscan.io/address/0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c#code) requires ecrecover to equal the owner.
