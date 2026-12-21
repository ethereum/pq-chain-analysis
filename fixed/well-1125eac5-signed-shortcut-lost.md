---
id: well-1125eac5-signed-shortcut-lost
format: 2
title: BEAN:WBTC Well LP holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for holders whose accounts take real code; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1125eac5f713503e2b7cb2299027960ce1aa5d42'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x1125eac5f713503e2b7cb2299027960ce1aa5d42#code
  copies: 1
value:
  usd: 6
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x1125eac5f713503e2b7cb2299027960ce1aa5d42'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b
  for:
  - name
  - what
- id: name
  call: '0x1125eac5f713503e2b7cb2299027960ce1aa5d42'
  fn: name()(string)
  args: []
  is: BEAN:WBTC Constant Product 2 Well
  says: the Well's own name
  for:
  - what
- id: supply
  call: '0x1125eac5f713503e2b7cb2299027960ce1aa5d42'
  fn: totalSupply()(uint256)
  args: []
  is: '475289787795'
  says: the Well's LP supply at the block
  for:
  - notes
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well
  says: Well is the implementation's contract
  for:
  - name
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: signer == owner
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1125eac5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:WBTC Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 475289787795). The LP token''s
    permit accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real
    code loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter
    agrees; the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run on the node back the delegate call, the name and supply, permit's ECDSA signer == owner check with no ERC-1271 path, and direct approve. PQ-19 migration-notice INFORMATIONAL with impact liveness and an approve-first action follow the rules."
  claims: "154f0c9eed6887b8e2593b2827fb1f49c00f9953017d0ed8b3ec9122b184a122"
related: []
---

## What happens

This BEAN:WBTC Well runs the Basin Well code by delegate call, and its LP token accepts permit signed with ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets a holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address's runtime code delegate-calls Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable, whose permit (lines 71-72) recovers the signer with ECDSA and requires signer == owner, with no ERC-1271 fallback. approve (ERC20Upgradeable lines 141-143) sets the same allowance by a direct call. Its LP supply at the block is 475,289,787,795.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 71-72).
- Ruled out: a fixed gas to the recovery: OpenZeppelin ECDSA uses a plain ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
