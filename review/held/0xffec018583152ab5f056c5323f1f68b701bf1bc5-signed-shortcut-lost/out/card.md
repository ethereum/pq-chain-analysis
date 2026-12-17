[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MAHAX governor voters whose accounts take real code lose the signed ballot

Contract: MAHAXGovernor 0xffec018583152ab5f056c5323f1f68b701bf1bc5 · project mahadao
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code)

Why this severity: A voter loses only the signed ballot, and only by moving its account to real code; the direct call still works.

What happens: The governor counts a signed ballot for whoever signs it. A voter whose account takes real code loses the signed ballot; an EIP-7702 delegation keeps working, and the direct call still works. The registry names another governor, and a proposal passed on this one cannot be queued on its timelock.

What the team can do: Tell voters that castVoteBySig stops once their account takes real code; a direct castVote call keeps working.

Evidence:
- [castVoteBySig](https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code) recovers the voter with ECDSA over the ballot hash, and casts the vote for that recovered address.
- [castVote](https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code) takes the voter from the caller, so the direct call needs no signature.
