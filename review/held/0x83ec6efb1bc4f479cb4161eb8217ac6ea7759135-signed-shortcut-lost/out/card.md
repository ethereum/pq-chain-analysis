[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Holders whose accounts take real code lose the signed relay path

Contract: Grail 0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135 · project grailers
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code)

Why this severity: The relay trusts ecrecover alone; the same acts stay open by direct call, so real code costs a holder only the relay.

What happens: A holder signs, a relayer submits it, and the contract checks the signature and runs the function as the holder. A holder whose account takes real code loses this relayed path; a direct call from the holder still works, and an EIP-7702 delegation still recovers. All 269 tokens are minted.

What the team can do: Tell holders that an account that takes real code can no longer relay signed calls; it keeps transfers and approvals by direct call.

Evidence:
- [executeMetaTransaction in the verified source](https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code) requires ecrecover's result to equal the user named in the call, then runs that call on the contract itself.
- A direct call needs no signature: the [token code](https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code) allows a transfer to the caller that owns or is approved for the token.
