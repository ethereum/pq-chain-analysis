[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDTZ holders whose accounts take real code lose permit

Contract: MyToken 0x70144b43cdb7df589df39e40c9377cfb14f41418
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code)

Why this severity: A holder loses only the signed permit path, and only by moving its own account to real code; approve still works.

What happens: MyToken is an ERC-20 token: permit recovers the signer with ECDSA, requires it to equal the holder named in the call, and sets the allowance. A holder whose account takes real code loses permit; approve still sets the same allowance. The token has no supply at the block; its bridge can still mint.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code) recovers the signer with ECDSA and requires it to equal the named holder before setting the allowance.
- [approve](https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code) sets the caller's own allowance without a signature, so the same act stays open by a direct call.
