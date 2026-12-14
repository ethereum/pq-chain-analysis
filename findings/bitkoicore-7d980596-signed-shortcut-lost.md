---
id: bitkoicore-7d980596-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed relay; the direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  name: BitKoiCore
  code: verified
  code_url: https://etherscan.io/address/0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47510c0cda98a9110f3f860e6650ae992b705441'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send approvals directly instead of through the signed relay before moving the account to real code.
evidence_level: onchain
checks:
- id: ecr
  source: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  file: BitKoiCore.sol
  line: 452
  has: ecrecover(
  says: the signed relay compares the recovered address with the named user
  for:
  - evidence-1
  - justification
  - what
- id: noerc
  selector: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: stubok
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code at the named user answers the ERC-1271 magic value
  for:
  - notes
- id: ok
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x11553a9cf404db6a240d744c90af68186696f0de28e874c5c46d03411058feaa'
  - '0x6bc116136cf164478fbaa44281867c5e0fe66cb28d9bfc310e64660e91e40d7b'
  - 28
  says: a valid signature by the key of the named user is accepted
  is: 0x
  for:
  - what
- id: okstub
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x11553a9cf404db6a240d744c90af68186696f0de28e874c5c46d03411058feaa'
  - '0x6bc116136cf164478fbaa44281867c5e0fe66cb28d9bfc310e64660e91e40d7b'
  - 28
  says: the same valid signature is accepted when the named user's address holds the stub code
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  for:
  - notes
- id: bad
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x9a2104ce5bb577ca345d007384643f0ac2bf2e79153db90afe00f08a1f1bc5e7'
  - '0x5f4d569613089ef65d1417ad951db43f8af8098f90c1b2400ec544138aa01918'
  - 28
  says: a signature by another key is refused
  reverts_with: Signer and signature do not match
  for:
  - notes
- id: badstub
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x9a2104ce5bb577ca345d007384643f0ac2bf2e79153db90afe00f08a1f1bc5e7'
  - '0x5f4d569613089ef65d1417ad951db43f8af8098f90c1b2400ec544138aa01918'
  - 28
  says: a signature by another key is still refused when the named user's address holds code that answers the ERC-1271
    magic value
  reverts_with: Signer and signature do not match
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: direct
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same approval, called directly by an account that holds the stub code, succeeds
  is: []
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: paused()(bool)
  is: true
  says: the paused flag reads true
  for:
  - what
- id: supply
  call: '0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544'
  fn: totalSupply()(uint256)
  is: 209
  says: total supply reads 209
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7d980596, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover compared with the named user (BitKoiCore.sol:452); badstub refuses a wrong key with ERC-1271 stub code, ok accepts a valid one while paused is true, direct succeeds."
  claims: "dca826c14c7f8400adcb087c1459fd8d9045508b8fd51e14c161c53a54957fef"
related: []
---

## What happens

The relay accepts a call only if ecrecover returns the named user, and it asks no ERC-1271 contract. It accepts a valid signature while the paused flag reads true and supply reads 209. The direct call needs no signature.

## Evidence

- [The relay](https://etherscan.io/address/0x7d9805963f0ece2e4a5cfa6f5807ed6213ed8544#code) recovers the signer with ecrecover and compares it with the named user.

## Reviewer notes

### Mechanism

ecr shows the recovered address compared with the named user; noerc shows no isValidSignature selector; ok and okstub accept a valid signature; bad and badstub refuse another key's, with or without code that answers the magic value (stubok); direct shows the approval without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub refuses, noerc shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
