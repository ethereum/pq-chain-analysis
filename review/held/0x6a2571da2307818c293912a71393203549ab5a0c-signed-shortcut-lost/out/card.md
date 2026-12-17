[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Shit holders whose accounts take real code lose relayed calls

Contract: Shit 0x6a2571da2307818c293912a71393203549ab5a0c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code)

Why this severity: A holder loses only the relayed way, and only by moving its account to real code; direct calls still work.

What happens: Shit relays a holder's call: a holder signs and the call runs as that holder. Minting is closed at the block: 100 tokens minted of a cap of 100. An account that takes real code loses only the signed route; the holder's own transfer and approve calls still work, and an EIP-7702 delegation keeps it.

What the team can do: Tell holders to make their calls from their own account, or keep an EIP-7702 delegation, before that account takes real code.

Evidence:
- [NativeMetaTransaction](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) recovers the signer with ecrecover and requires it to be the user named in the call.
- [The relay](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) appends the user's address to the call and reads it as the caller, so the call runs as that user.
- [approve](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) and transferFrom act for the caller: relayed, they act for the signer; called by the account, they do the same.
