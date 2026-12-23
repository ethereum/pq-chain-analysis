---
id: well-53a6e075-signed-shortcut-lost
format: 2
title: BEAN:OHM Well LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53a6e07539740d18017efe592ba1d6a0d8a6a73a'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x53a6e07539740d18017efe592ba1d6a0d8a6a73a#code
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
  bytecode: '0x53a6e07539740d18017efe592ba1d6a0d8a6a73a'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: this address delegate-calls the Well implementation
  for:
  - name
  - what
- id: name
  call: '0x53a6e07539740d18017efe592ba1d6a0d8a6a73a'
  fn: name()(string)
  is: BEAN:OHM Constant Product 2 Well
  says: this address's own name
  for:
  - what
- id: supply
  call: '0x53a6e07539740d18017efe592ba1d6a0d8a6a73a'
  fn: totalSupply()(uint256)
  is: '0'
  says: this Well's LP supply is zero at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit token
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
- id: approve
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
  says: the implementation holds no ERC-1271 selector
  for:
  - evidence-1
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
- who: r-53a6e075, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:OHM Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: the clone delegate-calls the Well implementation, permit compares the ECDSA recovery to the owner with no ERC-1271 path, and approve stays open. PQ-19 migration-notice, INFORMATIONAL, with liveness impact, follows the rules, and the 7702 sentence matches the rules' reading of EIP-8151."
  claims: "80a3c3adc9cd28b56c7d245fc8df562d403ab633d82161401d6c7b242335fdad"
related: []
---

## What happens

This BEAN:OHM Basin Well runs the shared Well code, whose LP token takes an ECDSA-signed permit or a direct approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its LP supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 352-byte clone that delegate-calls Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state. permit (ERC20PermitUpgradeable.sol, lines 71-72) recovers the signer with ECDSA and requires it to equal the owner; approve (ERC20Upgradeable.sol, lines 141-143) sets the caller's allowance directly. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permits fail; it can still call approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code holds no isValidSignature selector 0x1626ba7e.
- Ruled out: an unused address: name() answers at this address; its LP totalSupply() is 0 at the block, filed anyway as the owner asks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
