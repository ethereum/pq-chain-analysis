[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge permit stops for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code)

Why this severity: Only the gasless permit breaks, and only after a holder moves to real code; approve still works.

What happens: This Curve gauge holds users' fxUSD/USDaf LP deposits; at the block it holds none. Its permit needs an ECDSA signature that recovers to the holder, and no guard closes it. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

What the team can do: Use approve from the holder's own account instead of permit once that account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code) requires the ECDSA signer to equal the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code) sets the same allowance by a direct call from the holder.
