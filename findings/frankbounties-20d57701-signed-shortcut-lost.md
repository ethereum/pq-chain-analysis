---
id: frankbounties-20d57701-signed-shortcut-lost
format: 2
title: A signed claim note stops paying if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant, unwired. Once wired, notes from a signer with real code stop; direct awards work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  name: FrankBounties
  code: verified
  code_url: https://etherscan.io/address/0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: onchain
checks:
- id: wired
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: wired()(bool)
  args: []
  is: false
  says: the contract has not been wired at the block
  for:
  - justification
  - what
- id: heart
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: heart()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no heart address is set
  for:
  - what
- id: tasks
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: taskCount()(uint256)
  args: []
  is: 0
  says: no task has been posted
  for:
  - what
- id: wire
  source: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  file: frank/FrankBounties.sol
  lines:
  - 49
  - 50
  has: if (msg.sender != deployer || wired) return false;
  says: wire sets the heart, treasury and token once, and only the deployer may call it
  for:
  - what
- id: deployer
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: deployer()(address)
  args: []
  is: '0x38ecd975ad58Ea876EA20DCcCBC3A4542ad7C8d1'
  says: the deployer address
  for:
  - what
- id: claim
  source: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  file: frank/FrankBounties.sol
  lines:
  - 96
  - 100
  has: if (s == address(0) || !_isMind(s)) return false;
  says: claim pays only when the signer of a note is the address the heart reports as mind
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  file: frank/FrankBounties.sol
  lines:
  - 147
  - 155
  has: return ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: award
  source: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  file: frank/FrankBounties.sol
  lines:
  - 90
  - 92
  has: if (!wired || !_isMind(msg.sender)) return false;
  says: award pays on a direct call from the mind address, with no signature
  for:
  - what
- id: live
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: claim(uint256,uint256,bytes)(bool)
  args:
  - 1
  - 100
  - '0x0a8cb56e1037fc900a191471d2943cf9e273ea69f1f850c80d0dfcce4b047ab7438abb99b2dcff51eec04c0e6404b12bbf397f6bb8788ef034385db2019933ec1b'
  from: '0x0000000000000000000000000000000000001111'
  override:
    '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000138ecd975ad58ea876ea20dcccbc3a4542ad7c8d1'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017c': '0x0000000000000000000000000000000000000000000000018000000000000000'
    '0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa':
      code: '0x7f00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a60005260206000f3'
    '0xbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb':
      code: '0x600160005260206000f3'
  is: true
  says: with the contract wired, a note signed by a mind address that has no code pays
  for:
  - justification
  - what
- id: no1271
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: claim(uint256,uint256,bytes)(bool)
  args:
  - 1
  - 100
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000001111'
  override:
    '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000138ecd975ad58ea876ea20dcccbc3a4542ad7c8d1'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017c': '0x0000000000000000000000000000000000000000000000018000000000000000'
    '0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa':
      code: '0x7f000000000000000000000000cccccccccccccccccccccccccccccccccccccccc60005260206000f3'
    '0xbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb':
      code: '0x600160005260206000f3'
    '0xcccccccccccccccccccccccccccccccccccccccc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: false
  says: with the mind address given code that answers the ERC-1271 magic value, a note with an invalid signature
    is refused
  for:
  - justification
  - what
- id: direct
  call: '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab'
  fn: award(uint256,address,uint256)(bool)
  args:
  - 1
  - '0x0000000000000000000000000000000000001111'
  - 100
  from: '0xcccccccccccccccccccccccccccccccccccccccc'
  override:
    '0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000138ecd975ad58ea876ea20dcccbc3a4542ad7c8d1'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017c': '0x0000000000000000000000000000000000000000000000018000000000000000'
    '0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa':
      code: '0x7f000000000000000000000000cccccccccccccccccccccccccccccccccccccccc60005260206000f3'
    '0xbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb':
      code: '0x600160005260206000f3'
    '0xcccccccccccccccccccccccccccccccccccccccc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: a direct award call from the mind address pays
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x20d57701, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a signed claim note recovered by ecrecover only, a direct award works; not
    wired at the block (no task exists); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (FrankBounties.sol:96-100) pays only if ecrecover signer passes _isMind; wired()=false, taskCount 0, award path direct; no1271 shows no ERC-1271 fallback"
  claims: "fae608144776190b6a5717f1f1e98389847f2f6322956d7718ca4ff79e0b4a7e"
related: []
---

## What happens

The contract is not wired at the block: no task exists and claims are refused. The deployer can wire it once. Then a claim note must recover, by ecrecover, to the mind address. A mind account with real code is not asked through ERC-1271, so its notes stop paying; a direct award still works.

## Evidence

- [claim](https://etherscan.io/address/0x20d57701f860ee354ff4a24b3ce10a649bb4f6ab#code) takes a signed note and pays only if it recovers to the mind address.

## Reviewer notes

### Mechanism

claim (check claim) recovers the note signer with ecrecover (check ecrec) and pays only for the mind address. Checks wired, heart and tasks show the contract is unwired with no task. Checks live, no1271 and direct run against a hypothetical wired state: a valid note pays, an invalid note is refused even when the mind address answers the ERC-1271 magic value, and a direct award pays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: check no1271 shows an invalid note is refused when the mind address has code answering the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
