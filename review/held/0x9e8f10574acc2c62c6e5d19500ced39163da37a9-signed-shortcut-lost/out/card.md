[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY-weETHs permit stops for holders whose accounts take real code

Contract: PendleWEEthsSY 0x9e8f10574acc2c62c6e5d19500ced39163da37a9
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code)

Why this severity: Only the signed approval stops, and only for a holder that takes real code; the direct approve still works.

What happens: SY-weETHs lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. The token is not paused, and permit and approve carry no pause or owner gate.

What the team can do: Tell share holders to call approve directly, not permit, once their account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code) sets the caller's own allowance with no signature.
