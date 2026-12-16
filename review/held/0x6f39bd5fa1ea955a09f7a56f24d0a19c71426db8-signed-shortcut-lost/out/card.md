[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kite holders whose accounts take real code lose permit, not approve

Contract: Kite 0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#code)

Why this severity: Only the signed permit stops for a holder that moves to real code; approve still sets the allowance.

What happens: Kite's permit sets an allowance when an ECDSA signature recovers to the holder; approve does the same by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No KITE exists at the block: the owner has not yet minted the supply.

What the team can do: Tell holders to use approve instead of permit before they move their accounts to real code.

Evidence:
- [permit](https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#readContract) is zero: initialize, which mints the supply to the owner, has not run.
