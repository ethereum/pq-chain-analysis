---
id: tct-2d3009ed-signed-shortcut-lost
format: 2
title: TCT holders whose accounts take real code lose permit and signed delegation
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
  address: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  name: TCT
  code: verified
  code_url: https://etherscan.io/address/0x2d3009ed2b618e660b1632e8820e9b179003d189#code
  copies: 1
  upgradeable: 'no'
  admin: '0x18a7a6c49d53d881d4316c4e4932b4c44ab9f646'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 4123
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 4140
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 426
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 4141
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 5163
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 5174
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 5181
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  file: TCT.sol
  line: 5155
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  fn: totalSupply()(uint256)
  is: 20000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x2d3009ed2b618e660b1632e8820e9b179003d189'
  fn: symbol()(string)
  is: TCT
  says: the token's symbol is TCT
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
reviews: []
related: []
---

## What happens

The TCT token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2d3009ed2b618e660b1632e8820e9b179003d189#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x2d3009ed2b618e660b1632e8820e9b179003d189#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x2d3009ed2b618e660b1632e8820e9b179003d189#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (TCT.sol, line 4123) builds its digest and recovers the signer on line 4140; the recovered address must equal the holder (line 4141) before the allowance is set. approve (TCT.sol, line 426) sets the caller's own allowance. delegateBySig (TCT.sol, line 5163) recovers the signer on line 5174 and delegates that signer's votes on line 5181. delegate (TCT.sol, line 5155) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 20,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
