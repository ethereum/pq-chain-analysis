---
id: test-f1dddcfc-signed-shortcut-lost
format: 2
title: TTT holders whose accounts take real code lose permit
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
  address: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  name: Test
  code: verified
  code_url: https://etherscan.io/address/0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0619748412eb5566685a6b663c3d9f9ea91ff5b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  file: contracts/test.sol
  line: 210
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  file: contracts/test.sol
  line: 223
  has: address _signer = ecrecover(_hash, _v, _r, _s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  file: contracts/test.sol
  line: 197
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  file: contracts/test.sol
  line: 224
  has: if (_signer != _owner) revert InvalidSignature();
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9'
  fn: symbol()(string)
  is: TTT
  says: the token's symbol is TTT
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

The TTT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf1dddcfcc999608c6fc4ca34e3ad5ca20d4226a9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/test.sol, line 210) builds its digest and recovers the signer on line 223; the recovered address must equal the holder (line 224) before the allowance is set. approve (contracts/test.sol, line 197) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
