---
id: contract-69886d67-signed-shortcut-lost
format: 2
title: Users with real code can no longer have their USDC swapped without gas here
status: confirmed
severity: INFORMATIONAL
justification: Only a user's own move to real code breaks its signed swap; it can still swap the USDC itself.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x69886d67711237d34d903e41b3ca09d1a1fd30d8'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0260567367926a692b964e344b6af354c960d459a0e5689f95e79a358045a1be.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell users with real code to swap directly, or deploy a version that lets the user send the swap or asks its code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1ca-9322-725e-96ea-38c8283c4753, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer's swap recovers the user's signature; one altered byte reverts and the user's own call reverts; the relayer has no code, so the user's code cannot run first to vouch."
  claims: "fa28248cf8407b8f8b4b3c8dda1981520bfe279be9f94d510846a84f2942e4bf"
related: []
unfixed: no-vouch
checks:
- id: swapped
  tx: '0xfc625c0fe57a131334963c02ebc21f3caf51ca07a1ebb930a8299b1f67f4c957'
  to: '0x69886d67711237d34d903e41b3ca09d1a1fd30d8'
  ok: true
  says: a user's USDC was swapped with its signature
  for:
  - what
  - evidence-1
  - notes
- id: bad-signature
  call: '0x69886d67711237d34d903e41b3ca09d1a1fd30d8'
  data: '0xcc72ef2d000000000000000000000000435a8ac93a44d3726667e7ef36551ebee8af58ea000000000000000000000000747d30ee7a57bbdd1307eb3e49bab6bfc3678ca700000000000000000000000000000000000000000000000000000000004a7680000000000000000000000000000000000000000000000000000bb53fc5f35fc600000000000000000000000000000000000000000000000000004cd5cee41f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1b0ad700000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b1b0ad7000000000000000000000000000000000000000000000000000000000000001b33d63ad86b6131fac348eff96d848d3d6ff44bbfc072cf4fdc624ee96d0534e34d067375a2d9298266e202b650156435246b3b3f426c1ca20f2598275a011775000000000000000000000000000000000000000000000000000000000000004173eaa8409de4602ae1683544119f15e2d385ff9d0cafa06afc4477f67d9c7d2d3eee35870d167c0415a0a97584eb9e4b3f8804a9b06e3c98efe10c457a9095c41c00000000000000000000000000000000000000000000000000000000000000'
  at: 26602172
  reverts_with: '0x8baa579f'
  from: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  says: with one digit of the user's signature changed the call is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0x69886d67711237d34d903e41b3ca09d1a1fd30d8'
  data: '0xcc72ef2d000000000000000000000000435a8ac93a44d3726667e7ef36551ebee8af58ea000000000000000000000000747d30ee7a57bbdd1307eb3e49bab6bfc3678ca700000000000000000000000000000000000000000000000000000000004a7680000000000000000000000000000000000000000000000000000bb53fc5f35fc600000000000000000000000000000000000000000000000000004cd5cee41f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1b0ad700000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b1b0ad7000000000000000000000000000000000000000000000000000000000000001b33d63ad86b6131fac348eff96d848d3d6ff44bbfc072cf4fdc624ee96d0534e34d067375a2d9298266e202b650156435246b3b3f426c1ca20f2598275a011775000000000000000000000000000000000000000000000000000000000000004173eaa8459de4602ae1683544119f15e2d385ff9d0cafa06afc4477f67d9c7d2d3eee35870d167c0415a0a97584eb9e4b3f8804a9b06e3c98efe10c457a9095c41c00000000000000000000000000000000000000000000000000000000000000'
  at: 26602172
  reverts_with: '0x3c20627b'
  from: '0x435a8ac93a44d3726667e7ef36551ebee8af58ea'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: relayer
  call: '0x69886d67711237d34d903e41b3ca09d1a1fd30d8'
  data: '0x8406c079'
  is: '0x0000000000000000000000004e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  says: the relayer is a constant
  for:
  - what
  - evidence-2
  - notes
- id: relayer-code
  code: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  is: empty
  says: the relayer has no code at the block, so no call to the user's code precedes the check
  for:
  - what
  - justification
  - notes
- id: no-1271
  bytecode: '0x69886d67711237d34d903e41b3ca09d1a1fd30d8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This helper swaps a user's USDC for ETH on the user's signature, so the user needs no ETH for gas. Only one relayer can submit it. If the user's account takes real code, the signature is refused, and the user cannot send the call to vouch in it. It can still swap its USDC itself.

## Evidence

- [A user's USDC](https://etherscan.io/tx/0xfc625c0fe57a131334963c02ebc21f3caf51ca07a1ebb930a8299b1f67f4c957) was swapped on its signature, sent by the relayer; with one digit of the signature changed, the call is refused.
- The [decompiled code](code/0260567367926a692b964e344b6af354c960d459a0e5689f95e79a358045a1be.sol) names one relayer, a constant, and refuses every other sender, the user included.

## Reviewer notes

### Mechanism

0xcc72ef2d (user, recipient, amount, two minimums, sqrt limit, deadline, pool fee, permit, signature) wants the constant relayer 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3 as caller (0x3c20627b), recovers an EIP-712 swap intent with ecrecover and compares it with the user (0x8baa579f). It takes the USDC by a permit, swaps it in a Uniswap v3 pool and pays the recipient in ETH, less a part for the relayer. There is no other function that changes state.

### Checks

- eth_getCode at block 26,680,000: 6,542 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x69886d67711237d34d903e41b3ca09d1a1fd30d8: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The USDC permit in the same call is checked by the USDC contract, not here.
- The same code stands at 0x3fb9f0ad173998fff2926e437744302458e5f759, the address #4674 lists; no call to it was found, so the address in use is filed.
- Ruled out: a setter for the relayer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed: the user signs, only the operator's account can send.
