[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Mock USDC permit stops working for holders whose accounts take real code

Contract: unnamed 0x36d0dff9b1c119b9489947bf12306c689d3fc3b2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x36d0dff9b1c119b9489947bf12306c689d3fc3b2#code)

Why this severity: Permit needs the holder's ECDSA signature; a holder with real code can still approve by a direct call.

What happens: Mock USDC lets a holder approve a spender by signed permit or by a direct approve call. Permit accepts only an ECDSA signature by the holder's key and never asks the account. It is live and was used in February 2026. Holders whose accounts take real code lose permit; an EIP-7702 delegation keeps it.

What the team can do: Tell holders to approve spenders by a direct approve call, not a permit signature, once their accounts take real code.

Evidence:
- The [code](https://etherscan.io/address/0x36d0dff9b1c119b9489947bf12306c689d3fc3b2#code) calls the ecrecover precompile and rejects a permit whose recovered signer is not the named holder.
- [A permit](https://etherscan.io/tx/0x4bd0b5f7e041bb6029872c04cee3ade40814498451dc4808d0bca898428e9651) set an allowance for a holder in a transaction another account sent.
