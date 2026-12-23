---
id: curvetricryptooptimizedweth-dae4135d-signed-shortcut-lost
format: 2
title: 3PROS holders whose accounts take real code lose permit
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
  address: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0xdae4135dac6c62937728d145f8048b2bab2ce55c#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 24135
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply-early
  call: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 3687540668054689875300
  says: supply at block 25,000,000
  for:
  - what
- id: supply
  call: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  fn: totalSupply()(uint256)
  is: 1091148133203382632350
  says: 'supply at the pinned block differs: the token is in use'
  for:
  - what
- id: symbol
  call: '0xdae4135dac6c62937728d145f8048b2bab2ce55c'
  fn: symbol()(string)
  is: 3PROS
  says: the token's symbol is 3PROS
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover(digest,v,r,s)==_owner (line 1580), no ERC-1271 path, direct approve (line 1478) remains; supply changed so token is in use."
  claims: "a5a0c17da8afe204d4ec7dfae472e4d344a0dd3ca536c156910c53e8333d6fbd"
related: []
---

## What happens

The 3PROS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved after block 25,000,000, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0xdae4135dac6c62937728d145f8048b2bab2ce55c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdae4135dac6c62937728d145f8048b2bab2ce55c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in this code.
- Ruled out: another signed function: only permit calls ecrecover in the source (grep of the source).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
