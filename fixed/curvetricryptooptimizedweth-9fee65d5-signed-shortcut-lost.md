---
id: curvetricryptooptimizedweth-9fee65d5-signed-shortcut-lost
format: 2
title: BobrCRV holders whose accounts take real code lose permit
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
  address: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 1680
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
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
  source: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  fn: totalSupply()(uint256)
  is: '445364733507638496274'
  says: the supply at the pinned block
  for:
  - what
- id: supply-before
  call: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '295924556075053621963'
  says: the supply at block 26,000,000 was lower, so tokens were minted since
  for:
  - what
- id: symbol
  call: '0x9fee65d5a627e73212989c8bbedc5fa5cae3821f'
  fn: symbol()(string)
  is: BobrCRV
  says: the token's symbol is BobrCRV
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == _owner (vy:1580) with no ERC-1271; approve (vy:1478) is a direct call; supply moved, so the token is in use."
  claims: "036263fc1b75cfe0c30ef21c634691e9310014a5e38014eccb1772b20fc3686e"
related: []
---

## What happens

The BobrCRV token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Its supply moved in the months before the block, so it is in use. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() differs between block 26,000,000 and the pinned block, so tokens moved here.
- Ruled out: this is a different token from the parent card's (symbol BobrCRV, its own supply); only the code is the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
