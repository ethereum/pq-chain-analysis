[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hinkal access token owner loses signed approvals if it moves to real code

Contract: AccessToken 0x82c4b40bfb0ed6af3675adf3fba655f01c132d33 · project hinkal
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code)

Why this severity: Breaks only if the owner moves its account to real code; the owner still adds tokens by a direct call.

What happens: Hinkal's AccessToken lets a user add an access token with a signature that ECDSA must recover to the owner. If the owner's account takes real code, those signatures stop counting; the owner can still add tokens directly. The owner today holds an EIP-7702 delegation, which keeps working.

What the team can do: Before the owner account takes real code, add access tokens with approveTokens or hand ownership to a new signing key.

Evidence:
- [addToken](https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code) recovers the signer with ECDSA and requires it to equal owner().
- [approveTokens](https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code) lets the owner add access tokens directly, with no signature.
