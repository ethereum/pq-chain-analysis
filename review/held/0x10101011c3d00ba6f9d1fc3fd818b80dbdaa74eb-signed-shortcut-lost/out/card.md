[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Spiral holders whose accounts take real code lose permit

Contract: Spiral 0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The Spiral token lets a holder set an allowance with a signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No SPR exists at the block, so no holder relies on it today; governance can still name a vault and mint.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code) recovers the signer with the ecrecover precompile and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code) sets the caller's own allowance with no signature; neither ERC-1271 selector is in the code.
