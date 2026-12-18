---
id: fewwrappedtoken-e8e1f503-signed-shortcut-lost
format: 2
title: fwUNI holders whose accounts take real code lose permit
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
  address: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 2776571
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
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
  source: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: match
  source: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  fn: totalSupply()(uint256)
  is: 10369477388224993957705456
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a'
  fn: symbol()(string)
  is: fwUNI
  says: the token's symbol is fwUNI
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (FewWrappedToken.sol:124-125), no ERC-1271; direct approve (line 97) remains: PQ-19 fits."
  claims: "b24c07847c259200e8fe4a25e2f29fbf0932be0dac8ed208c6de6cb2629023af"
related: []
---

## What happens

The fwUNI token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xe8e1f50392bd61d0f8f48e8e7af51d3b8a52090a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) recovers the signer on line 124 and requires it to equal the holder (line 125) before setting the allowance. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is read at this address at the block.
- Ruled out: the parent card's token (fwSOL) has its own supply; this one is fwUNI with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
