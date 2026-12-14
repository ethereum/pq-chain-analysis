[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Elara staging ElUSD holders lose permit once their accounts take real code

Contract: ElUSD 0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c · project elara-finance
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code)

Why this severity: Only the signed permit stops for a holder whose account takes real code; approve by direct call still works.

What happens: Elara Staging USD is an ERC-20 token; this proxy runs the ElUSD implementation. Permit sets an allowance from the holder's ECDSA signature, which must recover to the holder. A holder whose account takes real code loses permit; approve by direct call works, and an EIP-7702 delegation keeps permit.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code) recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance; no branch asks the holder's account.
- [approve](https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code) sets the caller's own allowance with no signature.
- [the proxy](https://etherscan.io/address/0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c#code) runs that code, is initialized and not paused, with 3,113,777,060,908,620,784 base units issued.
