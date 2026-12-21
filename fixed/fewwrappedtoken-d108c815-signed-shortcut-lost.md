---
id: fewwrappedtoken-d108c815-signed-shortcut-lost
format: 2
title: fwSKY holders whose accounts take real code lose permit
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
  address: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xd108c815d0d093cf54a9e24632a362e7b7ebe064#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 85910
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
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
  source: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  fn: totalSupply()(uint256)
  is: '20617154657338953722201155'
  says: 'the token has a supply at the pinned block: it is in use here'
  for:
  - what
- id: supply-early
  call: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '21638690330980681723082791'
  says: the supply was different at block 26,000,000, so it has moved
  for:
  - what
- id: symbol
  call: '0xd108c815d0d093cf54a9e24632a362e7b7ebe064'
  fn: symbol()(string)
  is: fwSKY
  says: the token's symbol is fwSKY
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (FewWrappedToken.sol:124-125), no ERC-1271 selector, and direct approve (line 97) stays open: fits PQ-19."
  claims: "4ea1ace7174d9925f23e44f08c12929acd6e4e26b9281a223141a806bd43601b"
related: []
---

## What happens

The fwSKY token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd108c815d0d093cf54a9e24632a362e7b7ebe064#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd108c815d0d093cf54a9e24632a362e7b7ebe064#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address has its own state: symbol fwSKY, supply read here (it differs from the parent's fwSOL).

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address at blocks 26,000,000 and 26,438,999 and differs between them.
- Ruled out: the same product as the parent card: the parent is fwSOL, this is fwSKY.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
