---
id: liquiditygaugev6-12405bdd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit takes only the owner's ECDSA signature; approve by the holder itself still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of signing a permit before moving the holder's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance
  for:
  - action
  - justification
  - what
- id: ok
  call: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xE12C1Ae5D95b54cD5dB15bE5c55F55B60b78FBc5'
  - '0x00000000000000000000000000000000000000b2'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x281d2ec1447dc2687cc8d0fcd9daf4bb0275b5b978e4ec07fa2489cb2b67486a'
  - '0x46105f17330a8fcad72a7972a3540d3c1a961bbc34dee97a16e47a5f3c79743b'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - evidence-1
  - what
- id: bad
  call: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xE12C1Ae5D95b54cD5dB15bE5c55F55B60b78FBc5'
  - '0x00000000000000000000000000000000000000b2'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x281d2ec1447dc2687cc8d0fcd9daf4bb0275b5b978e4ec07fa2489cb2b67486a'
  - '0x46105f17330a8fcad72a7972a3540d3c1a961bbc34dee97a16e47a5f3c79743b'
  reverts: true
  says: the same signature over a different value is refused with no code at the owner
  for:
  - justification
  - what
- id: bad1271
  call: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xE12C1Ae5D95b54cD5dB15bE5c55F55B60b78FBc5'
  - '0x00000000000000000000000000000000000000b2'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x281d2ec1447dc2687cc8d0fcd9daf4bb0275b5b978e4ec07fa2489cb2b67486a'
  - '0x46105f17330a8fcad72a7972a3540d3c1a961bbc34dee97a16e47a5f3c79743b'
  reverts: true
  override:
    '0xe12c1ae5d95b54cd5db15be5c55f55b60b78fbc5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1000'
  from: '0xE12C1Ae5D95b54cD5dB15bE5c55F55B60b78FBc5'
  is: true
  override:
    '0xe12c1ae5d95b54cd5db15be5c55f55b60b78fbc5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from the holder is accepted while its account has code answering the magic value
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5'
  fn: is_killed()(bool)
  args: []
  is: true
  says: is_killed reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x12405bdd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; bad1271 still reverts; approve works; supply 0, is_killed true."
  claims: "f5de1b9aabff23c9823d50ee10b2c595e40ef131c007994487ba9531e7093e4c"
related: []
---

## What happens

The permit function accepts a valid ECDSA signature of the owner and asks no ERC-1271 contract. A holder whose account takes real code loses permit; approve by the holder still works. Total supply is 0 and no one holds a balance at the block; is_killed reads true.

## Evidence

- [permit](https://etherscan.io/address/0x12405bdd74ae0cb97723a7365bc75bb9c19aacf5#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

recover shows the signature check compares ecrecover's result with the owner. ok passes for a throwaway key's signature; bad and bad1271 are the same call with a changed value, refused with and without code answering the ERC-1271 magic value at the owner. approve and approvesrc show the holder's direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: bad1271 is refused although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
