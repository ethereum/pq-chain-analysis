---
id: fewwrappedtoken-e29a3abb-signed-shortcut-lost
format: 2
title: fwMETAon holders whose accounts take real code lose permit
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
  address: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xe29a3abb9bd051d7c2b8266531afd3e464f0671f#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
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
  bytecode: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  fn: totalSupply()(uint256)
  is: 3103667645868755013201
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-then
  call: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 3060926287470413660831
  says: the supply was different at block 25,000,000, so the token is in use
  for:
  - what
- id: symbol
  call: '0xe29a3abb9bd051d7c2b8266531afd3e464f0671f'
  fn: symbol()(string)
  is: fwMETAon
  says: the token's symbol is fwMETAon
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires it equal the holder (FewWrappedToken.sol:124-125), no ERC-1271 path; direct approve (line 97) survives, matching PQ-19."
  claims: "213390255eec90e2ac775d029d20cf38fcfce5f1a2c3faec392d56b966080c6d"
related: []
---

## What happens

The fwMETAon token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe29a3abb9bd051d7c2b8266531afd3e464f0671f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe29a3abb9bd051d7c2b8266531afd3e464f0671f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address runs the same code as the parent card's contract (same runtime code hash) but is its own token: its name is Few Wrapped Meta Platforms (Ondo Tokenized), symbol fwMETAon.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() differs between block 25,000,000 and the pinned block, so the token moved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
