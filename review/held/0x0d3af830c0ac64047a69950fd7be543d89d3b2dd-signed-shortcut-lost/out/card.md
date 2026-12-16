[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Harbor pool's permit stops for depositors whose accounts take real code

Contract: StabilityPool_v3 0x0d3af830c0ac64047a69950fd7be543d89d3b2dd
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 6 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code)

Why this severity: A holder loses only the signed way, and only by moving their account to real code; the direct call still works.

What happens: The pool is an ERC20 token: a holder approves a spender by signed permit or direct approve call. Permit recovers the owner's signature and reverts unless it returns the owner. A holder whose account takes real code loses permit and keeps the direct approve; the token had no supply at the block.

What the team can do: Tell depositors that permit stops for accounts that take real code; a direct approve call keeps working, as does an EIP-7702 delegation.

Evidence:
- [Permit](https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code) recovers the signature with the precompile and reverts unless the result is the owner's address.
- [approve](https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code) sets the caller's own allowance without a signature.
- The pool's [supply](https://etherscan.io/address/0x0d3af830c0ac64047a69950fd7be543d89d3b2dd) was zero at the block: no shares were outstanding.
