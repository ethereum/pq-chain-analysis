[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve cvxprismLP gauge permit stops working for holders with real code

Contract: LiquidityGaugeV6 0x3461c04df342eec0d89e8481396d85075aab3214
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code)

Why this severity: Permit fails only after a holder moves to real code; a direct approve call still sets the allowance.

What happens: This Curve gauge token lets a holder set an allowance with an ECDSA-signed permit and has no smart-wallet check. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. Permit has no pause, but no gauge tokens exist at this date.

What the team can do: Call approve directly from the account instead of signing a permit once the account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code) requires the ECDSA-recovered address to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code) sets the same allowance for the caller with no signature.
