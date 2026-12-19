---
id: curvetricryptooptimizedweth-7f86bf17-signed-shortcut-lost
format: 2
title: crvUSDCWBTCWETH holders whose accounts take real code lose permit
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
  address: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x7f86bf177dd4f3494b841a37e810a34dd56c829b#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 4356864
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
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
  source: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: def approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  fn: totalSupply()(uint256)
  is: '2867414557961250952465'
  says: the token has a supply at the block
  for:
  - what
- id: supply-before
  call: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  fn: totalSupply()(uint256)
  at: 25800000
  is: '2576112794905515982937'
  says: the supply was different at block 25,800,000
  for:
  - what
- id: symbol
  call: '0x7f86bf177dd4f3494b841a37e810a34dd56c829b'
  fn: symbol()(string)
  is: crvUSDCWBTCWETH
  says: the token's symbol is crvUSDCWBTCWETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer with ecrecover (.vy:1580) with no isValidSignature selector, and direct approve (.vy:1478) remains, which fits PQ-19."
  claims: "9c7c30d8d7c24a5f16a6d81dfccd7f259be4c6dc9ffd39e851b013504c80ea12"
related: []
---

## What happens

The crvUSDCWBTCWETH token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its supply moved in the months before the block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7f86bf177dd4f3494b841a37e810a34dd56c829b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7f86bf177dd4f3494b841a37e810a34dd56c829b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) builds its digest and recovers the signer on line 1580; the recovered address must equal the holder before the allowance is set. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() differs between block 25,800,000 and the pinned block, so the token moves here.
- Ruled out: this is its own deployment: name TricryptoUSDC, symbol crvUSDCWBTCWETH, supply differs from the parent card's token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
