---
id: contract-2fd817c4-signed-shortcut-lost
format: 2
title: Operator cannot collect a user's signed payment once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: The user keeps its tokens and can pay by a direct transfer; only the operator's signed collection stops.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/271b1b523e565d4eacc2704887efd3b2ac5dcd607c778f475f93776667e6106f.sol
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
action: Take a direct transfer from users whose accounts have real code, or call the user's own wallet first so that it can vouch.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a210-3acf-7082-a3ac-ff1637665208, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The collector's call passes one block before it was sent and fails with a changed signature; the user's call is refused, no ERC-1271 path, and a direct KNC transfer passes with code at the user."
  claims: "05de8aafda85dad2d3ab43b9aab5ba56ba72555f781e4c8b91094ff34803d913"
related: []
checks:
- id: moved
  tx: '0x8b9a436bbe76574a0a929e481c8c61b01ff596d1c095145b64976e72b1eedc2b'
  to: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
  ok: true
  says: the collector took a user's tokens on its signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
  data: '0xd666a83800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000018dc47da05a1320f0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000003f417574686f72697a652061737365742070726f63657373696e67207472616e736665722e204e6f6e63653a203137393133383537353335303935303735393900000000000000000000000000000000000000000000000000000000000000004154044e9596234dc8562ad721906577156ef4392cff73cfb23fc5e42c2ac2f7b15525db530f1a3cac31b0ba90cab1df1aec4639606fd8196e6c162b7d188a2b4b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000defa4e8a7bcba345f687a2f1456f5edd9ce9720200000000000000000000000043dfc4159d86f3a37a5a4b3d4580b888ad7d4ddd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ceab20e4d347b000000000000000000000000000000000000000000000000003a0af7a235a97f5cb'
  at: 26141331
  is: 0x
  from: '0x7cbebe54c97e480615caedc5ef2d31e85a182c58'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
  data: '0xd666a83800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000018dc47da05a1320f0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000003f417574686f72697a652061737365742070726f63657373696e67207472616e736665722e204e6f6e63653a203137393133383537353335303935303735393900000000000000000000000000000000000000000000000000000000000000004154044e9096234dc8562ad721906577156ef4392cff73cfb23fc5e42c2ac2f7b15525db530f1a3cac31b0ba90cab1df1aec4639606fd8196e6c162b7d188a2b4b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000defa4e8a7bcba345f687a2f1456f5edd9ce9720200000000000000000000000043dfc4159d86f3a37a5a4b3d4580b888ad7d4ddd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ceab20e4d347b000000000000000000000000000000000000000000000000003a0af7a235a97f5cb'
  at: 26141331
  reverts_with: '0x90b8ec18'
  from: '0x7cbebe54c97e480615caedc5ef2d31e85a182c58'
  says: with one digit of the user's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
  data: '0xd666a83800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000018dc47da05a1320f0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000003f417574686f72697a652061737365742070726f63657373696e67207472616e736665722e204e6f6e63653a203137393133383537353335303935303735393900000000000000000000000000000000000000000000000000000000000000004154044e9596234dc8562ad721906577156ef4392cff73cfb23fc5e42c2ac2f7b15525db530f1a3cac31b0ba90cab1df1aec4639606fd8196e6c162b7d188a2b4b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000defa4e8a7bcba345f687a2f1456f5edd9ce9720200000000000000000000000043dfc4159d86f3a37a5a4b3d4580b888ad7d4ddd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ceab20e4d347b000000000000000000000000000000000000000000000000003a0af7a235a97f5cb'
  at: 26141331
  reverts_with: '0x9277be3c'
  from: '0x57c6e49819a739b6b8f513df4a7534e8a98919a0'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: collector
  call: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
  data: '0x913e77ad'
  is: '0x0000000000000000000000007cbebe54c97e480615caedc5ef2d31e85a182c58'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: direct
  call: '0xdefa4e8a7bcba345f687a2f1456f5edd9ce97202'
  fn: 'transfer(address,uint256)(bool)'
  args:
  - '0x7cbebe54c97e480615caedc5ef2d31e85a182c58'
  - '14892032760000000000'
  at: 26141331
  from: '0x57c6e49819a739b6b8f513df4a7534e8a98919a0'
  override:
    '0x57c6e49819a739b6b8f513df4a7534e8a98919a0':
      code: '0x60006000f3'
  is: true
  says: the user can pay the collector directly with its KNC when its account has code
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4'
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
  - action
---

## What happens

This contract moves the tokens a user approved to the operator, on the user's signature. Only one collector account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/tx/0x8b9a436bbe76574a0a929e481c8c61b01ff596d1c095145b64976e72b1eedc2b) passed when the operator sent it; with one digit of the user's signature changed, it is refused.
- The [contract](https://etherscan.io/address/0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4#code) refuses the same call from the user; its [decompiled code](code/271b1b523e565d4eacc2704887efd3b2ac5dcd607c778f475f93776667e6106f.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

0xd666a838 (message, nonce, signature, tokens, amounts) wants the constant collector as caller (0x9277be3c), recovers the signer of a text message with ecrecover, and moves the listed amounts from the recovered account to the collector. No account is named in the call, so a changed signature recovers another account, whose transfer fails (0x90b8ec18). With real code at the user's account nothing is recovered, and the call reverts (0x8baa579f).

### Checks

- eth_getCode at block 26,680,000: 2,716 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- One use, in block 26,141,332; the signer's account carries an EIP-7702 delegation today, which still recovers.
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has the one claim sent from the collector 0x7cbebe54c97e480615caedc5ef2d31e85a182c58.
- The user's direct KNC transfer to the collector passes with code set at the user (check direct).
- The signed path is live at the block: the collector is a constant and no pause or end exists.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
