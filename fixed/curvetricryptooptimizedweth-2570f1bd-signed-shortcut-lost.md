---
id: curvetricryptooptimizedweth-2570f1bd-signed-shortcut-lost
format: 2
title: TryLSD holders whose accounts take real code lose permit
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
  address: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
value:
  usd: 135799
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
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
  source: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  fn: totalSupply()(uint256)
  is: '33165285615148203265'
  says: the supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  fn: totalSupply()(uint256)
  at: 25400000
  is: '34052838079636499404'
  says: 'the supply was different at block 25,400,000: the token is in use'
  for:
  - what
- id: symbol
  call: '0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193'
  fn: symbol()(string)
  is: TryLSD
  says: the token's symbol is TryLSD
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == _owner (vy:1580), no ERC-1271 selector, direct approve (vy:1478) remains; supply moved, so in use; matches PQ-19."
  claims: "a7f687fb1495282ad7e5cb30d97189ce6092883ee69dcbda974e9a343c48e42e"
related: []
---

## What happens

The TryLSD pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply moved between blocks 25,400,000 and 26,438,999, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x2570f1bd5d2735314fc102eb12fc1afe9e6e7193#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before setting the allowance. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: the supply moved between blocks 25,400,000 and 26,438,999.
- Ruled out: the parent card's facts (supply, holdings) were not reused; this address's own were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
