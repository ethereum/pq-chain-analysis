[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Akairo's relayed calls stop for holders whose accounts take real code

Contract: Akairo 0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code)

Why this severity: The relay checks the signature with ecrecover; an account that takes real code stops verifying. Direct calls remain.

What happens: Akairo is a sold-out NFT collection; its sale flag is still on. A holder may sign for a relayer: executeMetaTransaction recovers the signature and requires it to match the named user. A holder whose account takes real code stops verifying; direct transfers and approvals take no signature.

What the team can do: Call the token's functions directly; the relayed path already forwards no ETH and stops verifying for accounts with real code.

Evidence:
- [executeMetaTransaction](https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code) recovers the signature with ecrecover and requires it to equal the user named in the call.
- [A relayed mint](https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code) forwards no ETH: with a valid signature it reverts at the price check; direct transfers need none.
