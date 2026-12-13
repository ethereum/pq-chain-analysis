---
id: contract-7de11e44-rotate-signer-before-migrating
format: 2
title: Signature check stops recognising a stored signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7de11e4488f0e598e3572670c11964f29360b527'
  code: bytecode
  code_url: https://etherscan.io/address/0x7de11e4488f0e598e3572670c11964f29360b527#code
  copies: 2
  family: db17267397c2233517f3b921b4157d3d
  upgradeable: 'no'
  admin: '0xa09b1d25309c1ab148cdd40141ce9ac70b4501dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the stored signer before its account takes real code.
evidence_level: bytecode
checks:
- id: isv-plain
  call: '0x7de11e4488f0e598e3572670c11964f29360b527'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: a signature by a key that is not the stored signer is refused
  for:
  - evidence-1
  - justification
  - what
- id: isv-set
  call: '0x7de11e4488f0e598e3572670c11964f29360b527'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  override:
    '0x7de11e4488f0e598e3572670c11964f29360b527':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: '0x1626ba7e'
  says: the same call is accepted when the stored signer is set to the key that signed
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x7de11e4488f0e598e3572670c11964f29360b527'
  slot: '0x2'
  is: '0x0000000000000000000000005d43fd96fbb76717b32d831cc1cca149ff9e153f'
  says: the stored signer address
  for:
  - action
  - what
- id: signer-code
  code: '0x5d43fd96fbb76717b32d831cc1cca149ff9e153f'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x5d43fd96fbb76717b32d831cc1cca149ff9e153f'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: setter-rand
  call: '0x7de11e4488f0e598e3572670c11964f29360b527'
  data: '0x969ac7c000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa7'
  says: the function that replaces the stored signer refuses a caller that is not the owner
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0x7de11e4488f0e598e3572670c11964f29360b527'
  data: '0x969ac7c000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  from: '0xa09b1d25309c1ab148cdd40141ce9ac70b4501dc'
  is: 0x
  says: the same call from the owner succeeds
  for:
  - action
  - justification
  - what
- id: owner
  storage: '0x7de11e4488f0e598e3572670c11964f29360b527'
  slot: '0x0'
  is: '0x000000000000000000000000a09b1d25309c1ab148cdd40141ce9ac70b4501dc'
  says: the owner address
  for:
  - justification
  - what
- id: owner-code
  code: '0xa09b1d25309c1ab148cdd40141ce9ac70b4501dc'
  is: contract
  says: the owner is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7de11e44, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate at bytecode level: the signature check accepts only a stored signer
    which the owner contract can replace; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isv-plain/isv-set differential (same sig, stored address flipped to signer) shows isValidSignature accepts only the stored key; setter-rand/owner, signer-code/nonce, owner-code back the rest."
  claims: "ec2ca4bac8a5097040015b4998e997885bae02d4b79a9c8587776b2981782e02"
related: []
---

## What happens

Its ERC-1271 check recovers the signer with ECDSA and accepts only a stored address. That signer has no code and has sent nothing; the owner contract can replace it. A signer whose account takes real code would stop being recognised.

## Evidence

- [The deployed code](https://etherscan.io/address/0x7de11e4488f0e598e3572670c11964f29360b527#code) refuses a signature by another key, and accepts it once the stored address is that key.

## Reviewer notes

### Mechanism

isv-plain and isv-set call the signature check with one signature and differ only in the stored address (signer); the answer flips from refusal to the ERC-1271 value. setter-rand and setter-owner show the setter refuses a non-owner and accepts the owner (owner, owner-code).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer-code and signer-nonce: the stored signer has no code and has sent no transaction at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
