[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sasuke's owner loses its signed trading switch if its account takes real code

Contract: Sasuke 0x17224454b3d3ab5f64184415aa469ba591d24c86
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code)

Why this severity: The owner loses only the signed way, by moving its account to real code; the direct enableTrading call still works.

What happens: The owner enables trading by calling enableTrading, or anyone can enable it with the owner's ECDSA signature of a fixed message. Trading is still off and the owner holds the whole supply. An owner account with real code loses the signed way; an EIP-7702 delegation keeps working.

What the team can do: Enable trading with a direct enableTrading call from the owner's account if it takes real code; its signed message stops counting.

Evidence:
- [enableTradingWithPermit](https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code) recovers the signer with ECDSA and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code) sets the same two flags when the owner calls it directly, without a signature.
