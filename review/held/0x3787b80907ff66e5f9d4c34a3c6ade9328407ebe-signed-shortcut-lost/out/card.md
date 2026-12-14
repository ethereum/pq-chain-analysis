[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Algola Token holders whose accounts take real code lose permit approvals

Contract: unnamed 0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe#code)

Why this severity: A holder moving its account to real code loses only permit; it can still call approve itself.

What happens: Algola Token (ALO) lets a holder approve a spender by a direct call or by an ECDSA-signed permit. Permit needs the recovered address to be the holder and never asks the account, so it refuses holders whose accounts take real code; EIP-7702 delegations still work. Permit is live: there is no pause.

What the team can do: Tell holders to approve spenders by a direct call once their accounts take real code; permit will refuse them.

Evidence:
- The [unverified code](https://etherscan.io/address/0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe#code) has permit, reverts with ERC2612InvalidSigner on a wrong signer, and has no ERC-1271 call.
