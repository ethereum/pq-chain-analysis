[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Uninitialized ERC-1155 token drops relayed calls for accounts with real code

Contract: ChildMintableERC1155 0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code)

Why this severity: A user loses only the relayed path, by moving its account to real code; direct calls still work.

What happens: This ERC-1155 token lets a user act through a relayed call signed with ECDSA, and never asks the account itself. It was never set up: no account holds a role, so nothing can be minted until someone calls initialize. An account with real code loses the relayed path; direct calls still work.

What the team can do: (left empty)

Evidence:
- [executeMetaTransaction](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) recovers the signer with ECDSA, requires the user named in the call, then runs it as that user.
- [setApprovalForAll](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) and safeTransferFrom act on the caller with no signature; an account with code calls them directly.
- [initialize](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) never ran here: no account holds a role, mint is refused, and anyone can still call it.
