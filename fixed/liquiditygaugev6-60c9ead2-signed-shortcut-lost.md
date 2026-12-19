---
id: liquiditygaugev6-60c9ead2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve instead of a signed permit before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7ec035e229AAcE3de82c177D229dAfD032083AB8'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '99999999999'
  - 27
  - '0x8ac7c3b282b0dc0ae39191a94fb46148455b3b3dffb751bf1e6b04a74eb68876'
  - '0x2f0ffa1b1751316e5b1f2fa17153998d22ac73f92a9de71f1e2573e69c680aa6'
  is: true
  says: a valid owner signature is accepted
  for:
  - justification
  - what
- id: approveok
  call: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0x7ec035e229AAcE3de82c177D229dAfD032083AB8'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: stubrev
  call: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '99999999999'
  - 27
  - '0x8ac7c3b282b0dc0ae39191a94fb46148455b3b3dffb751bf1e6b04a74eb68876'
  - '0x2f0ffa1b1751316e5b1f2fa17153998d22ac73f92a9de71f1e2573e69c680aa6'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'owner with code answering the ERC-1271 magic value: permit with another key''s signature reverts'
  for:
  - what
- id: plainrev
  call: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '99999999999'
  - 27
  - '0x8ac7c3b282b0dc0ae39191a94fb46148455b3b3dffb751bf1e6b04a74eb68876'
  - '0x2f0ffa1b1751316e5b1f2fa17153998d22ac73f92a9de71f1e2573e69c680aa6'
  reverts: true
  says: 'same call, owner without code: reverts'
  for:
  - what
- id: supply
  call: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2'
  fn: is_killed()(bool)
  args: []
  is: false
  says: killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x60c9ead2, the row's refuter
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
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stubrev and plainrev differ only in owner code and both revert; approve works; supply 0 and is_killed false were read."
  claims: "77483d868f88e966f3a1672cb68373994136f30a0400121742f55972e964fe05"
related: []
---

## What happens

Permit approves a spender when ecrecover gives the owner. An owner with code answering the ERC-1271 magic value is not asked: the permit reverts with or without that code. Approve from the holder works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x60c9ead2021bca9ffcf2c5a439c77ed1ac9301c2#code) requires the recovered signer to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the recovered address is compared with the owner argument. permitok shows a valid owner signature is accepted; stubrev and plainrev differ only in code at the owner and both revert; approveok shows the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: stubrev reverts although the owner's code returns the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
