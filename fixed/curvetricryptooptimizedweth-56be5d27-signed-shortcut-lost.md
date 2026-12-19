---
id: curvetricryptooptimizedweth-56be5d27-signed-shortcut-lost
format: 2
title: JPYETHTXJP holders whose accounts take real code lose permit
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
  address: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x56be5d27878bf847189f5a6a29ed1350177c7420#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 1453
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  fn: totalSupply()(uint256)
  is: '513276132764425452317'
  says: the token has a supply at the block
  for:
  - what
- id: supply-old
  call: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  fn: totalSupply()(uint256)
  at: 24000000
  is: '4841498211334360198844'
  says: the supply was different at block 24,000,000
  for:
  - what
- id: symbol
  call: '0x56be5d27878bf847189f5a6a29ed1350177c7420'
  fn: symbol()(string)
  is: JPYETHTXJP
  says: the token's symbol is JPYETHTXJP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only via ecrecover == _owner (CurveTricryptoOptimizedWETH.vy:1580), no ERC-1271 selector, direct approve at line 1478; supply moved, so in use; no other card."
  claims: "58dcb241160822aee8fba09fb6bdfd8ff68399d93915561ef56aafe3c5b474ae"
related: []
---

## What happens

The JPYETHTXJP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply moved between blocks 24,000,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0x56be5d27878bf847189f5a6a29ed1350177c7420#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x56be5d27878bf847189f5a6a29ed1350177c7420#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() moved between blocks 24,000,000 and 26,438,999 at this address.
- Ruled out: same product as the parent card: no; this deployment's name and supply differ, only the source lines match.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
