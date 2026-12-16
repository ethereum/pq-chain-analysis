[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Owner loses its signed trading switch once its account takes real code

Contract: Token 0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code)

Why this severity: The owner loses only the signed way by moving to real code; it can still set swapEnabled directly and rotate its key.

What happens: Anyone can set the trading and swap flags with the owner's signature; the owner can call enableTrading. Both flags are off and it holds no ETH, so enableTrading reverts; updateSwapEnabled works for the owner. Real code at the owner's account stops the signed path; an EIP-7702 delegation keeps it.

What the team can do: Call updateSwapEnabled to set the swap flag, or use transferOwnership for a new owner key, before the owner's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code) recovers the signer with ecrecover, requires it to equal owner(), and sets both flags.
- [enableTrading](https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code) sets the same flags for the owner directly but reverts at the block with no ETH held; updateSwapEnabled works for the owner.
- The [owner](https://etherscan.io/address/0x4ede879ff89348407fa6d14d8d4e0abf70e969ae) holds an EIP-7702 delegation, not real code; both flags read false at the block.
