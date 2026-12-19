---
id: well-ccf89879-signed-shortcut-lost
format: 2
title: BEAN:LINK Well LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccf898799c92a7e9ebe2950cbae21c2d683f53b9'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0xccf898799c92a7e9ebe2950cbae21c2d683f53b9#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: delegate
  bytecode: '0xccf898799c92a7e9ebe2950cbae21c2d683f53b9'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the code delegate-calls Well implementation 0xba510e11
  for:
  - action
  - name
  - what
- id: name
  call: '0xccf898799c92a7e9ebe2950cbae21c2d683f53b9'
  fn: name()(string)
  is: BEAN:LINK Constant Product 2 Well
  says: the Well's own name at this address
  for:
  - what
- id: supply
  call: '0xccf898799c92a7e9ebe2950cbae21c2d683f53b9'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP supply at this address is zero at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well
  says: Well is declared here and inherits the permit token
  for:
  - what
- id: recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSA
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: approve
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the implementation
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the implementation
  for:
  - evidence-1
  - what
- id: well-contract
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well is ERC20PermitUpgradeable
  says: the implementation is Well, an ERC20 with permit
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ccf89879, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:LINK Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks (delegate-call to Well, own name, zero supply, OZ permit ECDSA recover==owner, direct approve, no ERC-1271); PQ-19 migration-notice at INFORMATIONAL with liveness impact follows the rules."
  claims: "2829b60231d916cb9e2c4c886ebf24b499e26e8a092b34fc2d357c774bbc4a61"
related: []
---

## What happens

This Well runs Basin's Well code by delegate call with its own state; its LP supply at the block is zero. Its LP token lets a holder approve by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address's code delegate-calls Well implementation 0xba510e11 for every call, so its state (name, supply, allowances) is its own. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable: permit recovers the signer with ECDSA and requires it to equal the owner (lines 71-72) before setting the allowance. approve (ERC20Upgradeable.sol lines 141-143) sets the caller's allowance directly. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused address: name() answers BEAN:LINK Constant Product 2 Well here; its LP supply at the block is zero, which the card states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
