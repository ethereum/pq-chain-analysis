---
id: liquiditygaugev6-88342ab5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner's permit signature stops working once its account takes real code; approve from that account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x88342ab58ae18391f1e26a8287ab418b009322e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have holders whose accounts will take real code call approve from the account instead of relying on a permit
  signature.
evidence_level: source
checks:
- id: ecr
  source: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature test is ecrecover equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a direct external call
  for:
  - action
  - justification
- id: supply
  call: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
- id: good
  call: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  data: '0xd505accf0000000000000000000000001e4e0351424123871305c2ce3bc4a955b183bff500000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b03893be36a512d28be2f4d53369327a9b7f8f3297670eeeb3dafe04a0349949e26bf101110108166f86b5e96b9770b4ad426ffec9b14336511d01f5f50713889'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit with a valid signature by an owner key that has no code returns true
  for:
  - what
- id: bad-nostub
  call: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  data: '0xd505accf0000000000000000000000001e4e0351424123871305c2ce3bc4a955b183bff500000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c29c51b912e88c2240d689aff9b9fd4919fd5b01ad0ea9ca89a327b2e1581c7c4210a741c14034d9334ada93e674bc101f0afafc9702690207609ae16e86cc933'
  reverts: true
  says: the same permit signed by another key reverts
  for:
  - what
- id: bad-stub
  call: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  data: '0xd505accf0000000000000000000000001e4e0351424123871305c2ce3bc4a955b183bff500000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c29c51b912e88c2240d689aff9b9fd4919fd5b01ad0ea9ca89a327b2e1581c7c4210a741c14034d9334ada93e674bc101f0afafc9702690207609ae16e86cc933'
  override:
    '0x1e4e0351424123871305c2ce3bc4a955b183bff5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call still reverts when the owner has code that returns the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve-stub
  call: '0x88342ab58ae18391f1e26a8287ab418b009322e6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - 5
  from: '0x1E4e0351424123871305C2Ce3Bc4a955B183BfF5'
  override:
    '0x1e4e0351424123871305c2ce3bc4a955b183bff5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve from an owner address that holds code succeeds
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
- who: r-0x88342ab5, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573); bad-stub reverts with ERC-1271 owner code, approve-stub passes; supply 0 and is_killed true are read."
  claims: "45e0305984428492d62e08b90023153fb881425f7687d9a803feaeb78fb34fb4"
related: []
---

## What happens

permit approves a spender only when ecrecover returns the owner; an owner that answers ERC-1271 does not help. Total supply is 0 and the killed flag reads true; permit still accepts a valid signature. approve from the holder's own account works.

## Evidence

- [permit](https://etherscan.io/address/0x88342ab58ae18391f1e26a8287ab418b009322e6#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

ecr shows the permit signature check is an ecrecover compared with the owner. bad-nostub and bad-stub differ only in code at the owner (a stub answering the ERC-1271 magic value); both revert for a wrong-key signature, while good passes for the owner's key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: bad-stub: an owner whose code answers ERC-1271 is not asked, so there is no ERC-1271 path for owners with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
