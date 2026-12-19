---
id: curvetricryptooptimizedweth-4ebdf703-signed-shortcut-lost
format: 2
title: crvUSDETHCRV holders whose accounts take real code lose permit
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
  address: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 1909985
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: def approve(
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: recover
  source: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  fn: totalSupply()(uint256)
  is: '73554892697603457267909'
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-earlier
  call: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '81535063075744111501473'
  says: the supply was different at block 26,000,000, so it moved
  for:
  - what
- id: symbol
  call: '0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14'
  fn: symbol()(string)
  is: crvUSDETHCRV
  says: the token's symbol is crvUSDETHCRV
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover == _owner (vy:1580), no isValidSignature, direct approve (vy:1478) remains; fits PQ-19."
  claims: "c3d3fc27d818b127562e1b45f2c723ea809f65a016bf80d90af4231f241da8fc"
related: []
---

## What happens

The crvUSDETHCRV token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved since block 26,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4ebdf703948ddcea3b11f675b4d1fba9d2414a14#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before setting the allowance. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in this deployment's code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: unused copy: the supply here changed between block 26,000,000 and the pinned block.
- Ruled out: same code hash as the parent card's address: not so (immutables differ); selectors and source lines were read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
