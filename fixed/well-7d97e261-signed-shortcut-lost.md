---
id: well-7d97e261-signed-shortcut-lost
format: 2
title: This Basin Well's LP permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost when a holder's account takes real code; a direct approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d97e26190b23423cde4366c5e65cb3972d7e1c9'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x7d97e26190b23423cde4366c5e65cb3972d7e1c9#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to use approve instead of a signed permit.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x7d97e26190b23423cde4366c5e65cb3972d7e1c9'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x7d97e26190b23423cde4366c5e65cb3972d7e1c9'
  fn: name()(string)
  is: BEAN:stkAAVE Constant Product 2 Well
  says: the clone's own name
  for:
  - what
- id: supply
  call: '0x7d97e26190b23423cde4366c5e65cb3972d7e1c9'
  fn: totalSupply()(uint256)
  is: '0'
  says: the clone's LP supply is 0 at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the upgradeable ERC20 permit
  for:
  - what
- id: recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover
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
  has: function approve(
  says: approve sets an allowance by a direct call from the holder
  for:
  - action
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
- who: r-7d97e261, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:stkAAVE Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run on the node back every claim: the clone delegate-calls Well, whose OZ permit uses ECDSA.recover with no ERC-1271 path, and approve stays open by a direct call. PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "a4a452f81c2161caf7dc74270c0f8bf2dd09241c688000260bd5abf9bc7e4352"
related: []
---

## What happens

This Basin Well (BEAN:stkAAVE Constant Product 2 Well) runs the shared Well code, whose LP token accepts a permit signed with ECDSA by the holder. A holder whose account takes real code can no longer permit; approve still works, an EIP-7702 delegation keeps working. Its LP supply is 0 at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The clone's code delegate-calls Well implementation 0xba510e11 with its own state. Well inherits ERC20PermitUpgradeable; permit (lines 71-72) recovers the signer with ECDSA.recover and reverts unless it equals owner. Under EIP-8151 recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable lines 141-143) sets the allowance from msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit calls ECDSA.recover only (lines 71-72).
- Ruled out: totalSupply is 0 at the block; the card does not claim any holder or value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
