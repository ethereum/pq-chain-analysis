---
id: liquiditygaugev6-565c7b50-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once the holder's account takes real code.
evidence_level: source
checks:
- id: src
  source: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: goodok
  call: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551616'
  - 28
  - '0x927291b4d4c84bf1a7abc757314c5de9b4ec59cc7565d99a4740d324e70a9586'
  - '0x321ab03eae32a741293c8bdc138e01e582cb1dcd52f3f75cca512f4a7b534108'
  is: true
  says: permit accepts a valid signature of a throwaway owner
  for:
  - what
- id: badplain
  call: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551616'
  - 28
  - '0xdf70d9281441a4f8e5e147f97c1e61e4842656364d7ab9d3ea2ab48a498bd552'
  - '0x65a113d4d97611f22112b49157a77e02066a405952b566b2c9d3595331ceb998'
  reverts: true
  says: a signature of another key is refused
  for:
  - notes
- id: badstub
  call: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551616'
  - 28
  - '0xdf70d9281441a4f8e5e147f97c1e61e4842656364d7ab9d3ea2ab48a498bd552'
  - '0x65a113d4d97611f22112b49157a77e02066a405952b566b2c9d3595331ceb998'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same wrong signature is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder can approve a spender by a direct call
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
- who: r-0x565c7b50, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false, a valid signature accepted; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); badstub shows ERC-1271 code is not asked; approve works directly; killed false, valid signature accepted, so the path is live."
  claims: "c9a7d1dfdff367f41a9343b2cc4606896e7a747d3407f7987db455793a56d36e"
related: []
---

## What happens

Permit accepts a signature when ecrecover returns the owner; an owner with ERC-1271 code is not asked. Holders whose accounts take real code lose permit; approve still works. Total supply is 0 and no one holds a balance; the killed flag reads false; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x565c7b500f2d2c3bb0ca9ff27c562c3705cb8e12#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

src shows permit comparing ecrecover with the owner. goodok: a valid signature is accepted. badstub: the same call with a signature of another key still reverts when the owner has code that answers the ERC-1271 magic value, so that code is not asked. approve: the holder approves directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: badplain and badstub give the same refusal, so ERC-1271 code at the owner changes nothing for a wrong signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
