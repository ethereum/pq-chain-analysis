---
id: well-5997111c-signed-shortcut-lost
format: 2
title: USDC:FRAX Well LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit trusts an ECDSA signature by the holder; a holder with real code can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5997111cbbaa0f4c613ae678ba4803e764140266'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x5997111cbbaa0f4c613ae678ba4803e764140266#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x5997111cbbaa0f4c613ae678ba4803e764140266'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: this address delegate-calls the Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x5997111cbbaa0f4c613ae678ba4803e764140266'
  fn: name()(string)
  is: USDC:FRAX Constant Product 2 Well
  says: its own name
  for:
  - what
- id: supply
  call: '0x5997111cbbaa0f4c613ae678ba4803e764140266'
  fn: totalSupply()(uint256)
  is: '0'
  says: it has no LP tokens outstanding at the block
  for:
  - what
- id: wellcode
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit token
  for:
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover
  says: permit recovers the signer with ECDSA and requires it to be the owner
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
  says: approve sets an allowance by direct call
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
- who: r-5997111c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (USDC:FRAX Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the clone delegate-calls Well, whose OZ permit accepts only an ECDSA signature by the owner with no ERC-1271 path, while approve by direct call stays open; that is PQ-19, a migration notice, INFORMATIONAL with liveness impact, as the rules say."
  claims: "cd0e2a6881ef92f2df4ac1eacbc50142bd856518adaa165166f07c1c43d8b414"
related: []
---

## What happens

This Basin Well, USDC:FRAX Constant Product 2 Well, runs the shared Well code and lets LP token holders approve spending by an ECDSA-signed permit. A holder whose account takes real code can no longer permit; approve by direct call still works. It has no LP supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner.

## Reviewer notes

### Mechanism

The address is a clone whose code delegate-calls Well implementation 0xba510e11 with its own state. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable, whose permit (lines 71-72) recovers the signer with ECDSA and reverts unless it equals the owner; there is no ERC-1271 path. approve (ERC20Upgradeable lines 141-143) sets the allowance for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 71-72).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses staticcall with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
