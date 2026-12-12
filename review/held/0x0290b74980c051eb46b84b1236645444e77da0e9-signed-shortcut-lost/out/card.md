[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
OpenUSDT permit stops for holders whose accounts take real code

Contract: OpenUSDT 0x0290b74980c051eb46b84b1236645444e77da0e9
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code)

Why this severity: A holder loses only the signed approval, and only by moving its account to real code; a direct approve still works.

What happens: OpenUSDT's permit is live: a holder's signature sets an allowance, and the signer must be the holder named. Under EIP-8151 a holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token has no supply, so no holder loses anything today.

What the team can do: Tell holders that permit stops once their account takes real code, and that approve or an EIP-7702 delegation still works.

Evidence:
- [OpenUSDT](https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code) accepts a permit signed by a fresh account in a call at the block, and refuses the same signature for another holder.
- [approve](https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code) sets the caller's own allowance with no signature, the same allowance a permit sets for its holder.
- [The token's code](https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code) has no ERC-1271 check: the permit path never asks the holder's account.
