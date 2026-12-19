---
id: curvetricryptooptimizedweth-db6925ea-signed-shortcut-lost
format: 2
title: crvRSReUSDETH+ holders whose accounts take real code lose permit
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
  address: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0xdb6925ea42897ca786a045b252d95aa7370f44b4#code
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
  bytecode: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: recover
  source: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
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
  source: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: supply
  call: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  fn: totalSupply()(uint256)
  is: '116631327486675079839128'
  says: the token has this supply at the block
  for:
  - what
- id: supply-before
  call: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '517587483263421452248921'
  says: the supply at block 25,000,000 was different
  for:
  - what
- id: symbol
  call: '0xdb6925ea42897ca786a045b252d95aa7370f44b4'
  fn: symbol()(string)
  is: crvRSReUSDETH+
  says: the token's symbol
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover == _owner (vy:1580) with no ERC-1271 selector in the code, and direct approve (vy:1478) remains, matching PQ-19."
  claims: "b734c705f84a4cc9c75982269ee48559c79bdda6d4fcde20bd05d6995841573a"
related: []
---

## What happens

The crvRSReUSDETH+ token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved since block 25,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xdb6925ea42897ca786a045b252d95aa7370f44b4#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xdb6925ea42897ca786a045b252d95aa7370f44b4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before setting the allowance. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: another signed function: the only ecrecover in the source is in permit (line 1580).
- Ruled out: an unused copy: the supply read at block 25,000,000 differs from the supply at the block, so it moved.
- Ruled out: the family card's contract (0xf5f5b976...) is a different token (TricryptoUSDT); this address is its own deployment with its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
