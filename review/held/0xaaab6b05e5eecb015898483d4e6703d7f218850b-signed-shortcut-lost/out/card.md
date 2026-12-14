[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
UCD holders whose accounts take real code lose permit

Contract: UCDTokenUpgradeable 0xaaab6b05e5eecb015898483d4e6703d7f218850b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; a direct approve call still works.

What happens: The UCD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit unless its own code vouches for that signature; an EIP-7702 delegation keeps working. The token has 5,222.7 UCD outstanding.

What the team can do: Tell UCD holders that permit stops once their account takes real code, and that a direct approve call still sets the same allowance.

Evidence:
- [permit](https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code) recovers the signer with ECDSA and reverts unless it is the holder; the token never asks the holder's account.
- [approve](https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code) sets the caller's own allowance without a signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ca3b09a/EIPS/eip-8151.md) returns no address for an account with real code; an EIP-7702 delegation still recovers.
