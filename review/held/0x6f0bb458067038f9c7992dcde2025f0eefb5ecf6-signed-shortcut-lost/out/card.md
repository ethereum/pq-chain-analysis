[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DDF holders whose accounts take real code lose signed delegated transfers

Contract: DDFImplementationV2 0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code)

Why this severity: Nothing breaks unless a holder moves to real code; the direct transfer path needs no signature.

What happens: DDF lets a whitelisted delegate move a holder's tokens on an ECDSA signature. A holder whose account takes real code loses it but can still call transfer; an EIP-7702 delegation works. The signed path is not active at the block: the token is paused, and its owner can unpause and set a whitelister.

What the team can do: Tell holders that signed transfers stop once their account takes real code; have them call transfer directly (it is paused at the block).

Evidence:
- [betaDelegatedTransfer](https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code) recovers the payer with ecrecover and reverts when it comes back empty; only whitelisted delegates may submit it.
- [transfer](https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code) moves the caller's own tokens with no signature; the token reads paused at the block.
- The [owner](https://etherscan.io/address/0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1) is a live account that can call unpause and setBetaDelegateWhitelister.
