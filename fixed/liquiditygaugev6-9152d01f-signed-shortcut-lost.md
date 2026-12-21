---
id: liquiditygaugev6-9152d01f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit path; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9152d01fe42dd30fed619226bfbc5b0924be5150#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve instead of permit before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: apprsrc
  source: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller
  for:
  - action
  - justification
- id: good
  call: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2d7F714dE3bF88f802606970Dd5bD800637d7B62'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0x90e84cd82ce0efb03943503c0758418d9d9fc869f4d5393008cfd69a0b5c493d'
  - '0x38c4923f2450b4304f7c9cd8d9bb2f765f522fb36caef9f077d90844dfde6d2b'
  says: a valid signature of a throwaway key is accepted
  is: 'true'
  for:
  - justification
  - what
- id: bad
  call: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2d7F714dE3bF88f802606970Dd5bD800637d7B62'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '18446744073709551615'
  - '28'
  - '0x90e84cd82ce0efb03943503c0758418d9d9fc869f4d5393008cfd69a0b5c493d'
  - '0x38c4923f2450b4304f7c9cd8d9bb2f765f522fb36caef9f077d90844dfde6d2b'
  says: the same call with another v reverts
  reverts: true
  for:
  - justification
  - what
- id: badstub
  call: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2d7F714dE3bF88f802606970Dd5bD800637d7B62'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '18446744073709551615'
  - '28'
  - '0x90e84cd82ce0efb03943503c0758418d9d9fc869f4d5393008cfd69a0b5c493d'
  - '0x38c4923f2450b4304f7c9cd8d9bb2f765f522fb36caef9f077d90844dfde6d2b'
  says: the bad call still reverts when the owner's address holds code that returns the ERC-1271 magic value
  override:
    '0x2d7f714de3bf88f802606970dd5bd800637d7b62':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - justification
  - what
- id: appr
  call: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x2d7F714dE3bF88f802606970Dd5bD800637d7B62'
  override:
    '0x2d7f714de3bf88f802606970dd5bd800637d7b62':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve succeeds from an address that holds code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x9152d01fe42dd30fed619226bfbc5b0924be5150'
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
- who: r-0x9152d01f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); good/bad/badstub and approve from a code-holding address (appr) back every sentence."
  claims: "818c0848efa4f785c7937ace27f5f878630668678542704253a068b9cfed30ab"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner; a bad signature reverts even when the owner's address holds code that answers ERC-1271. Total supply reads 0 and the killed flag reads false. approve works from an address that holds code.

## Evidence

- [permit](https://etherscan.io/address/0x9152d01fe42dd30fed619226bfbc5b0924be5150#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecr shows permit compares ecrecover's result with the owner. good shows a valid signature of a throwaway key is accepted; bad shows the same call with another v reverts; badstub shows the same bad call reverts when the owner's address holds code that returns the ERC-1271 magic value. appr shows approve succeeds from an address that holds code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: badstub: an ERC-1271 answer from the owner's code does not make a bad signature pass.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
