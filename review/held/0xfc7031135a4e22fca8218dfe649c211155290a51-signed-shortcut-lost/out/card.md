[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ExchangeV2 ECDSA order signatures stop for makers whose accounts take real code

Contract: ExchangeV2 0xfc7031135a4e22fca8218dfe649c211155290a51
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code)

Why this severity: A maker loses the ECDSA path only by moving its account to real code; direct calls and EIP-7702 delegations still work.

What happens: The exchange accepts each order from its maker by direct call, ECDSA signature, or the maker's code answering ERC-1271. A maker whose account takes real code loses the ECDSA path: a 65-byte signature no longer recovers and reverts the match; a direct call keeps working.

What the team can do: Tell makers that ECDSA order signatures stop once their account takes real code; a direct call or ERC-1271 code keeps orders working.

Evidence:
- [validate](https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code) recovers a 65-byte signature with ECDSA and asks a contract maker's code (ERC-1271) when it does not match.
- [matchOrders](https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code) checks both orders this way; a maker calling itself needs no signature.
