---
id: liquiditygaugev6-70e64c21-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ecrecover match; the holder's own approve call stays open, so only the signed
  path is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x70e64c212a3a54b9ac22331812df389c9ca6b53f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, and do not rely on permit
  afterwards.
evidence_level: source
checks:
- id: rec
  source: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 577
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit function body asserts the ecrecover result equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: apr
  source: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a direct function that sets the caller's allowance
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '4102444800'
  - '27'
  - '0xb1aaa21fbf51c7c23bb9823df74b75f18800edae0d53cee7be951f20fb78bfa6'
  - '0x1b8f8d0ffc01926b8ce6bca2ba42a9a7cb3573c27896b429b573197cb12b64b0'
  says: permit returns true for a valid signature of a throwaway owner
  is: 'true'
  for:
  - what
- id: badplain
  call: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '4102444800'
  - '27'
  - '0xb1aaa21fbf51c7c23bb9823df74b75f18800edae0d53cee7be951f20fb78bfa6'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit with a wrong signature reverts, owner without code
  reverts: true
  for:
  - what
- id: stubbad
  call: '0x70e64c212a3a54b9ac22331812df389c9ca6b53f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '4102444800'
  - '27'
  - '0xb1aaa21fbf51c7c23bb9823df74b75f18800edae0d53cee7be951f20fb78bfa6'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same call with a stub answering the ERC-1271 magic value at the owner still reverts
  reverts: true
  override:
    '0xeb4665750b1382df4aebf49e04b429aaac4d9929':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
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
- who: r-0x70e64c21, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; direct approve (514) stays; supply 0, is_killed false, valid permit returns true at the block."
  claims: "1a3026bb85753315d7820905f08de675ae0209e2afa77dbf5ea21e66cdd4900c"
related: []
---

## What happens

Total supply reads 0 and the killed flag reads false; permit runs for a valid signature. Permit accepts a signature only when ecrecover returns the owner; a stub at the owner that answers the ERC-1271 magic value does not change a refusal. Holders can still call approve themselves.

## Evidence

- [permit](https://etherscan.io/address/0x70e64c212a3a54b9ac22331812df389c9ca6b53f#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

rec shows the permit body asserts the ecrecover result equals the owner; badplain and stubbad show a wrong signature is refused with and without the magic-value stub at the owner; valid shows permit passes for a valid signature; apr shows approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stubbad refuses a wrong signature with the stub, as badplain does without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
