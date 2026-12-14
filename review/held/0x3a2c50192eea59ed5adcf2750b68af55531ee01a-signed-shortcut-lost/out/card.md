[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge permit stops for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3a2c50192eea59ed5adcf2750b68af55531ee01a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code)

Why this severity: Only the signed permit is lost for an account with real code; a direct approve still sets the allowance.

What happens: This Curve gauge token sets an allowance through permit only when ECDSA recovers the owner; it never asks an account with real code. Such holders lose permit and keep approve; an EIP-7702 delegation keeps working. Permit is live and not paused, but nobody holds the gauge token at this block.

What the team can do: Tell holders that permit stops for accounts that take real code; they can call approve directly instead.

Evidence:
- [permit](https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code) requires ecrecover(digest, v, r, s) == owner and has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code) lets the holder set the same allowance with a direct call.
