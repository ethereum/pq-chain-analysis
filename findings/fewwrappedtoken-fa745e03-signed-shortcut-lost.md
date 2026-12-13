---
id: fewwrappedtoken-fa745e03-signed-shortcut-lost
format: 2
title: fwAMZNon holders whose accounts take real code lose permit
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
  address: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xfa745e037d0924a7e527cf76848af4a18fb01bd1#code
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
  bytecode: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  fn: totalSupply()(uint256)
  is: '7023444464436099261227'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xfa745e037d0924a7e527cf76848af4a18fb01bd1'
  fn: symbol()(string)
  is: fwAMZNon
  says: the token's symbol is fwAMZNon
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (FewWrappedToken.sol:124-125), no ERC-1271 selector, direct approve at line 97 remains; supply is nonzero."
  claims: "a46977ad6a1b465dca888c616a155c3a556300ef5903ca34a1940d7b36db70dd"
related: []
---

## What happens

The fwAMZNon token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfa745e037d0924a7e527cf76848af4a18fb01bd1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfa745e037d0924a7e527cf76848af4a18fb01bd1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is present, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address runs the same code as its parent card's contract (code hash 0xbe63f68c...acf5); its own token is fwAMZNon.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() is nonzero at this address.
- Ruled out: another signed function: only permit recovers a signature (lines 115-127).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
