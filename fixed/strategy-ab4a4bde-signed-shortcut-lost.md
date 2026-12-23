---
id: strategy-ab4a4bde-signed-shortcut-lost
format: 2
title: YSDAI6MJD holders whose accounts take real code lose permit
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
  address: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  name: Strategy
  code: verified
  code_url: https://etherscan.io/address/0xab4a4bde7c182e47339bb9920212851ceae0eaa1#code
  copies: 8
  family: 5e3b9f2203e0ca7977631945e7d9f68a
value:
  usd: 5197
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  file: '@yield-protocol/utils-v2/src/token/ERC20.sol'
  line: 69
  has: function approve(address spender, uint wad)
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: recover
  source: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 79
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  fn: symbol()(string)
  is: YSDAI6MJD
  says: the token's symbol is YSDAI6MJD
  for:
  - what
- id: supply
  call: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  fn: totalSupply()(uint256)
  is: '5142530142898158279071'
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  fn: totalSupply()(uint256)
  is: '5142530142898158279071'
  at: 24000000
  says: the same supply at block 24,000,000
  for:
  - what
- id: supply-mid
  call: '0xab4a4bde7c182e47339bb9920212851ceae0eaa1'
  fn: totalSupply()(uint256)
  is: '5142530142898158279071'
  at: 26000000
  says: the same supply at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (ERC20Permit.sol:77) and requires signer==owner (:79); no ERC-1271; direct approve (ERC20.sol:69) remains; supply unchanged per checks."
  claims: "ad3e78d0c7c70609113583a030222b1a738dd65d35c30f3042a88887111382c4"
related: []
---

## What happens

The YSDAI6MJD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply has not moved since block 24,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xab4a4bde7c182e47339bb9920212851ceae0eaa1#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xab4a4bde7c182e47339bb9920212851ceae0eaa1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol line 55) recovers the signer with ecrecover on line 77 and requires it to equal the holder (line 79) before setting the allowance. approve (ERC20.sol line 69) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: An ERC-1271 path for holders with real code: neither selector is in the deployed code.
- Ruled out: An unused copy: totalSupply() is nonzero here and the same at blocks 24,000,000, 26,000,000 and 26,438,999, so the token is idle but not retired.
- Ruled out: Different product from the parent card: this one's symbol is YSDAI6MJD, the parent's YSETH6MMS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
