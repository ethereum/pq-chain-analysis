[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY LOOKS Staking holders whose accounts take real code lose permit

Contract: PendleLooksStakingSY 0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345#code)

Why this severity: A holder moving its account to real code loses permit only; a direct approve keeps working.

What happens: This token lets a holder approve a spender by an ECDSA permit signature or by calling approve itself. Permit is live: no pause guards it, and the pause, off at the block, stops only transfers. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Approve spenders with a direct approve call instead of permit before moving a holder's account to real code.

Evidence:
- [permit](https://etherscan.io/address/0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes a direct call.
