---
id: liquiditygaugev6-270100d0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x270100d0d9d26e16f458cc4f71224490ebc8f234#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the account before moving it to real code, instead of signing
  a permit.
evidence_level: source
checks:
- id: cname
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source's title line names the contract
  for:
  - name
- id: permithead
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - what
- id: permitall
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 579
  has: ecrecover(
  says: the whole permit body recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permitcmp
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - what
- id: permitact
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit sets the owner's allowance
  for:
  - what
- id: permitdoc
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 547
  has: Supports smart contract wallets which implement ERC1271
  says: the docstring mentions ERC-1271
  for:
  - notes
- id: no1271
  selector: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: approvehead
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: approve is the direct function
  for:
  - action
  - what
- id: approveact
  source: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance
  for:
  - action
  - justification
  - what
- id: approvecall
  call: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000bEEF'
  is: 'true'
  says: a direct approve call from an account returns true
  for:
  - notes
- id: supply
  call: '0x270100d0d9d26e16f458cc4f71224490ebc8f234'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x270100d0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:534-579) asserts ecrecover == _owner (573) then sets allowance (575); approve (514,527) does the same; every sentence has its own check, no1271 shows selector absent."
  claims: "addd7f76423c8242d9f4613d7cf4e5da545bce3cd1e9d045a4c3b81a6a8adf34"
related: []
---

## What happens

The permit function recovers the signer with ecrecover and requires it to equal the owner, then sets the owner's allowance. The holder's direct approve call sets the allowance too. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x270100d0d9d26e16f458cc4f71224490ebc8f234#code) recovers with ecrecover and compares the result with the owner.

## Reviewer notes

### Mechanism

permitall shows the whole permit body recovers with ecrecover; permitcmp is the comparison with the owner; permitact sets the allowance; no1271 shows the selector 1626ba7e absent from the runtime; approveact is the direct allowance line and approvecall shows a holder's direct call returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: permitdoc is the docstring line that mentions it; permitall covers the whole body and holds no isValidSignature call; no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
