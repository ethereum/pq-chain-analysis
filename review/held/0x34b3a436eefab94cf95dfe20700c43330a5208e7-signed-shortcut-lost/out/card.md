[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve cvcrvUSD gauge holders with real code lose permit, keep approve

Contract: LiquidityGaugeV6 0x34b3a436eefab94cf95dfe20700c43330a5208e7 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code)

Why this severity: Breaks only if a holder moves its account to real code, and approve still sets the same allowance.

What happens: This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. Permit is live: the gauge is killed, which only stops CRV emission; nobody holds a deposit at this date. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

What the team can do: Tell gauge token holders to call approve instead of permit once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code) requires ecrecover to return the owner and asks no contract through ERC-1271.
- [approve](https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code) sets the caller's allowance with no signature.
