---
id: liquiditygaugev6-5822cfc6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for an owner with real code; the direct approval stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5822cfc6e03d2e0ca107f40690163996c9deaaa9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct call before moving the account to real code; permits will stop for it.
evidence_level: onchain
checks:
- id: supply
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: ecr
  source: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signed approval requires the recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitdef
  source: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed approval is a function named permit
  for:
  - evidence-1
- id: approvedef
  source: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: the direct approval is a function named approve
  for:
  - action
- id: approveset
  source: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - what
- id: valid
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1827B751EFbA6DA9b4e8FB1e6e9B01c8124E4836'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '1099511627776'
  - '27'
  - '0x9c0106ab04bc9443143a819d51d705f2597228356f87a3c5f0eb72c31da55347'
  - '0x19cabcf1ced80219fbaa8f9ac8065e663b70abfd2df5bd2ec840a1df5dc881d1'
  says: a permit with a valid signature of a throwaway key succeeds
  is: 'true'
  for:
  - what
- id: validcode
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1827B751EFbA6DA9b4e8FB1e6e9B01c8124E4836'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '1099511627776'
  - '27'
  - '0x9c0106ab04bc9443143a819d51d705f2597228356f87a3c5f0eb72c31da55347'
  - '0x19cabcf1ced80219fbaa8f9ac8065e663b70abfd2df5bd2ec840a1df5dc881d1'
  says: the same valid permit succeeds with ERC-1271-answering code at the owner today
  override:
    '0x1827b751efba6da9b4e8fb1e6e9b01c8124e4836':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  for:
  - notes
- id: junk
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1827B751EFbA6DA9b4e8FB1e6e9B01c8124E4836'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '1099511627776'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  says: a permit with a junk signature reverts when the owner has no code
  reverts: true
  for:
  - notes
- id: junkcode
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1827B751EFbA6DA9b4e8FB1e6e9B01c8124E4836'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '1099511627776'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  says: the same junk permit still reverts when the owner has code that answers the ERC-1271 magic value, so the
    code is never asked
  override:
    '0x1827b751efba6da9b4e8fb1e6e9b01c8124e4836':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - justification
  - what
- id: direct
  call: '0x5822cfc6e03d2e0ca107f40690163996c9deaaa9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1827B751EFbA6DA9b4e8FB1e6e9B01c8124E4836'
  is: 'true'
  says: the throwaway key approves a spender by a direct call
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5822cfc6, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); junkcode reverts with 1271 code at owner; direct approve succeeds; killed false, supply 0, valid permit succeeds"
  claims: "663ed5d534a109eaf2f3cdcb0df845250166219621f30d376a6fd47f7f068803"
related: []
---

## What happens

A permit sets an allowance only if the signature recovers to the owner, and a recovered account with real code is never asked through ERC-1271. The owner can still approve by a direct call. Total supply is 0 and no one holds a balance; the killed flag reads false; a valid permit succeeds.

## Evidence

- [permit](https://etherscan.io/address/0x5822cfc6e03d2e0ca107f40690163996c9deaaa9#code) requires the ECDSA-recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the signed approval compares the recovered address with the owner; valid and validcode show it succeeds today; junk and junkcode show owner code answering the magic value does not change a bad signature's result; direct and approveset show the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch in the signed approval: junkcode reverts with code that answers the magic value at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
