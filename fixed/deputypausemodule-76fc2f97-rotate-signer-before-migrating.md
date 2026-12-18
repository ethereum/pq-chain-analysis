---
id: deputypausemodule-76fc2f97-rotate-signer-before-migrating
format: 2
title: OP Stack deputy pause key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the deputy moves its own account to real code; the Foundation Safe can install a new
  deputy first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  name: DeputyPauseModule
  code: verified
  code_url: https://etherscan.io/address/0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the Foundation Safe install a new deputy with setDeputy before the deputy's account moves to real code.
evidence_level: source
checks:
- id: pause
  source: '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  file: src/safe/DeputyPauseModule.sol
  has: if (ECDSA.recover(digest, _signature) != deputy) {
  says: the pause message must recover to the stored deputy
  line: 158
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  file: src/safe/DeputyPauseModule.sol
  has: GUARDIAN_SAFE.execTransactionFromModuleReturnData(
  says: the module has the Guardian Safe call SuperchainConfig.pause
  lines:
  - 171
  - 173
  for:
  - what
- id: setdep
  source: '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  file: src/safe/DeputyPauseModule.sol
  has: if (msg.sender != address(FOUNDATION_SAFE)) {
  says: only the Foundation Safe can replace the deputy
  lines:
  - 139
  - 146
  for:
  - action
  - evidence-1
  - justification
- id: deputy
  call: '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  fn: deputy()(address)
  is: '0x2fa150379bf32b6d79eeb4ff9bd280e76049a87c'
  says: the stored deputy
  for:
  - what
- id: depcode
  code: '0x2fa150379bf32b6d79eeb4ff9bd280e76049a87c'
  is: empty
  says: the deputy has no code
  for:
  - what
- id: enabled
  call: '0x09f7150d8c019bef34450d6920f6b3608cefdaf2'
  fn: isModuleEnabled(address)(bool)
  is: true
  says: the module is enabled on the Guardian Safe
  args:
  - '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  for:
  - what
- id: guardian
  call: '0x95703e0982140d16f8eba6d158fccede42f04a4c'
  fn: guardian()(address)
  is: '0x09f7150d8c019bef34450d6920f6b3608cefdaf2'
  says: the SuperchainConfig guardian is the Guardian Safe
  for:
  - what
- id: fsafe
  call: '0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754'
  fn: foundationSafe()(address)
  is: '0x847b5c174615b1b7fdf770882256e2d3e95b9d92'
  says: the Foundation Safe
  for:
  - action
  - justification
- id: fthr
  call: '0x847b5c174615b1b7fdf770882256e2d3e95b9d92'
  fn: getThreshold()(uint256)
  is: 5
  says: the Foundation Safe needs five owners
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76fc2f97, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OP Stack deputy pause key must be replaced before its account moves to real code. Anyone can pause
    the Superchain through the Guardian Safe with a message the stored deputy key signs with ECDSA. If the deputy''s
    account takes real code, its signature stops recovering and this fast pause stops; an EIP-7702 delegation keeps
    working. Have the Foundation Safe install a new deputy with setDeputy before the deputy''s account moves to
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Anyone can pause the Superchain through the Guardian Safe with a message the stored deputy key signs with ECDSA. If the deputy's account takes real code, its signature stops recovering and this fast pause stops; an EIP-7702 delegation keeps working.

## Evidence

- [pause](https://etherscan.io/address/0x76fc2f971fb355d0453cf9f64d3f9e4f640e1754#code) needs an ECDSA signature by the stored deputy; only the Foundation Safe can replace it.

## Reviewer notes

### Mechanism

pause (DeputyPauseModule.sol, lines 155-187) recovers an EIP-712 pause message with ECDSA.recover and requires the stored deputy, then has the Guardian Safe call SuperchainConfig.pause through execTransactionFromModuleReturnData. The module is enabled on the Guardian Safe, which is the SuperchainConfig guardian. setDeputy (lines 139-147) is callable only by the Foundation Safe (threshold 5) and stores a new deputy whose own ECDSA signature _setDeputy checks (line 195).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a deputy with code: pause and _setDeputy use ECDSA.recover only (lines 158, 195).
- Ruled out: a dead deputy: the deputy 0x2fa1...a87c has no code and has never sent a transaction; it only signs messages, so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
