---
id: maplepool-6a956aa2-signed-shortcut-lost
format: 2
title: MISLUSDC2 holders whose accounts take real code lose permit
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
  address: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  name: MaplePool
  code: verified
  code_url: https://etherscan.io/address/0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea#code
  copies: 3
  family: c7e1d806ba2ce24fae7dce72de58e48f
  upgradeable: 'no'
value:
  usd: 2347
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  file: MaplePool.sol
  line: 427
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  file: MaplePool.sol
  line: 450
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  file: MaplePool.sol
  line: 412
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  file: MaplePool.sol
  line: 452
  has: require(recoveredAddress_ == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  fn: totalSupply()(uint256)
  is: 29990728919102
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea'
  fn: symbol()(string)
  is: MISLUSDC2
  says: the token's symbol is MISLUSDC2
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (MaplePool.sol:450) and requires owner match (452) with no ERC-1271; direct approve (412) remains, fitting PQ-19."
  claims: "fc29064f0ce7e5eb702bdc8243032a0d4b7776713bb0a4c451cc70ff0f77c369"
related: []
---

## What happens

The MISLUSDC2 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6a956aa2d183b6b5e9d9f64b1c137098bef627ea#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MaplePool.sol, line 427) builds its digest and recovers the signer on line 450; the recovered address must equal the holder (line 452) before the allowance is set. approve (line 412) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address has its own state: symbol MISLUSDC2 and a supply that differs from the parent card's token.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() is nonzero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
