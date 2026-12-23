---
id: curvetricryptooptimizedweth-c2fcdd48-signed-shortcut-lost
format: 2
title: RZR+frxETH/crvUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3#code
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
  bytecode: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: def permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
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
  source: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: def approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: name
  call: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  fn: name()(string)
  is: RZR+frxETH/crvUSD
  says: the token's name
  for:
  - what
- id: supply
  call: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  fn: totalSupply()(uint256)
  is: '196439942593220354994'
  says: the token has a supply at the block
  for:
  - what
- id: supply-early
  call: '0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3'
  fn: totalSupply()(uint256)
  is: '196439942593220354994'
  at: 26000000
  says: the same supply at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (line 1580), no ERC-1271 selector in the code, and direct approve (line 1478) remains: PQ-19 as defined."
  claims: "c45d0baa9c2c9051e09bbbc775c76cdd42e1d6adb84fa21764e7b34e5d04ae7b"
related: []
---

## What happens

The RZR+frxETH/crvUSD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply has not moved since block 26,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xc2fcdd48209dd383b1f2ac120b84b2a75ee18bd3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before setting the allowance. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a different deployment from the parent card: this address has a different code hash from the parent card (immutables differ) but the same permit and approve source lines, and its own name and supply, so it is its own token.
- Ruled out: an unused copy: the supply is non-zero here, though it has not moved since block 26,000,000; no owner or balance holder was read, so whose money is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
