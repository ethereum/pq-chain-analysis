---
id: btoken-8b3ff556-signed-shortcut-lost
format: 2
title: bDPI holders whose accounts take real code lose permit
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
  address: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  name: BToken
  code: verified
  code_url: https://etherscan.io/address/0x8b3ff556739b19a66077d01dfc5d131ecaac3596#code
  copies: 36
  family: 4a2076832f41ff9f754cb7ee738c801f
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
  bytecode: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  file: draft-ERC20Permit.sol
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  file: draft-ERC20Permit.sol
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  file: ERC20.sol
  line: 130
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  fn: symbol()(string)
  is: bDPI
  says: the token's symbol is bDPI
  for:
  - what
- id: supply
  call: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  fn: totalSupply()(uint256)
  is: 41404247078274299779
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-25m
  call: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 41404247078274299779
  says: the same supply at block 25,000,000
  for:
  - what
- id: supply-23m
  call: '0x8b3ff556739b19a66077d01dfc5d131ecaac3596'
  fn: totalSupply()(uint256)
  at: 23000000
  is: 41404247078274299779
  says: the same supply at block 23,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (draft-ERC20Permit.sol:55-56), no ERC-1271 selector; direct approve (ERC20.sol:130) remains, matching PQ-19."
  claims: "9681cae6dcb3249a7e9332c90c59e1e8fafa05c0c85196ef93393746c25078fe"
related: []
---

## What happens

The bDPI token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply has not changed since block 23,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x8b3ff556739b19a66077d01dfc5d131ecaac3596#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8b3ff556739b19a66077d01dfc5d131ecaac3596#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 40-57) builds its EIP-712 digest, recovers the signer on line 55 with the ECDSA library and requires it to equal the owner (line 56) before the allowance is set. approve (ERC20.sol, line 130) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the deployed code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() is non-zero at this address, though it has not changed since block 23,000,000; no call count was read.
- Ruled out: a proxy or upgrade path: this address is not a proxy and has no admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
