---
id: liquiditygaugev6-05294f9a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA match; the holder's direct approve still works, so this is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve directly, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1869272b03c1a0940ec3148185d2d32336af4fa20eb090efeaaa23741ab63478'
  - '0x2f9f1a9b8040a01fe7f15bf756a7c6fcb65cbda656fcdea5b27fb379e8703af6'
  is: 'true'
  says: a valid owner signature makes permit succeed
  for:
  - justification
  - what
- id: bad-sig-stub
  call: '0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1869272b03c1a0940ec3148185d2d32336af4fa20eb090efeaaa23741ab63478'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with ERC-1271-answering code at the owner, an invalid signature still reverts
  for:
  - action
  - justification
  - what
- id: approve-ok
  call: '0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552'
  fn: totalSupply()(uint256)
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
- who: r-0x05294f9a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA match with the owner, approve
    works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); permit-ok passes, bad-sig-stub reverts with ERC-1271 code, approve-ok passes, totalSupply 0."
  claims: "538bf94d9181c4940c4e55eb99837bbad07c37374f9dc84ae1b3616649beb2a0"
related: []
---

## What happens

The gauge's permit approves a spender when the recovered signer equals the owner, with no ERC-1271 branch. An owner whose account takes real code can no longer sign permits; approve by the owner still works. Total supply is 0, so no holder uses permit yet.

## Evidence

- [permit](https://etherscan.io/address/0x05294f9a5dcd9610c8bbc78b5274fdbd79caa552#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrecover: permit compares the recovered address with the owner. permit-ok: a valid signature passes. bad-sig-stub: with ERC-1271-answering code at the owner, an invalid signature still reverts. approve-ok: approve works from the owner. supply: total supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: bad-sig-stub shows an owner with code answering the magic value does not make an invalid signature pass.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
