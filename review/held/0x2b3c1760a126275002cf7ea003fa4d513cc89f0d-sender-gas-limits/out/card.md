[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
The Mine Box: signed mints with tight gas limits fail under EIP-8151

Contract: TheMineBoxV2 0x2b3c1760a126275002cf7ea003fa4d513cc89f0d
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0 (this address)
Activity: 18,674 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa765f7d5676039301b13146cca9b996864d1d088#code)

Why this severity: A sender's gas limit: ecrecover gets all remaining gas, so a new gas estimate after activation fixes it.

What happens: The Mine Box mints an NFT to its caller when a key holding its minter-signer role signed the request; ecrecover gets all remaining gas. A real mint sent here on 2026-11-18 succeeds as sent and reverts when replayed under EIP-8151, which makes each recovery dearer.

What the team can do: Have senders of signed safeMint calls, and any mint page that sets their gas, re-estimate gas after EIP-8151 activates.

Evidence:
- [safeMint](https://etherscan.io/address/0xa765f7d5676039301b13146cca9b996864d1d088#code) recovers the signer with ecrecover and requires it to hold the minter-signer role.
- [A real signed mint](https://etherscan.io/tx/0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192) sent here succeeds as sent and reverts when replayed under EIP-8151.
