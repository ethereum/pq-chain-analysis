[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
wZCU permit stops for holders whose accounts take real code

Contract: unnamed 0x61b1f4d5db2436c089593828c26f21e25c4a9c9d
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 57 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x61b1f4d5db2436c089593828c26f21e25c4a9c9d#code)

Why this severity: A holder loses only the signed way, by moving its account to real code; a direct approve call still works.

What happens: Wrapped Zero Chill Units (wZCU) lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live and not paused, with 111,732.5 wZCU issued at the block.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [The code](https://etherscan.io/address/0x61b1f4d5db2436c089593828c26f21e25c4a9c9d#code) has an EIP-2612 permit: a valid signature sets the allowance, and one for another account is refused.
- [approve](https://etherscan.io/address/0x61b1f4d5db2436c089593828c26f21e25c4a9c9d#code) sets the caller's allowance with no signature; an approve to Permit2 left an allowance still set at the block.
- The token is in use: [an approve call](https://etherscan.io/tx/0xb80155855c49d1a05da7bcd9467f85d42d9a80ebdbe8c37c178c096c33b9cb55) went through, and its last Transfer is at block 26,417,686, three days before the block.
