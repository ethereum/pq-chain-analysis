---
id: curvetricryptooptimizedweth-86bf09ac-signed-shortcut-lost
format: 2
title: crvUSDETHSILO holders whose accounts take real code lose permit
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
  address: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x86bf09acb47ab31686be413d614e9ded3666a1d3#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 4363
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: def approve(
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: name
  call: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  fn: name()(string)
  is: TriSILO
  says: the token is named TriSILO
  for:
  - what
- id: supply
  call: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  fn: totalSupply()(uint256)
  is: '3433537464200012196970'
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-before
  call: '0x86bf09acb47ab31686be413d614e9ded3666a1d3'
  fn: totalSupply()(uint256)
  at: 26338999
  is: '3433537464200012196970'
  says: the supply was the same 100,000 blocks earlier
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA == _owner (CurveTricryptoOptimizedWETH.vy:1580), no 1271 selector in code, direct approve at line 1478 survives: PQ-19 fits."
  claims: "e8e3cd313cd7739fbada43d8fb155ffd0c68d8db2aa2f31db8bdffd43e31165f"
related: []
---

## What happens

The TriSILO token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply did not change in the last 100,000 blocks.

## Evidence

- [permit](https://etherscan.io/address/0x86bf09acb47ab31686be413d614e9ded3666a1d3#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x86bf09acb47ab31686be413d614e9ded3666a1d3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: the parent card's facts (symbol, supply, value) were not reused: this deployment is named TriSILO with its own supply; its code hash differs from the parent's.
- Ruled out: an idle copy: supply was 3,786,399,565,348,218,982,242 at block 20,000,000 and is 3,433,537,464,200,012,196,970 now, so it has moved; it did not change in the last 100,000 blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
