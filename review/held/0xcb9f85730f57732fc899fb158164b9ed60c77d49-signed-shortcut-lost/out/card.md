[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
stkLYRA permit and signed delegation stop for accounts that take real code

Contract: LyraSafetyModule 0xcb9f85730f57732fc899fb158164b9ed60c77d49 · project lyra
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code)

Why this severity: Only a holder that moves its account to real code loses them, and approve and delegate stay open to it.

What happens: Staked Lyra lets a holder approve a spender or delegate voting power with an ECDSA signature that any account may submit. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it. Direct approve and delegate calls keep working.

What the team can do: Tell stkLYRA holders whose accounts will take real code to call approve and delegate directly; permit and signed delegation stop.

Evidence:
- [permit](https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code) approves only if the ECDSA-recovered address equals the owner; approve does the same for the caller.
- [delegateBySig](https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code) delegates only for the ECDSA-recovered signatory; delegate does it for the caller.
- [Staked Lyra](https://etherscan.io/address/0xcb9f85730f57732fc899fb158164b9ed60c77d49#code) runs this code and holds about 256.4M LYRA staked by its holders.
