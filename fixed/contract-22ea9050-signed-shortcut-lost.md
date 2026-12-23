---
id: contract-22ea9050-signed-shortcut-lost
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
  address: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/d10617eb23aec0943c71876192104806deef3b481ce90cb57ce5474882e7c7fc.sol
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
  note: "tools/verify_card.py, another model, from --prepare: The relayer's claim passes one block before it was sent and fails with one digit changed; the user's call is refused, no ERC-1271 path exists, and a direct USDC transfer passes with code at the user."
  claims: "147483f3c45e81e315713b417bb9bbfafae5887b5f8f418b1f9ed0d1d26fddb9"
related: []
checks:
- id: moved
  tx: '0xd4afd9ff6a3512c47be1e8f4621c4130e64b6c41b849fd567f3f7b5844cad26f'
  to: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  ok: true
  says: the relayer sent a claim with a user's signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  data: '0x2ada8a32000000000000000000000000e15704b53774caeb39a86436ef42016c75ae96180000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ad6a9ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410429f8bfe7665ecbcf216c94c1301528ad3efd65ba8d08062286931e43bcf3ba429956b510f81296a90f10c8f7afb6f9bc15c4df48e0d35bdbf9110f81993cda1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26014890
  is: 0x
  from: '0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  data: '0x2ada8a32000000000000000000000000e15704b53774caeb39a86436ef42016c75ae96180000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ad6a9ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410429f8b0e7665ecbcf216c94c1301528ad3efd65ba8d08062286931e43bcf3ba429956b510f81296a90f10c8f7afb6f9bc15c4df48e0d35bdbf9110f81993cda1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26014890
  reverts_with: bad sig
  from: '0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e'
  says: with one digit of the user's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  data: '0x2ada8a32000000000000000000000000e15704b53774caeb39a86436ef42016c75ae96180000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ad6a9ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410429f8bfe7665ecbcf216c94c1301528ad3efd65ba8d08062286931e43bcf3ba429956b510f81296a90f10c8f7afb6f9bc15c4df48e0d35bdbf9110f81993cda1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26014890
  reverts_with: not relayer
  from: '0xe15704b53774caeb39a86436ef42016c75ae9618'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: relayer
  call: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  data: '0x8406c079'
  is: '0x000000000000000000000000a524ecb8ca2592ac3ed9a562fd467c02e09e003e'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: treasury
  call: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
  data: '0x61d027b3'
  is: '0x000000000000000000000000021c99689f18fb4734d5bba4edda16e0ff766bf4'
  says: the address that receives the tokens
  for:
  - what
  - notes
- id: direct
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: 'transfer(address,uint256)(bool)'
  args:
  - '0x021c99689f18fb4734d5bba4edda16e0ff766bf4'
  - '1524963'
  at: 26014890
  from: '0xe15704b53774caeb39a86436ef42016c75ae9618'
  override:
    '0xe15704b53774caeb39a86436ef42016c75ae9618':
      code: '0x60006000f3'
  is: true
  says: the user can pay the treasury directly with its USDC when its account has code
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c'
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

This contract moves the tokens a user approved to a fixed treasury, on the user's signature. Only one relayer account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/tx/0xd4afd9ff6a3512c47be1e8f4621c4130e64b6c41b849fd567f3f7b5844cad26f) passed when the operator sent it; with one digit of the user's signature changed, it is refused.
- The [contract](https://etherscan.io/address/0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c#code) refuses the same call from the user; its [decompiled code](code/d10617eb23aec0943c71876192104806deef3b481ce90cb57ce5474882e7c7fc.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

claim (0x2ada8a32: user, nonce, deadline, signature) wants the constant relayer 0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e as caller ("not relayer"), recovers an EIP-712 signature with ecrecover and compares it with the user ("bad sig"). For each token of a fixed list it then moves the smaller of the user's balance and allowance to the treasury.

### Checks

- eth_getCode at block 26,680,000: 2,409 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x22ea90509cb7bf8c267827c4fef6f5cffb55f00c: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has the claim function called only from the relayer 0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e.
- The user's direct USDC transfer to the treasury passes with code set at the user (check direct).
- The signed path is live at the block: the relayer is a constant and no pause or end exists.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
