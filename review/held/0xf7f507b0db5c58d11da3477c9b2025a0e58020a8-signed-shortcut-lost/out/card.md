[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A Timeless vault-token holder whose account takes real code loses permit

Contract: UniswapV3xPYT 0xf7f507b0db5c58d11da3477c9b2025a0e58020a8 · project timeless
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code)

Why this severity: A holder loses only the signed way, and only by moving its own account to real code; the direct call keeps working.

What happens: A Timeless vault token grants allowances without gas: a permit signature must recover to the holder the caller names. A holder whose account takes real code loses permit and must call approve; an EIP-7702 delegation still recovers. The token had no supply and its vault held no asset at the block.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code) sets an allowance only when the signature recovers to the owner argument the caller names.
- [approve](https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code) sets the caller's own allowance without any signature, so the same act stays open by a direct call.
