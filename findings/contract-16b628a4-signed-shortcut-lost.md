---
id: contract-16b628a4-signed-shortcut-lost
format: 2
title: Users with real code can no longer have a relayer move their USDC here
status: confirmed
severity: INFORMATIONAL
justification: Only a user's own move to real code breaks its signed transfer; it can still send the USDC itself.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/95ab208ac517026bd2a8a10bb135af23c62e84c5edb5a94c71943f87ac1ee210.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell users whose account has real code to send the USDC themselves instead of signing for the relayer.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer's real call passes one block before it was sent and fails with one digit changed; only the relayer can send, and the user keeps the direct USDC transfer."
  claims: "f248d3676f7b9f656e877e172e6930b0623f8185d49480cfe84e5e7b8dc4f411"
- who: "skylenet:T-01a2a210-2342-75e8-b060-cad3b70348c7, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relayer-only gate, the signature checks and the direct USDC transfer show the signer keeps its tokens and can pay the receiver, so no unfixed reason applies"
  claims: "0e01a4973c8a9fea943172be3765ca283c970814a44a6158273c349d632e8a89"
related: []
checks:
- id: relayer
  call: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  data: '0x2483e715'
  is: '0x000000000000000000000000b64a53def402e93b7faa484f0a65d0a40a8be2b4'
  says: the contract names its relayer, a constant
  for:
  - what
  - evidence-2
  - notes
- id: signed
  call: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  data: '0xfcee4d580000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c3e47f19f7c79818761ceaccfd98156f417ff3c3bf0844ae3617794daaeceacf2205523abdfba8b57887a0aa2ad50d92b383b9571189cc7dcf65592bfacbab57f'
  reverts_with: '0xf9820cc1'
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  says: 'the relayer can submit a user''s signature: the call gets past it and stops because this user has approved no USDC'
  for:
  - what
  - evidence-1
  - notes
- id: other-key
  call: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  data: '0xfcee4d580000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bff056ac2b2ff4a26be0300ccd36e3195685057f83102ec75147b17f14dcf541e7542f749d3cc2a8f95f1691a2a6257af50ea448096963be83f107a8129c7ba7f'
  reverts_with: '0x5cd5d233'
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  says: the same call signed by another key than the user is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: other-sender
  call: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  data: '0xfcee4d580000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c3e47f19f7c79818761ceaccfd98156f417ff3c3bf0844ae3617794daaeceacf2205523abdfba8b57887a0aa2ad50d92b383b9571189cc7dcf65592bfacbab57f'
  reverts_with: '0x4578ddb8'
  from: '0x2a42bffdd82fa2c0445ba3305532f156701dc2d6'
  says: anyone but the relayer is refused, the user too
  for:
  - what
  - evidence-2
  - justification
  - notes
  - action
- id: used
  tx: '0xd2773313a250c415da18687e20c7f9fe3d812f60afac053a96bc2691beb1b13f'
  to: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  ok: true
  says: the relayer used the function once
  for:
  - notes
- id: no-1271
  bytecode: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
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
- id: real
  call: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  data: '0xfcee4d58000000000000000000000000b64a53def402e93b7faa484f0a65d0a40a8be2b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b206fa7000000000000000000000000000000000000000000000000000000000000001c062f2dc41ab166d5f4e5deb53363ae4b3d63fc5bc11ac49e3e7da5ee56db5cd16100463fa49e036350105e496ee7a1c1e196bb9c793faf70e79e305269901689'
  at: 26631431
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  is: 0x
  says: the relayer's real call passes in the block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x16b628a4308c4932758bdba1f949b3d7960fa4a8'
  data: '0xfcee4d58000000000000000000000000b64a53def402e93b7faa484f0a65d0a40a8be2b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b206fa7000000000000000000000000000000000000000000000000000000000000001c062f2dc41ab166d5f0e5deb53363ae4b3d63fc5bc11ac49e3e7da5ee56db5cd16100463fa49e036350105e496ee7a1c1e196bb9c793faf70e79e305269901689'
  at: 26631431
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  reverts_with: '0x5cd5d233'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

This helper moves a user's approved USDC on its signature, and only one relayer can submit it. If the user's account takes real code, the signature is refused. The signer keeps its USDC and can still pay the receiver directly, so the amended EIP-8151 covers this path. The signed path is open.

## Evidence

- The [function](https://etherscan.io/address/0x16b628a4308c4932758bdba1f949b3d7960fa4a8#code) accepts a user's signature from the relayer and refuses one by another key, run as calls at the block.
- The [decompiled code](code/95ab208ac517026bd2a8a10bb135af23c62e84c5edb5a94c71943f87ac1ee210.sol) names one relayer, a constant, and refuses every other sender, the user included.

## Reviewer notes

### Mechanism

0xfcee4d58 `(address,uint256,uint256,uint8,bytes32,bytes32)` wants the constant relayer 0xb64a53def402e93b7faa484f0a65d0a40a8be2b4 as caller ("OnlyRelayer"), the user's next nonce and a deadline, recovers an EIP-712 signature with ecrecover and compares it with the user ("BadSignature"). It then moves the smaller of the user's USDC balance and allowance to a fixed receiver, or stops with "Nothing". There is no other function that changes state.

### Checks

- eth_getCode at block 26,660,000: 1,812 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x16b628a4308c4932758bdba1f949b3d7960fa4a8: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The contract holds nothing. The one use so far was the relayer signing for itself.
- The direct way to the same end is the user's own USDC transfer to the receiver.
- The relayer's real call passes one block before it was sent; with one digit of the signature changed it is refused (checks real, changed).
- Ruled out: an ERC-1271 path, a setter for the relayer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: the user signs, only the relayer can send.
- 2026-12-23: dropped `unfixed: no-vouch` on the lead's 07:23 ruling on #4768: the signer loses nothing, keeps its USDC and can pay the receiver directly, so the amended EIP-8151 covers the path (#4792).
