---
id: governanceexecutor-ceaab5a5-rotate-signer-before-migrating
format: 2
title: Hydration's executor stops taking OpenGov actions if guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Anyone submits guardian-signed OpenGov actions, so guardians with code cannot vouch; the committee's own route stays.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xceaab5a5af21141a501ff5b561b6cc3d4c55ef83'
  name: GovernanceExecutor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xceaab5a5af21141a501ff5b561b6cc3d4c55ef83#code
  proxy_of: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Move the executor to a new verifier through OpenGov or the Technical Committee before any guardian's account takes real code.
evidence_level: source
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the Technical Committee (vetoer 0xd557aeaf, checks tc-queue and vetoer) queues any action, an upgrade to a new verifier included, behind a plain caller check with no guardian signature; the path costs a 30-day delay (TECHNICAL_COMMITTEE_DELAY, check tc-delay), so a guardian migration only delays a change and nothing is lost for good (lead''s ruling on #3951)'
related: []
checks:
- id: verify
  source: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  file: src/governance/GovernanceExecutor.sol
  line: 143
  has: (IWormhole.VM memory vm, bool valid,) = $.wormhole.parseAndVerifyVM(vaa);
  says: the executor acts only after the Wormhole core verifies a guardian message
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  file: src/governance/GovernanceExecutor.sol
  line: 410
  has: function _authorizeUpgrade(address) internal view override onlySelf {}
  says: only a call from the executor itself, a matured action, can upgrade it
  for:
  - action
  - upgradeable
  - evidence-2
- id: core
  call: '0xceaab5a5af21141a501ff5b561b6cc3d4c55ef83'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the executor verifies with Wormhole core
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
- id: hydration
  source: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  file: src/governance/GovernanceExecutor.sol
  line: 12
  has: destination executor for Hydration OpenGov
  says: the executor carries Hydration OpenGov's actions
  for:
  - what
- id: queue-open
  source: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  file: src/governance/GovernanceExecutor.sol
  line: 141
  has: function queue(bytes calldata vaa) external nonReentrant returns (bytes32 actionId_) {
  says: anyone may submit a guardian-signed OpenGov action; queue has no caller check
  for:
  - what
  - justification
- id: tc-queue
  source: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  file: src/governance/GovernanceExecutor.sol
  lines:
  - 191
  - 193
  has: if (msg.sender != $.vetoer) revert NotVetoer(msg.sender);
  says: the Technical Committee queues its own actions with no guardian signature, behind a plain caller check
  for:
  - what
  - justification
  - evidence-2
  - action
- id: tc-delay
  source: '0xef47b42d2872c440232bd3e9224b224793f964f2'
  file: src/governance/GovernanceExecutor.sol
  line: 23
  has: uint48 public constant TECHNICAL_COMMITTEE_DELAY = 30 days;
  says: a committee action can execute 30 days after it is queued
  for:
  - evidence-2
  - notes
- id: vetoer
  call: '0xceaab5a5af21141a501ff5b561b6cc3d4c55ef83'
  fn: vetoer()(address)
  is: '0xd557aeaf1e0cb3d226bff3b7a10c2cda9da081e7'
  says: the Technical Committee account that may queue its own actions
  for:
  - evidence-2
  - notes
---

## What happens

This executor runs Hydration OpenGov's actions on Ethereum once the Wormhole core verifies a guardian-signed message, which anyone may submit. A guardian with real code cannot vouch there, so OpenGov's route stops. The Technical Committee can still queue actions, an upgrade included, after 30 days.

## Evidence

- [queue](https://etherscan.io/address/0xef47b42d2872c440232bd3e9224b224793f964f2#code) takes any caller's guardian-signed OpenGov message once the Wormhole core verifies it.
- [The Technical Committee](https://etherscan.io/address/0xef47b42d2872c440232bd3e9224b224793f964f2#code) queues its own actions without guardians, executable after 30 days; an upgrade is such an action.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

queue (line 141, no caller check) verifies a VAA with the Wormhole core, requires Hydration's dispatcher as emitter and records a pending action; execute runs it after the veto period. queueTechnicalCommitteeAction (lines 191-193) lets the vetoer, the Technical Committee, queue actions with no guardian signature; they execute after TECHNICAL_COMMITTEE_DELAY (30 days, line 23) unless OpenGov vetoes them. _authorizeUpgrade is onlySelf (line 410), so either route's matured action can upgrade the executor and with it the verifier. Under EIP-8151 a guardian with real code stops counting, so OpenGov's route stops; the committee's stays.

### Checks

- Hydration OpenGov executor (line 12); wormhole() is the Wormhole core at block 26,660,000; vetoer() read at the block.
- Ruled out: "only guardians can change the verifier": the committee's route needs no guardian.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: corrected on task #3951: the executor is Hydration's, not Wormhole's, and its Technical Committee queues actions without guardians.
- 2026-12-20: moved to fixed/ on task #3951 by the lead's ruling: the Technical Committee's own route keeps the verifier replaceable.
