---
id: liquiditygaugev6-ba2fe07d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the permit signature path stops for such holders; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use the direct approve call, not a permit signature, once the holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract is named LiquidityGaugeV6
  for:
  - name
- id: permitdef
  source: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the permit function
  for:
  - what
- id: ecr
  source: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvedef
  source: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: the approve function
  for:
  - evidence-2
- id: approveset
  source: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
- id: good
  call: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x8f3799f0e089fed8e8485b3d91ca7f149dbe6ce2700fcedfa208ea64e3fd4ae8'
  - '0x33fd9df0f78fbe8891bb486e30f5a0306f8b28c96b854760cc0b8106c49f3e1f'
  is: true
  says: permit accepts a valid signature by the owner's key
  for:
  - notes
- id: bad
  call: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x8f3799f0e089fed8e8485b3d91ca7f149dbe6ce2700fcedfa208ea64e3fd4ae8'
  - '0x33fd9df0f78fbe8891bb486e30f5a0306f8b28c96b854760cc0b8106c49f3e1f'
  reverts: true
  says: the same call with another owner and the same signature reverts
  for:
  - what
- id: badstub
  call: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x8f3799f0e089fed8e8485b3d91ca7f149dbe6ce2700fcedfa208ea64e3fd4ae8'
  - '0x33fd9df0f78fbe8891bb486e30f5a0306f8b28c96b854760cc0b8106c49f3e1f'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call with code at that owner that answers the ERC-1271 magic value still reverts
  for:
  - what
- id: stubans
  call: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code at that owner answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called directly from an address holding that code returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1'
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
- who: r-0xba2fe07d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch (badstub reverts); approve (line 527) sets allowance with no signature."
  claims: "82193ab9494af20bafd36d5e411511f68a126ed1c51c893de063144f704d9076"
related: []
---

## What happens

Permit recovers the signer with ecrecover and requires it to equal the owner; an owner holding ERC-1271-answering code does not make a bad signature pass. A holder whose account takes real code loses permit; approve called directly still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1#code) compares the ecrecover result with the owner.
- [approve](https://etherscan.io/address/0xba2fe07d59550e1dfca6cda6f8b2313cd21838e1#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (permitdef) compares the ecrecover result with the owner (ecr). A valid signature by a throwaway key is accepted (good); a signature by that key for another owner reverts (bad), also when that owner holds code that answers the ERC-1271 magic value (stubans, badstub). approve (approvedef, approveset) works from such an owner (direct).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: bad and badstub differ only by the stub code at the owner and both revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
