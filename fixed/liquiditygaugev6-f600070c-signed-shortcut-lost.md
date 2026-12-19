---
id: liquiditygaugev6-f600070c-signed-shortcut-lost
format: 2
title: sdCRVlp-f-gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf600070c779600000c00006b99db8ea9ad70004a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf600070c779600000c00006b99db8ea9ad70004a#code
  copies: 2
  family: cd9236bd9d9dee7321bb3f4380accbc2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf600070c779600000c00006b99db8ea9ad70004a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf600070c779600000c00006b99db8ea9ad70004a'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xf600070c779600000c00006b99db8ea9ad70004a'
  file: LiquidityGaugeV6.vy
  line: 518
  has: def permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xf600070c779600000c00006b99db8ea9ad70004a'
  file: LiquidityGaugeV6.vy
  line: 557
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer and requires the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf600070c779600000c00006b99db8ea9ad70004a'
  file: LiquidityGaugeV6.vy
  line: 512
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf600070c779600000c00006b99db8ea9ad70004a'
  fn: totalSupply()(uint256)
  is: '0'
  says: gauge supply 0 at the block
  for:
  - notes
- id: symbol
  call: '0xf600070c779600000c00006b99db8ea9ad70004a'
  fn: symbol()(string)
  is: sdCRVlp-f-gauge
  says: symbol sdCRVlp-f-gauge
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-f600070c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidityGaugeV6 sdCRVlp-f-gauge, used at its own address: permit (LiquidityGaugeV6.vy 518) asserts
    ecrecover(digest, _v, _r, _s) == _owner (557); approve (499) sets allowance[msg.sender][_spender] (512), so
    a holder whose account takes real code loses only permit. No ERC-1271 selector in the runtime code. symbol()
    is sdCRVlp-f-gauge and totalSupply is 0 at block 26438999; not a proxy. INFORMATIONAL PQ-19 notice, not LOW.
    Draft written by the reader from the verified source; the refuter agreed with no objection, and the card check
    accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy 518) asserts ecrecover == _owner at 557; approve (499) sets allowance[msg.sender] at 512; no ERC-1271 selector; symbol sdCRVlp-f-gauge"
  claims: "76e990e82c31ca7e8b1a1f8e79cf6b5ffa48ebdea693923a60da7fe0b838e5b4"
related: []
---

## What happens

The sdCRVlp-f-gauge gauge token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf600070c779600000c00006b99db8ea9ad70004a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf600070c779600000c00006b99db8ea9ad70004a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 518) builds its digest and asserts that ecrecover(digest, _v, _r, _s) equals _owner on line 557 before the allowance is set. approve (line 499) sets allowance[msg.sender][_spender] on line 512. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: another signed function: permit holds the only ecrecover in the source.
- Ruled out: a proxy: no DELEGATECALL and no upgrade selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
