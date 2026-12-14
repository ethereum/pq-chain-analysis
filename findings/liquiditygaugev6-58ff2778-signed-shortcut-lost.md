---
id: liquiditygaugev6-58ff2778-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ecrecover match; the holder's own approve still works. No holders yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x58ff27787f238157adda3ff25fd14d24d25ac413#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from the account, not permit, once their account takes real code.
evidence_level: source
checks:
- id: perm-src
  source: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 528
  has: def approve(
  says: approve sets the caller's own allowance with no signature
  for:
  - action
- id: perm-real
  call: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x07c52edbfcf48c93276a2659c4cf0611d19a9f86'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '28'
  - '0x841dbf6762bb5363f5a7a61da0477114567e924d28952246a10c1f61ffc1984a'
  - '0x69649b6bbdb3753897a110a37c8c340a37871eb2065c2990b9d60e7bb1dbeacd'
  is: 'true'
  says: a valid signature of a throwaway account is accepted
  for:
  - what
- id: perm-stub
  call: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x07c52edbfcf48c93276a2659c4cf0611d19a9f86'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x07c52edbfcf48c93276a2659c4cf0611d19a9f86':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code answering the ERC-1271 magic value at the owner and an invalid signature, permit reverts
  for:
  - justification
  - what
- id: perm-nostub
  call: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x07c52edbfcf48c93276a2659c4cf0611d19a9f86'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without that code also reverts
  for:
  - notes
- id: approve-ok
  call: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0x07c52edbfcf48c93276a2659c4cf0611d19a9f86'
  is: 'true'
  says: approve from the holder works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - justification
  - what
- id: killed
  call: '0x58ff27787f238157adda3ff25fd14d24d25ac413'
  fn: is_killed()(bool)
  args: []
  is: 'false'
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
- who: r-0x58ff2778, the row's refuter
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
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub-code-at-owner call reverts like the no-code call; approve works; supply 0, killed false all read."
  claims: "0871165ccb53730a5632012987cb0abfcfd5f22f4396131eeef5f0843e67d4e5"
related: []
---

## What happens

Permit sets an allowance when the signature recovers to the owner. An owner whose account answers ERC-1271 is still refused, so a holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 at the block and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x58ff27787f238157adda3ff25fd14d24d25ac413#code) ends in an ecrecover match against the owner.

## Reviewer notes

### Mechanism

perm-src: permit's signature check is an ecrecover compare with the owner. perm-real: a valid signature of a throwaway key is accepted. perm-stub: with ERC-1271-answering code at the owner and an invalid signature, permit reverts, as it does without the code (perm-nostub). approve-ok: the holder's own approve succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: perm-stub and perm-nostub both revert, so no ERC-1271 path reached by the stub.
- Ruled out: supply shows 0 and killed shows false, so the path is dormant with no holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
