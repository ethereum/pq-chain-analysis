---
id: bigtoken-c4d23f62-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the signed approval path
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops for such a holder; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  name: BigToken
  code: verified
  code_url: https://etherscan.io/address/0xc4d23f624fba0d4d86574efda04591a75d6f2a1e#code
  copies: 6
  family: caa2030b148435227a3d054bf1a65eef
  upgradeable: 'no'
  admin: '0x4e5b3043feb9f939448e2f791a66c4ea65a315a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve from the account itself before moving it to real code, instead of relying
  on a signed permit.
evidence_level: source
checks:
- id: name
  source: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  file: BigToken.sol
  line: 114
  has: contract BigToken is
  says: the contract is named BigToken
  for:
  - name
- id: permit
  source: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  file: BigToken.sol
  line: 339
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit accepts only a signature that verifies for the named holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  file: BigToken.sol
  line: 379
  has: return (signer != address(0) && signer == target);
  says: the check compares the recovered address with the named holder
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: approve works when called from the holder's own account
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: diff-plain
  call: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000005151'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: permit for a named holder with no code and a bad signature reverts
  for:
  - what
- id: diff-stub
  call: '0xc4d23f624fba0d4d86574efda04591a75d6f2a1e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000005151'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x0000000000000000000000000000000000005151':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same permit still reverts when the named holder has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc4d23f62, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BigToken.sol:327-339, 379) needs ecrecover == holder with no ERC-1271 branch; diff-stub reverts like diff-plain; approve (line 297) works directly; supply 0 read."
  claims: "f978807f916c167102951fe4f2878e044796aa8861f9203ae64fcd04de42d8dc"
related: []
---

## What happens

The token's permit sets an allowance only if an ECDSA signature recovers to the named holder. It never asks the holder's account through ERC-1271, so a holder whose account takes real code can no longer sign. Direct approve still works. Total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0xc4d23f624fba0d4d86574efda04591a75d6f2a1e#code) requires an ECDSA signature that recovers to the named holder.

## Reviewer notes

### Mechanism

permit requires the check named permit, which compares the ECDSA-recovered address (ecrec) with the named holder. diff-stub and diff-plain are the same call with and without ERC-1271-answering code at the named holder: both revert. direct shows approve works from any account. supply shows total supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 branch: diff-stub reverts as diff-plain does when the holder has code that answers the ERC-1271 magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
