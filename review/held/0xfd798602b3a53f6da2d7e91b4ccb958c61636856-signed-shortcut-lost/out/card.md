[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WenMint LaunchPass holders whose accounts take real code lose relayed calls

Contract: WenMint_LaunchPass 0xfd798602b3a53f6da2d7e91b4ccb958c61636856
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code)

Why this severity: A holder loses only the relayed call, and only by moving its account to real code; direct calls still work.

What happens: WenMint_LaunchPass is an NFT collection with 98 of 100 passes minted and a closed sale. A holder or the owner can act through a relayed ECDSA-signed call or by calling the contract directly. A signer whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

What the team can do: Tell holders and the owner that relayed calls stop once their account takes real code; direct calls keep working.

Evidence:
- [executeMetaTransaction](https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code) recovers the signer with ecrecover and requires it to equal the user the call names; it never asks the signer's account.
- [transferFrom](https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code) checks only the caller, so a holder's direct call needs no signature; 98 of the 100 passes exist and the sale is closed.
