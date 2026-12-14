---
id: liquiditygaugev6-5eb6716c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5eb6716c1622a2756cfbb292cbb1d36d5f304741#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call from the account instead of a permit signature before moving
  the account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit signature is accepted only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a holder approves a spender by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 99999999999
  - 27
  - '0xa0b5bccd7439fb80fdaef158840701e90b97e96caddf8262343c1d113f39ff79'
  - '0x5723c7cd6a4d5f02be59e49fa71955ed92c1c2d2bb682e1f94ba88781f2f4516'
  is: true
  says: a valid signature of the owner is accepted
  for:
  - what
- id: wrong
  call: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 6
  - 99999999999
  - 27
  - '0xa0b5bccd7439fb80fdaef158840701e90b97e96caddf8262343c1d113f39ff79'
  - '0x5723c7cd6a4d5f02be59e49fa71955ed92c1c2d2bb682e1f94ba88781f2f4516'
  reverts: true
  says: the same signature for another value is refused
  for:
  - notes
- id: stubwrong
  call: '0x5eb6716c1622a2756cfbb292cbb1d36d5f304741'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 6
  - 99999999999
  - 27
  - '0xa0b5bccd7439fb80fdaef158840701e90b97e96caddf8262343c1d113f39ff79'
  - '0x5723c7cd6a4d5f02be59e49fa71955ed92c1c2d2bb682e1f94ba88781f2f4516'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with code at the owner that answers the ERC-1271 magic value, the same wrong-signature call is still refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5eb6716c, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573); stubwrong shows no ERC-1271 branch; approve works; totalSupply 0 and is_killed false read."
  claims: "a10944874d3a36d03b9b6b10ac27281f752480963df9eca660d933e2916ef689"
related: []
---

## What happens

The permit function sets an allowance when the ECDSA signature recovers to the owner; no other signature check is made. A holder whose account takes real code can no longer sign a permit; direct approve still works. The path is dormant: total supply is 0, the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x5eb6716c1622a2756cfbb292cbb1d36d5f304741#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecrec: the permit function compares the ecrecover result with the owner and has no other signature check. valid: a signature of a throwaway owner is accepted. stubwrong: with ERC-1271-answering code at the owner, a signature for other values still reverts, the same as without it (wrong). approve: the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: stubwrong reverts the same as wrong, so the owner is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
