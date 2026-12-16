[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pendle's Sophon farming token holders whose accounts take real code lose permit

Contract: PendleSophonFarmingSY 0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve still works.

What happens: The SY-sfPEPE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares are outstanding at the block and transfers are not paused.

What the team can do: Tell users of the share token that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code) sets the caller's own allowance without a signature.
