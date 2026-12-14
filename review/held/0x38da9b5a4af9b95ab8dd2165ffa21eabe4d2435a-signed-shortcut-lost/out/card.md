[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token permit fails for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a#code)

Why this severity: Only a holder who moves its own account to real code loses permit; approve from the holder still works.

What happens: This Curve gauge's deposit token accepts a permit only if ECDSA recovers the owner; it never asks the owner through ERC-1271. A holder whose account takes real code loses permit; approve from the holder still works. No gauge token exists yet, so the path is dormant; deposits stay open.

What the team can do: Set allowances with approve from the holder's own account before moving that account to real code.

Evidence:
- [permit](https://etherscan.io/address/0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a#code) requires ecrecover to equal the owner, with no ERC-1271 branch.
