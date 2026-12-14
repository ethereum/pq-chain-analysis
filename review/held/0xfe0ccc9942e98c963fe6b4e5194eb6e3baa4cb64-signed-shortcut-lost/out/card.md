[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
sYUSD holders lose the permit shortcut when their accounts take real code

Contract: sYUSD 0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code)

Why this severity: Breaks only if a holder's account takes real code; the holder still approves on chain by a direct call.

What happens: sYUSD shares carry a permit, an approval signed off chain. It recovers with ECDSA and requires the owner. A holder whose account takes real code loses the permit unless its code vouches; approve works, and a delegation keeps permit. The vault holds 11,543,678 YUSD for 10,861,287 shares.

What the team can do: Tell holders to approve spenders with a direct approve call before their accounts take real code; an EIP-7702 delegation keeps permit.

Evidence:
- [permit](https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the signature.
- [approve](https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code) sets the caller's own allowance with no signature.
- [The proxy](https://etherscan.io/address/0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64#code) at the block: a permit from an account with no code is accepted, and one naming another owner is refused.
