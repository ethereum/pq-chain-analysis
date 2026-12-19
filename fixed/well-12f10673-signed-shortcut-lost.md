---
id: well-12f10673-signed-shortcut-lost
format: 2
title: BEAN:BNB Well LP holders moving to real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for holders whose accounts take real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12f1067311fe7e357112c779ee3a63a4e4da7558'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x12f1067311fe7e357112c779ee3a63a4e4da7558#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve by a direct call instead of permit once your account holds real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x12f1067311fe7e357112c779ee3a63a4e4da7558'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x12f1067311fe7e357112c779ee3a63a4e4da7558'
  fn: name()(string)
  is: BEAN:BNB Constant Product 2 Well
  says: the address's own LP token name
  for:
  - what
- id: supply
  call: '0x12f1067311fe7e357112c779ee3a63a4e4da7558'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP supply is zero at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits ERC20PermitUpgradeable
  for:
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover
  says: permit recovers with ECDSA and requires the signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve(
  says: approve sets an allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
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
- who: r-12f10673, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:BNB Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ECDSA and requires signer == owner with no ERC-1271 path, while approve stays open by a direct call: PQ-19, migration-notice, INFORMATIONAL, liveness, all backed by passing checks at the block."
  claims: "3a3b1b4e7f335bfabece4d8b8d6696728b537386c929248b7fc6598b7532a051"
related: []
---

## What happens

This Basin Well clone has its own LP token, with zero supply at the block. Its permit takes only the holder's ECDSA signature, so it fails once the holder's account takes real code; an EIP-7702 delegation keeps working. The holder can still approve by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets the holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address is a 352-byte clone that delegate-calls Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own storage. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable; permit (lines 71-72) recovers the signer with ECDSA.recover and requires signer == owner, with no ERC-1271 path. ERC20Upgradeable.approve (lines 141-143) sets the same allowance by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none at lines 71-72.
- Ruled out: a dormant-for-good path: approve stays open, and the LP supply is zero at the block, so no holder is affected today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
