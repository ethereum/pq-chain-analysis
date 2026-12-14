[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token holders whose accounts take real code lose permit

Contract: LiquidityGaugeV6 0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code)

Why this severity: Breaks only if a holder moves its account to real code; that holder can still call approve directly.

What happens: This Curve gauge for the USD3rgUSD pool accepts a permit only as an ECDSA signature of the token holder. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. Permit is open, but nothing is staked at the block.

What the team can do: Tell holders to set allowances with approve, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code) requires that ecrecover of the signed digest equals the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code) sets the caller's allowance directly, without a signature.
