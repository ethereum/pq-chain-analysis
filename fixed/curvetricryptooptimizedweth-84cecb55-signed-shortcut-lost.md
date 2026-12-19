---
id: curvetricryptooptimizedweth-84cecb55-signed-shortcut-lost
format: 2
title: QOMOCAW holders whose accounts take real code lose permit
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
  address: '0x84cecb5525c6b1c20070e742da870062e84da178'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x84cecb5525c6b1c20070e742da870062e84da178#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x84cecb5525c6b1c20070e742da870062e84da178'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x84cecb5525c6b1c20070e742da870062e84da178'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x84cecb5525c6b1c20070e742da870062e84da178'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x84cecb5525c6b1c20070e742da870062e84da178'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x84cecb5525c6b1c20070e742da870062e84da178'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x84cecb5525c6b1c20070e742da870062e84da178'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x84cecb5525c6b1c20070e742da870062e84da178'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: def approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x84cecb5525c6b1c20070e742da870062e84da178'
  fn: totalSupply()(uint256)
  is: '247948230360684592665751889613'
  says: the supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0x84cecb5525c6b1c20070e742da870062e84da178'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '246665004447819144329970092434'
  says: the supply was different at block 26,000,000
  for:
  - what
- id: symbol
  call: '0x84cecb5525c6b1c20070e742da870062e84da178'
  fn: symbol()(string)
  is: QOMOCAW
  says: the token's symbol is QOMOCAW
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover == _owner (vy:1580) with no ERC-1271 selector; direct approve (vy:1478) remains, matching PQ-19; supply changed so in use."
  claims: "2d0ee1f24f0126651fa117cc996d7a26acd239e6a26e8c494841046a289d4722"
related: []
---

## What happens

The QOMOCAW token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its supply changed since block 26,000,000, so it is in use. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x84cecb5525c6b1c20070e742da870062e84da178#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x84cecb5525c6b1c20070e742da870062e84da178#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before setting the allowance. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the code
- Ruled out: another signed function: ecrecover appears once, in permit (line 1580)
- Ruled out: an unused copy: totalSupply differs between blocks 26,000,000 and 26,438,999

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
