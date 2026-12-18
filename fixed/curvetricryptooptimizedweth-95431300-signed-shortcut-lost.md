---
id: curvetricryptooptimizedweth-95431300-signed-shortcut-lost
format: 2
title: triSDT holders whose accounts take real code lose permit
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
  address: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x954313005c56b555bdc41b84d6c63b69049d7847#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 345
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x954313005c56b555bdc41b84d6c63b69049d7847'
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
  source: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  fn: totalSupply()(uint256)
  is: '64327432430276015352'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: supply-early
  call: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '64327432430276015352'
  says: the supply was the same at block 26,000,000
  for:
  - what
- id: symbol
  call: '0x954313005c56b555bdc41b84d6c63b69049d7847'
  fn: symbol()(string)
  is: triSDT
  says: the token's symbol is triSDT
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == _owner (CurveTricryptoOptimizedWETH.vy:1580), no isValidSignature selector in code, and direct approve (line 1478) remains: PQ-19."
  claims: "bad93cb74ad74cfdbd66ccea04cafe5531c797ec70074f01b43b683b68394727"
related: []
---

## What happens

The triSDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply has not moved since block 26,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x954313005c56b555bdc41b84d6c63b69049d7847#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x954313005c56b555bdc41b84d6c63b69049d7847#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the bytecode here.
- Ruled out: an unused copy: the supply is 64,327,432,430,276,015,352 base units at the block, so the token is in use; it has not moved since block 26,000,000 and was 65,763,008,162,073,216,215 at block 25,000,000.
- Ruled out: the parent card's facts (supply, symbol, value) were not reused: this deployment is another pool (symbol triSDT).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
