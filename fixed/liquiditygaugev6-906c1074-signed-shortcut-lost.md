---
id: liquiditygaugev6-906c1074-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders can still approve directly; only the signed permit path is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: ecr
  source: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: ok
  call: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '18446744073709551615'
  - 28
  - '0x941ea14b24fc681329ec8ade4d0426f9efa1da424bd974f58052ba84ec7d8e8c'
  - '0x69f8cb46e37262dd94329ab5d59f7e912d3460c126748347d7cb5b997514a3ea'
  says: a valid permit signature from a key is accepted by permit
  is: 'true'
  for:
  - what
- id: bad
  call: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - '1001'
  - '18446744073709551615'
  - 28
  - '0x941ea14b24fc681329ec8ade4d0426f9efa1da424bd974f58052ba84ec7d8e8c'
  - '0x69f8cb46e37262dd94329ab5d59f7e912d3460c126748347d7cb5b997514a3ea'
  says: the same signature with a different value is refused
  reverts: true
  for:
  - what
- id: badstub
  call: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - '1001'
  - '18446744073709551615'
  - 28
  - '0x941ea14b24fc681329ec8ade4d0426f9efa1da424bd974f58052ba84ec7d8e8c'
  - '0x69f8cb46e37262dd94329ab5d59f7e912d3460c126748347d7cb5b997514a3ea'
  says: the same bad-signature call is still refused when the owner's account holds code that answers the ERC-1271
    magic value
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: direct
  call: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 'true'
  says: the holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8'
  fn: is_killed()(bool)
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
- who: r-0x906c1074, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); bad and badstub revert, direct approve works, supply 0 and is_killed false read at the block."
  claims: "e8f6de8811e489bafbc2812e72682a831b34f7433555edadea4fb1785b51293f"
related: []
---

## What happens

Permit accepts a signature only when ecrecover returns the owner; a bad signature reverts even if the owner's account holds code that answers ERC-1271. An owner can still approve by a direct call. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x906c1074d83d5f3f4b729c7a006ac6fb8ce9eac8#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecr: permit requires ecrecover to equal the owner. ok, bad, badstub: a valid signature passes; a bad one reverts with or without ERC-1271-answering code at the owner. direct: approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: badstub: an ERC-1271 answer from the owner's account changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
