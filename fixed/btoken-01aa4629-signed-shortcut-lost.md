---
id: btoken-01aa4629-signed-shortcut-lost
format: 2
title: bWBTC holders whose accounts take real code lose permit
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
  address: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  name: BToken
  code: verified
  code_url: https://etherscan.io/address/0x01aa4629b756b1222cb5541da0255b4f473f3a11#code
  copies: 36
  family: 4a2076832f41ff9f754cb7ee738c801f
  upgradeable: 'no'
value:
  usd: 1302
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  file: BToken.sol
  line: 1460
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  file: BToken.sol
  line: 1475
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  file: BToken.sol
  line: 1203
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  file: BToken.sol
  line: 1476
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  fn: totalSupply()(uint256)
  is: 2549006
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-then
  call: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 2532771
  says: the supply was different at block 25,000,000, so the token moved since
  for:
  - what
- id: symbol
  call: '0x01aa4629b756b1222cb5541da0255b4f473f3a11'
  fn: symbol()(string)
  is: bWBTC
  says: the token's symbol is bWBTC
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
  note: "tools/verify_card.py, another model, from --prepare: permit (BToken.sol:1475-1476) recovers via ECDSA and requires signer==owner, no ERC-1271; direct approve (line 1203) stays, matching PQ-19."
  claims: "a93b35957f51cebbd248fc1f81b04c0f0d1ec6fe83701ca2d12021b6c22ab05c"
related: []
---

## What happens

The bWBTC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x01aa4629b756b1222cb5541da0255b4f473f3a11#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x01aa4629b756b1222cb5541da0255b4f473f3a11#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BToken.sol, line 1460) recovers the signer on line 1475 and requires it to equal the holder (line 1476) before setting the allowance. approve (line 1203) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() moved from 2,532,771 (block 25,000,000) to 2,549,006 at the pinned block.
- Ruled out: the parent card is bUSDT; this address is bWBTC (name 'B Wrapped BTC'), a different deployment of the same code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
