---
id: liquiditygaugev6-89b4affc-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for an owner whose account takes real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89b4affcd53503ce52090d868310212436d693f3'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x89b4affcd53503ce52090d868310212436d693f3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before moving the account to real code.
evidence_level: onchain
checks:
- id: name
  source: '0x89b4affcd53503ce52090d868310212436d693f3'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract
  for:
  - name
- id: permitsrc
  source: '0x89b4affcd53503ce52090d868310212436d693f3'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x89b4affcd53503ce52090d868310212436d693f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4000000000'
  - '28'
  - '0xa3aadd945c0925681f7cfd9c288fc1f81473739d46d03884297d0dbd6d172915'
  - '0x1661c55181ecd5ebf066a1400eb17dafc8b7eecab28a3280ad75bae2d6238293'
  is: true
  says: a signature by the owner's key is accepted
  for:
  - justification
  - what
- id: nocodebad
  call: '0x89b4affcd53503ce52090d868310212436d693f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4000000000'
  - '27'
  - '0xa3aadd945c0925681f7cfd9c288fc1f81473739d46d03884297d0dbd6d172915'
  - '0x1661c55181ecd5ebf066a1400eb17dafc8b7eecab28a3280ad75bae2d6238293'
  reverts: true
  says: a wrong signature is refused for an owner with no code
  for:
  - what
- id: stubbad
  call: '0x89b4affcd53503ce52090d868310212436d693f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4000000000'
  - '27'
  - '0xa3aadd945c0925681f7cfd9c288fc1f81473739d46d03884297d0dbd6d172915'
  - '0x1661c55181ecd5ebf066a1400eb17dafc8b7eecab28a3280ad75bae2d6238293'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same wrong signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x89b4affcd53503ce52090d868310212436d693f3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x89b4affcd53503ce52090d868310212436d693f3'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x89b4affcd53503ce52090d868310212436d693f3'
  fn: is_killed()(bool)
  args: []
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x89b4affc, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stubbad/nocodebad both revert, valid and approve succeed, supply 0 and is_killed true were read."
  claims: "f9ed790b33892ce8d6b7be8c57b8bce4c6f80cb3f16fe8629624b8b26c9d2f69"
related: []
---

## What happens

The permit function recovers the signature and requires the result to equal the owner. An owner whose account takes real code loses it; approve from the holder still works. Total supply is 0 and the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x89b4affcd53503ce52090d868310212436d693f3#code) asserts that the recovered address equals the owner.

## Reviewer notes

### Mechanism

permitsrc shows the recovery compared with the owner. valid: a signature by a throwaway key is accepted. stubbad and nocodebad differ only in code at the owner (an account answering the ERC-1271 magic value) and both revert, so the owner is not asked. approve: the holder's direct call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: stubbad reverts with a bad signature although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
