[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
plsCYPH holders whose accounts take real code lose permit

Contract: PlsCYPHToken 0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The plsCYPH token takes a holder's approval by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its permit domain is the token's name and version, written at initialization, plus the chain ID.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code) sets the caller's own allowance without a signature.
