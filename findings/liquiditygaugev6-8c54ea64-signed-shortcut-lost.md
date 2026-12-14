---
id: liquiditygaugev6-8c54ea64-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit passes only on an ecrecover match; the direct approve call stays open to the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving the account to real
  code.
evidence_level: source
checks:
- id: ecr
  source: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: srcapprove
  source: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance of the caller
  for:
  - action
- id: name
  source: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source titles the contract LiquidityGaugeV6
  for:
  - name
- id: valid
  call: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2525e3ecfe4c038a5d8baf3e66f661bf4011d969'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4102444800
  - 28
  - '0x4c9cc2885779b768ee53b0b74523aed477c0b0ebf0f53ab21f623a3b1a90537c'
  - '0x107bfcd2e2ba151a564395f1289fc4d1f0395f33a91bbdab1908bf42a2c828e5'
  says: a valid signature of a throwaway owner passes permit
  is: true
  for:
  - justification
  - what
- id: nostub
  call: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2525e3ecfe4c038a5d8baf3e66f661bf4011d969'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4102444800
  - 28
  - '0x4c9cc2885779b768ee53b0b74523aed477c0b0ebf0f53ab21f623a3b1a90537c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  says: a bad signature with no code at the owner reverts
  reverts: true
  for:
  - what
- id: stubbad
  call: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2525e3ecfe4c038a5d8baf3e66f661bf4011d969'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4102444800
  - 28
  - '0x4c9cc2885779b768ee53b0b74523aed477c0b0ebf0f53ab21f623a3b1a90537c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  says: a bad signature reverts even when the owner holds code answering the ERC-1271 magic value
  reverts: true
  override:
    '0x2525e3ecfe4c038a5d8baf3e66f661bf4011d969':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x2525e3ecfe4c038a5d8baf3e66f661bf4011d969'
  override:
    '0x2525e3ecfe4c038a5d8baf3e66f661bf4011d969':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an owner that holds code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8c54ea64, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); a bad signature still reverts with a stub owner answering 1271; direct approve works (line 527); permit passes with a valid signature."
  claims: "c91b5cdb398c16bbbd48778ec21d344865bd8bfb2122d3101888e941a8e20d45"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner. An owner holding code that answers ERC-1271 is not asked; a bad signature still reverts. A direct approve from that owner still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x8c54ea644d6f476fed71dfb8673ddd8c8a1c6106#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecr: permit compares ecrecover with the owner. valid: a valid signature passes. stubbad vs nostub: a bad signature reverts with or without ERC-1271-answering code at the owner. approve: the direct call works from that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stubbad: ERC-1271 is not asked for an owner with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
