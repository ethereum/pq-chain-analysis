[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Permit and vote delegation stop working once a holder's account takes real code

Contract: Token_v3 0x6d5c001ac8f98480637713d9190127f6d0b6b4a7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code)

Why this severity: A holder whose account takes real code loses the signed permit and delegation paths; approve and delegate still work.

What happens: Holders set allowances by signed permit and delegate votes by signature; both use ECDSA recovery. An account with real code loses both signed calls; approve and delegate by direct call still work (an EIP-7702 delegation still works). The token is not paused, with supply 131.59 CHEEMSON.

What the team can do: Tell holders that permit and delegateBySig stop working once their account takes real code; approve and delegate still work.

Evidence:
- [permit](https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code) and delegateBySig recover the signer with ECDSA; permit requires the signer to equal the holder.
- [approve](https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code) sets the caller's allowance and delegate sets the caller's delegate, with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x6d5c001ac8f98480637713d9190127f6d0b6b4a7#readContract) is 131.59 CHEEMSON and the token is not paused.
