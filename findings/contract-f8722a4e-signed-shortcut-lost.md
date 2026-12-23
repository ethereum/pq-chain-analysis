---
id: contract-f8722a4e-signed-shortcut-lost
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
  address: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/c08da5d9f668ab8805ca2bc747ffb82777eeb350c87fdc6b2a9be8dc2f8afb7d.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xbe454c39bfc39f426760ef40e8ccf39ede2b5f3a'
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
  note: "tools/verify_card.py, another model, from --prepare: The relayer's claim passes one block before it was sent and fails with one digit changed; the user's call is refused, no ERC-1271 path exists, and a direct USDT transfer passes with code at the user."
  claims: "0f037ecf04b88b3d2bc8f9aabc9df8682a9afa50509449fb47f3668e8b12aa25"
related: []
checks:
- id: moved
  tx: '0xcfd6a63884aac0ed4cb3f50f75cb0f11eedf5de5c98bd84fcba6c7fc4b67c31d'
  to: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  ok: true
  says: the relayer collected a user's tokens on its signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  data: '0xbae1face000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f8722a4e1f541a113404b3856ac00d7ab53a8ecb0000000000000000000000000000000000000000000000000000000000305186000000000000000000000000000000000000000000000000000000006b24e096000000000000000000000000d4b92e218016327c1c0bc13ae5cdc0734788b1b0000000000000000000000000000000000000000000000000000000000000001c498fd9142e6843c97679463c89932102e8c45caba06624a90b4c3d2b57c999735a585272a6679b9f47e2bd16f2af5b8603fb8bbe7e8d7d285d5b1335eca32a0d'
  at: 26655444
  is: 0x
  from: '0xbe454c39bfc39f426760ef40e8ccf39ede2b5f3a'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  data: '0xbae1face000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f8722a4e1f541a113404b3856ac00d7ab53a8ecb0000000000000000000000000000000000000000000000000000000000305186000000000000000000000000000000000000000000000000000000006b24e096000000000000000000000000d4b92e218016327c1c0bc13ae5cdc0734788b1b0000000000000000000000000000000000000000000000000000000000000001c498fd9102e6843c97679463c89932102e8c45caba06624a90b4c3d2b57c999735a585272a6679b9f47e2bd16f2af5b8603fb8bbe7e8d7d285d5b1335eca32a0d'
  at: 26655444
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000037369670000000000000000000000000000000000000000000000000000000000'
  from: '0xbe454c39bfc39f426760ef40e8ccf39ede2b5f3a'
  says: with one digit of the user's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  data: '0xbae1face000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f8722a4e1f541a113404b3856ac00d7ab53a8ecb0000000000000000000000000000000000000000000000000000000000305186000000000000000000000000000000000000000000000000000000006b24e096000000000000000000000000d4b92e218016327c1c0bc13ae5cdc0734788b1b0000000000000000000000000000000000000000000000000000000000000001c498fd9142e6843c97679463c89932102e8c45caba06624a90b4c3d2b57c999735a585272a6679b9f47e2bd16f2af5b8603fb8bbe7e8d7d285d5b1335eca32a0d'
  at: 26655444
  reverts_with: relayer
  from: '0xd4b92e218016327c1c0bc13ae5cdc0734788b1b0'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: relayer
  call: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  data: '0x8406c079'
  is: '0x000000000000000000000000be454c39bfc39f426760ef40e8ccf39ede2b5f3a'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: treasury
  call: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
  data: '0xf7260d3e'
  is: '0x000000000000000000000000ce827925453236600f71a74273fac9610320a063'
  says: the address that receives the tokens
  for:
  - what
  - notes
- id: direct
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000ce827925453236600f71a74273fac9610320a06300000000000000000000000000000000000000000000000000000000002b7c93'
  at: 26655444
  from: '0xd4b92e218016327c1c0bc13ae5cdc0734788b1b0'
  override:
    '0xd4b92e218016327c1c0bc13ae5cdc0734788b1b0':
      code: '0x60006000f3'
  is: '0x'
  says: the user can pay the receiver directly with its USDT when its account has code
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb'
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

This contract moves the tokens a user approved to a set receiver, on the user's signature. Only one relayer account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/tx/0xcfd6a63884aac0ed4cb3f50f75cb0f11eedf5de5c98bd84fcba6c7fc4b67c31d) passed when the operator sent it; with one digit of the user's signature changed, it is refused.
- The [contract](https://etherscan.io/address/0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb#code) refuses the same call from the user; its [decompiled code](code/c08da5d9f668ab8805ca2bc747ffb82777eeb350c87fdc6b2a9be8dc2f8afb7d.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

0xbae1face (token, spender, amount, deadline, user, v, r, s) wants the stored relayer as caller ("relayer"), recovers a claim signature with ecrecover and compares it with the user ("sig"). It then moves the user's approved tokens to the receiver and a fee to the fee wallet. The owner sets the relayer, the receiver, the fee and a pause by direct calls.

### Checks

- eth_getCode at block 26,680,000: 4,701 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0xbe454c39bfc39f426760ef40e8ccf39ede2b5f3a
- Sourcify and Routescan for 0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Eleven attempts were sent for one user; ten reverted and the last passed.
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has all eleven claim attempts, and the owner's setter calls, sent from 0xbe454c39bfc39f426760ef40e8ccf39ede2b5f3a.
- The user's direct USDT transfer to the receiver passes with code set at the user (check direct).
- The signed path is live at the block: the relayer is set, the pause is off, and the owner can change both.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
