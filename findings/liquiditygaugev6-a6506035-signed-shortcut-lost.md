---
id: liquiditygaugev6-a6506035-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit takes ECDSA only; a holder whose account takes real code loses it, while approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa65060350343aba4a2cf8b15846df4da3b92d9cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not permit, before moving an account to real code; permit stops working for
  it.
evidence_level: source
checks:
- id: name
  source: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source titles the contract LiquidityGaugeV6
  for:
  - name
- id: recover
  source: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover of the signed digest to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: nonce
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: nonces(address)(uint256)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0
  says: the throwaway owner's permit nonce is 0
  for:
  - notes
- id: valid
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x3484957027bfc609b2aabd42b6857b850025f8b630744bc2060cfef429c74118'
  - '0x7d2e123c4e29551606b92f076e14e1bb04934460ecaec58381b9e73c340b8fa1'
  is: true
  says: permit accepts a valid ECDSA signature of a throwaway key with no code (signed for nonce 0, no deadline
    limit)
  for:
  - what
- id: stub
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0x1626ba7e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with the override, the throwaway owner address holds code that answers the ERC-1271 magic value
  for:
  - what
- id: bad-plain
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x3484957027bfc609b2aabd42b6857b850025f8b630744bc2060cfef429c74118'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts: true
  says: permit reverts on a bad signature when the owner address holds no code
  for:
  - what
- id: bad-stub
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x3484957027bfc609b2aabd42b6857b850025f8b630744bc2060cfef429c74118'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: permit still reverts on the same bad signature when the owner address holds code that answers the ERC-1271
    magic value
  for:
  - justification
  - what
- id: approve-direct
  call: '0xa65060350343aba4a2cf8b15846df4da3b92d9cb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve succeeds when called from the address holding the stub code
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
- who: r-0xa6506035, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271; approve (line 527) needs no signature; valid, bad-stub and approve-direct checks read on node."
  claims: "57775a62d7c90efccd5da544ebe5094483b001ea61e0f24672442224c049c0b9"
related: []
---

## What happens

permit approves a spender only if ECDSA recovery of the signature returns the owner. A bad signature still reverts when the owner address holds code that answers the ERC-1271 magic value. approve from such an address succeeds. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa65060350343aba4a2cf8b15846df4da3b92d9cb#code) approves only when ECDSA recovery returns the owner; approve needs no signature.

## Reviewer notes

### Mechanism

recover: permit compares the ecrecover result with the owner. valid shows a valid ECDSA signature passes with nonce 0 (nonce). bad-plain and bad-stub revert alike, so code at the owner that answers the magic value (stub) changes nothing. approve-direct and approve show the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: bad-stub reverts exactly as bad-plain does.
- Ruled out: A closed path: valid passes, the killed flag reads false and total supply is 0 (supply, killed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
