---
id: liquiditygaugev6-a11d2a81-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder on real code; approve still works. Matters only if a holder migrates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa11d2a816b451d467b37e9803f054fdadd97064b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly with approve before moving an account to real code; do not rely on permit afterwards.
evidence_level: source
checks:
- id: ec
  source: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is recovered with ecrecover and compared with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: g1
  source: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: the owner may not be the zero address
  for:
  - notes
- id: g2
  source: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: the deadline must not have passed
  for:
  - notes
- id: apprsrc
  source: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance
  for:
  - notes
- id: good
  call: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000b0'
  - '5'
  - '4102444800'
  - '28'
  - '0x171ad5f65c5c52048fa9e8bb45d5fa55e2cb68354853b959f48cd9224189a6c1'
  - '0x0fa3e92c6d537cdc1ad43d16739c0498d01042f68271afc285345ab0fffd9db2'
  is: 'true'
  says: a valid signature of a throwaway key is accepted
  for:
  - justification
  - what
- id: stubbad
  call: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000b0'
  - '5'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, a bad signature is still refused
  for:
  - justification
  - what
- id: nostub
  call: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000b0'
  - '5'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same bad signature with no code at the owner is refused too
  for:
  - notes
- id: appr
  call: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b0'
  - '5'
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa11d2a816b451d467b37e9803f054fdadd97064b'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa11d2a81, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no 1271 fallback (stubbad refused); approve uses msg.sender (:527); supply 0 and guards read."
  claims: "020b0ad91d313e2eb4aa6662fa42348efdc576284d188cb94ab0a9243ddbcf1e"
related: []
---

## What happens

Permit approves a spender when the owner's signature recovers to the owner, checked with ecrecover and no ERC-1271 call. A holder whose account takes real code can no longer use permit, but approve still works. Total supply is 0, so no one holds a balance yet.

## Evidence

- [permit](https://etherscan.io/address/0xa11d2a816b451d467b37e9803f054fdadd97064b#code) accepts a signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

ec shows permit compares the ecrecover result with the owner argument. good shows a valid signature of a throwaway key is accepted. stubbad shows an owner holding code that answers the ERC-1271 magic value is still refused with a bad signature, as is nostub. appr shows the holder's direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second signature check for owners with code: stubbad and nostub give the same refusal, so none helps the stub.
- Ruled out: a closed path: guards owner not zero (g1) and deadline (g2) are read; supply is read as 0 (supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
