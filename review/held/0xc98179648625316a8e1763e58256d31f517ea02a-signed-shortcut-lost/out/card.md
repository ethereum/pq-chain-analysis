[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge holders whose accounts take real code lose permit

Contract: LiquidityGaugeV6 0xc98179648625316a8e1763e58256d31f517ea02a · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code)

Why this severity: Only the signed permit is lost, and only when a holder's account takes real code; the direct approve still works.

What happens: This Curve gauge lets a holder approve a spender by signed permit or by a direct approve call. A holder whose account takes real code loses permit; EIP-7702 delegation still recovers. Approve still works, so nothing is locked. The live gauge holds 41,021.8 ynRWAx/USD LP tokens deposited by users.

What the team can do: Tell depositors that permit stops once their account takes real code; a direct approve call from the account still works.

Evidence:
- [permit](https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code) approves only when ECDSA recovery returns the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code) sets the caller's own allowance without any signature.
