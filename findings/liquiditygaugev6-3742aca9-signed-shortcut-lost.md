---
id: liquiditygaugev6-3742aca9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit compares an ecrecover result with the owner; approve is the direct twin.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: permit-header
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - what
- id: permit-body
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 579
  has: ecrecover(digest, _v, _r, _s)
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit sets the owner's allowance
  for:
  - notes
- id: approve-header
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: the direct function is approve
  for:
  - what
- id: approve-act
  source: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance
  for:
  - justification
  - what
- id: no1271-bytecode
  bytecode: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  has: 1626ba7e
  absent: true
  says: the runtime code lacks the ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: valid-permit
  call: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '18446744073709551615'
  - '28'
  - '0x07471a03a784cef951a82002aec11fb2c18a5326014d799d1b918cc60b72a726'
  - '0x5f5411cafca7cab5d7115c065565209f0bcf23261547cb1fe7c33da7b0a20c5e'
  is: 'true'
  says: a permit signed by the owner's key returns true
  for:
  - what
- id: changed-permit
  call: '0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000bb'
  - '2'
  - '18446744073709551615'
  - '28'
  - '0x07471a03a784cef951a82002aec11fb2c18a5326014d799d1b918cc60b72a726'
  - '0x5f5411cafca7cab5d7115c065565209f0bcf23261547cb1fe7c33da7b0a20c5e'
  reverts: true
  says: the same signature with a changed value reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x3742aca9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit compares an ecrecover result with the owner; approve is the direct
    twin.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit header, ecrecover in the whole function, its own comparison line, approve header and act line, ERC-1271 selector absent, supply 0, valid permit true and changed value reverts (live on the path)."
  claims: "107503563ef65542790c8d2c1f6092f1000d749314d126b1615e65fe5d0d7fd8"
related: []
---

## What happens

Its permit function recovers the signer with ecrecover and compares it with the owner. The direct approve function sets the caller's allowance. Selector 1626ba7e is absent from its runtime code. Total supply reads 0; a permit with a valid signature returns true.

## Evidence

- [permit](https://etherscan.io/address/0x3742aca9ad8655d2d3eab5569ef1bdb4c5d52e5d#code) recovers with ecrecover and compares the result with the owner.

## Reviewer notes

### Mechanism

permit-body and permit-compare: the signed function recovers with ecrecover and compares the result with the owner argument; permit-act sets the allowance. approve-act is the direct twin. no1271-bytecode: selector 1626ba7e absent. valid-permit and changed-permit: one changed argument flips true to a revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: changed-permit: the same valid signature with a changed value reverts, so the call checks the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
