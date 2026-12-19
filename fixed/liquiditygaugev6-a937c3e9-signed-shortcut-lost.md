---
id: liquiditygaugev6-a937c3e9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of signing a permit before moving the account to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: fn
  source: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - what
- id: recover
  source: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc5561e12e1f31245bafcbe6fbd70491731c76863a0b128decc9ac29cbf8dac87'
  - '0x513d5adaa5dee17f7995ae9cf943041b8915f26b15bcd146372a9eec63c8d39b'
  is: 'true'
  says: a valid signature by a throwaway key for its own address is accepted
  for:
  - what
- id: badsig
  call: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc5561e12e1f31245bafcbe6fbd70491731c76863a0b128decc9ac29cbf8dac87'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a bad signature for that owner reverts
  for:
  - what
- id: stubbad
  call: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc5561e12e1f31245bafcbe6fbd70491731c76863a0b128decc9ac29cbf8dac87'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts when the owner holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: a direct approve succeeds from an owner that holds that code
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
- who: r-0xa937c3e9, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); a bad signature reverts even when the owner's code answers ERC-1271; approve works directly; permit is live (valid true)."
  claims: "8de625561915bc38ee8e83c49ca6da3c0d1fb01f861f49b7d8c2e2d7cc9c9ef9"
related: []
---

## What happens

The permit function accepts a signature only when ECDSA recovery returns the owner. An owner whose account takes real code is not asked through ERC-1271; a direct approve still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa937c3e9550f4f44e0ced14b51b8ff71209b0e05#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

fn and recover show permit recovers with ECDSA and compares to the owner. badsig vs stubbad differ only in code at the owner (an ERC-1271 stub that returns the magic value): both revert, so no ERC-1271 branch runs. valid shows a good signature is accepted today; approve shows the direct path works from an owner with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: stubbad reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
