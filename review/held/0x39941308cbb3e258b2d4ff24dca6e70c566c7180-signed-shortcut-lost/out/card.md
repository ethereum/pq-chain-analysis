[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge holders whose accounts take real code lose permit but keep approve

Contract: LiquidityGaugeV6 0x39941308cbb3e258b2d4ff24dca6e70c566c7180
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code)

Why this severity: Only a holder that moves its account to real code loses permit; approve still sets the same allowance.

What happens: This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live: the gauge is not killed, but its supply is 0, so no holder has tokens yet.

What the team can do: Tell holders to call approve instead of permit once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code) requires the ECDSA-recovered address to equal the owner and never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code) sets the caller's allowance directly, with no signature.
