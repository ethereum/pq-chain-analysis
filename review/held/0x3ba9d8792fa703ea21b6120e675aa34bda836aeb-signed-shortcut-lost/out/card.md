[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token permit fails for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3ba9d8792fa703ea21b6120e675aa34bda836aeb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3ba9d8792fa703ea21b6120e675aa34bda836aeb#code)

Why this severity: Only a holder who moves its own account to real code loses permit; approve from the holder still works.

What happens: This Curve gauge token accepts a permit only when ECDSA recovers the owner, with no ERC-1271 branch. A holder whose account takes real code loses permit; approve from the holder still works. No token exists yet, so permit is dormant; the gauge is killed, which stops only its CRV rewards.

What the team can do: Use approve from the holder's own account instead of permit once that account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x3ba9d8792fa703ea21b6120e675aa34bda836aeb#code) requires ecrecover to equal the owner.
