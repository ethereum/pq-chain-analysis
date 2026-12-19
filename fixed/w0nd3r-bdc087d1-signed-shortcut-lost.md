---
id: w0nd3r-bdc087d1-signed-shortcut-lost
format: 2
title: W0ND3R holders whose accounts take real code lose signed vote delegation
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
  address: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  name: W0ND3R
  code: verified
  code_url: https://etherscan.io/address/0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb91b08535c179f525ca658c98136ba94985e0279'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-body
  source: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  file: W0ND3R.sol
  line: 494
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  file: W0ND3R.sol
  line: 497
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  file: W0ND3R.sol
  line: 501
  has: _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  file: W0ND3R.sol
  line: 481
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd'
  fn: symbol()(string)
  is: W0ND3R
  says: the token's symbol is W0ND3R
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: delegateBySig recovers with ecrecover only (W0ND3R.sol:497) and sets the signer's delegate (501); delegate (481) does the same act for msg.sender; no 1271 selector."
  claims: "8475beee0b2edcd8f8b32ee7d4d52ce452a2103238ec80ec632bd8935d470ef5"
related: []
---

## What happens

The W0ND3R token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xbdc087d1237cbfbba2c792ebcfa149c8b7978acd#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (W0ND3R.sol, line 494) recovers the signer on line 497 and delegates that signer's votes on line 501. delegate (W0ND3R.sol, line 481) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
