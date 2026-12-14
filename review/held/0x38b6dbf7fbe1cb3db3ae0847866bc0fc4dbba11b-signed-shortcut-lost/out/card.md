[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve RLUSD/EURC LP holders whose accounts take real code lose permit

Contract: CurveTwocryptoOptimized 0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code)

Why this severity: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.

What happens: This Curve RLUSD/EURC pool's LP token takes an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is dormant: no LP tokens exist and the pool holds neither coin, but anyone can deposit again.

What the team can do: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code) requires the ECDSA-recovered address to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code) sets the caller's own allowance without a signature.
- A [swap](https://etherscan.io/tx/0x96b6a3b4cbc60f7b12213ec5e3238c533ef81964c7572b1683e6659287876551) made the pool's last price update; its LP supply is zero at the block.
