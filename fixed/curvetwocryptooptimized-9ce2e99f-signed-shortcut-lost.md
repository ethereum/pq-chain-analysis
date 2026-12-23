---
id: curvetwocryptooptimized-9ce2e99f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit rests on ecrecover alone; the holder's own approve still works, so a notice, not a loss.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x9ce2e99f66b78b27ca0063042947c83349a7f1c7#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '2000000000'
  - 27
  - '0x3a1e695975e12a5248de5e1c72be5f4ebc08c5026bdeb21fffd11b10c49d6584'
  - '0x6a64bb51dd9650d06fd8666aac5cd2220d8f7eb95eac286b094b6974f5666a47'
  is: 'true'
  says: a valid signature of a key with no code is accepted
  for:
  - what
- id: bad-plain
  call: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '2000000000'
  - 27
  - '0x744c05f787c30d8e166b590bf781b79e307d9e34e413ec0e1ec97913d1c8ecbc'
  - '0x39713631afef4ce4a4030f58c392d6c84fae5606e259c9b09b34db1b2b2db5d9'
  reverts: true
  says: a signature by another key is refused
  for:
  - justification
  - what
- id: bad-stub
  call: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '2000000000'
  - 27
  - '0x744c05f787c30d8e166b590bf781b79e307d9e34e413ec0e1ec97913d1c8ecbc'
  - '0x39713631afef4ce4a4030f58c392d6c84fae5606e259c9b09b34db1b2b2db5d9'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call is refused with ERC-1271-answering code at the owner
  for:
  - action
  - justification
  - what
- id: approve-stub
  call: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 'true'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner with that code can still approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x9ce2e99f66b78b27ca0063042947c83349a7f1c7'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9ce2e99f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature test is ecrecover==_owner (CurveTwocryptoOptimized.vy:1406, no isValidSignature in source); bad-stub reverts, approve-stub true; good permit passes"
  claims: "9043962270420ed923e3eefbb86f8f201aa66cf81a1b8c04fb03cbdc95ee9cd5"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner. With a stub at the owner that answers ERC-1271, a bad signature still reverts; approve by the owner works. Total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x9ce2e99f66b78b27ca0063042947c83349a7f1c7#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the only signature test in permit; good shows a valid signature passes; bad-plain and bad-stub are the same call with and without an ERC-1271-answering stub at the owner, both revert; approve-stub shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: bad-stub reverts the same as bad-plain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
