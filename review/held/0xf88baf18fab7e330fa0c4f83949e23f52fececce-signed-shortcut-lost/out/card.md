[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GRAIN holders whose accounts take real code lose permit

Contract: Grain 0xf88baf18fab7e330fa0c4f83949e23f52fececce
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The GRAIN token lets a holder approve a spender by ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its permit domain has no setter; only an admin upgrade changes it, and pausing stops transfers, not permit.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code) recovers the signer and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code) sets the caller's own allowance without a signature.
