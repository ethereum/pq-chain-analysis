[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PendleInfiniFi-siUSD holders whose accounts take real code lose permit

Contract: PendleInfinifiSIUSD 0x13dd8034601ae91d1abcef4632083474fb043bb6 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: The PendleInfiniFi-siUSD share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block 4,522.4 of its shares are held and it is not paused.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) sets the caller's own allowance without a signature.
