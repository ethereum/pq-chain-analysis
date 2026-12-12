[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Noop token holders whose accounts take real code lose permit approvals

Contract: unnamed 0x7545aa3e15b4fcc9c370295a6540664a9abd3696
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 65 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code)

Why this severity: Only the signed approval is lost when a holder moves to real code; approve by direct call still works.

What happens: Noop lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit is live: it checks only the signature, nonce and deadline, and the token has no pause or upgrade. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code) recovers the signer with ecrecover, requires it to be the owner and never asks the owner's code (ERC-1271).
- [approve](https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code) sets the caller's own allowance with no signature.
