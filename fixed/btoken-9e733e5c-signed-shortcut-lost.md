---
id: btoken-9e733e5c-signed-shortcut-lost
format: 2
title: bUNI holders whose accounts take real code lose permit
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
  address: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  name: BToken
  code: verified
  code_url: https://etherscan.io/address/0x9e733e5ce6406399ce072d427069a66f706b4374#code
  copies: 36
  family: 4a2076832f41ff9f754cb7ee738c801f
  upgradeable: 'no'
value:
  usd: 4840
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-fn
  selector: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: permit-body
  source: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  file: BToken.sol
  line: 1460
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  file: BToken.sol
  line: 1475
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  file: BToken.sol
  line: 1476
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  file: BToken.sol
  line: 1203
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  fn: symbol()(string)
  is: bUNI
  says: the token's symbol is bUNI
  for:
  - what
- id: supply
  call: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  fn: totalSupply()(uint256)
  is: 937353214420657380056
  says: supply at the pinned block
  for:
  - what
- id: supply-mid
  call: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 940900683269925589715
  says: supply at block 26,000,000 differs
  for:
  - what
- id: supply-early
  call: '0x9e733e5ce6406399ce072d427069a66f706b4374'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 941951509058699600929
  says: supply at block 25,000,000 differs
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
  note: "tools/verify_card.py, another model, from --prepare: permit (BToken.sol:1475-1476) recovers with ECDSA and requires signer == owner, no ERC-1271 path; approve (line 1203) is the direct twin; supply moved, so in use."
  claims: "ee7f6d576b1870d63e422305e2b0cd4e0e3cd8f6f8d38320e5a06265d6040f5b"
related: []
---

## What happens

The bUNI token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply moved between blocks 25,000,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0x9e733e5ce6406399ce072d427069a66f706b4374#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x9e733e5ce6406399ce072d427069a66f706b4374#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BToken.sol, line 1460) builds its digest and recovers the signer on line 1475; the recovered address must equal the holder (line 1476) before the allowance is set. approve (line 1203) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() differs at blocks 25,000,000, 26,000,000 and 26,438,999.
- Ruled out: another signed function: the only recovery in the source is the ECDSA library call in permit (line 1475).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
