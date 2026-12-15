[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge validators must be replaced before their accounts move to real code

Contract: NativeBridge 0x0e4298bd81dd9d1779adb40fa140a987f645a5b2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code)

Why this severity: Breaks only if a validator moves its account to real code; the owner can replace that validator first.

What happens: This bridge pays out ETH when 2 of its 3 validators each submit their own ECDSA signature of the transfer. A validator whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. At the block it holds no ETH and 0.008 USDC, and it is not paused.

What the team can do: Replace a validator's key with removeValidator and addValidator before that validator's account moves to real code.

Evidence:
- [unLockTokenVL](https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code) requires the calling validator's ECDSA signature and pays out at the threshold.
- The [owner](https://etherscan.io/address/0x2f7e48cac0e3ab2ae287847a5499beb077165d9d) can remove and add validators; the threshold is then reset to two thirds.
