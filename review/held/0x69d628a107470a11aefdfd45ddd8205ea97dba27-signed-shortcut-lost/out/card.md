[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
reformcoin holders whose accounts take real code lose permit

Contract: reformcoin 0x69d628a107470a11aefdfd45ddd8205ea97dba27
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code)

Why this severity: A holder loses only the signed way, and only by moving its own account to real code; the direct call still works.

What happens: The reformcoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has 1,000,000,000,000 RSC in supply, and transfers are not paused.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code) recovers the signer with ECDSA and requires it to equal the holder named in the call; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#readContract) has 1,000,000,000,000 RSC in supply and transfers are not paused.
