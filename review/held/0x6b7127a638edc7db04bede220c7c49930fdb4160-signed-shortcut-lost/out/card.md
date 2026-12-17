[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve MAHA/ETH LP holders whose accounts take real code lose permit

Contract: CurveTwocryptoOptimized 0x6b7127a638edc7db04bede220c7c49930fdb4160 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: This Curve MAHA/ETH pool's LP token accepts an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Direct approve sets the same allowance without a signature, and the pool has no LP tokens at the block.

What the team can do: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) sets the caller's own allowance without a signature.
- The [LP token](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) has zero total supply at the block, so no LP holder exists.
