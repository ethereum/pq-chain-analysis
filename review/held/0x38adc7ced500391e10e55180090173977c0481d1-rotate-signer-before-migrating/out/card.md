[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bettensor's owner loses its signed trading switch if it moves to real code

Contract: Bettensor 0x38adc7ced500391e10e55180090173977c0481d1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code)

Why this severity: Nothing is locked: the owner keeps direct calls that do the same; only the signed shortcut stops.

What happens: Bettensor's owner turns trading and swaps on by a direct call, or by an ECDSA signature anyone can submit. If the owner's account takes real code, the signed call fails; the direct calls still work, and an EIP-7702 delegation still signs. Trading and swaps are already on.

What the team can do: Use enableTrading or updateSwapEnabled from the owner account, not the signed call, once that account has real code.

Evidence:
- [enableTradingWithPermit](https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading and updateSwapEnabled](https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code) let the owner set the same flags by a direct call.
