---
id: curvetricryptooptimizedweth-e72b04e5-signed-shortcut-lost
format: 2
title: JPYTXJPPND holders whose accounts take real code lose permit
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
  address: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0xe72b04e5612a874ce098bc2e57d3272f7ddf820d#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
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
  bytecode: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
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
  source: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  fn: totalSupply()(uint256)
  is: '137582214220645374323972'
  says: the token has this supply at the block
  for:
  - what
- id: supply-early
  call: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  fn: totalSupply()(uint256)
  is: '137582214220645374323972'
  at: 25000000
  says: the same supply at block 25,000,000
  for:
  - what
- id: symbol
  call: '0xe72b04e5612a874ce098bc2e57d3272f7ddf820d'
  fn: symbol()(string)
  is: JPYTXJPPND
  says: the token's symbol is JPYTXJPPND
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
  note: "tools/verify_card.py, another model, from --prepare: permit (.vy:1580) requires ecrecover == _owner with no ERC-1271; direct approve (line 1478) does the same act, which PQ-19 describes."
  claims: "b515c30ba04473767caa619e5f02a5aaaf9c00a1e3e89884008b80f8de100c62"
related: []
---

## What happens

The JPYTXJPPND token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply has not moved since block 25,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xe72b04e5612a874ce098bc2e57d3272f7ddf820d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe72b04e5612a874ce098bc2e57d3272f7ddf820d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an idle copy: totalSupply() is nonzero here, though unchanged between blocks 25,000,000 and 26,438,999; a call count was not read, so use is not shown beyond the supply.
- Ruled out: a parent card's figures (supply, value) were not reused: this address has its own name, symbol and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
