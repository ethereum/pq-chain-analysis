---
id: governanceexecutor-ceaab5a5-rotate-signer-before-migrating
format: 2
title: Wormhole governance executor stops if guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and only guardians can change the verifier.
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
action: Keep guardian accounts on ECDSA keys; the executor's verifier can change only through a guardian-signed governance message.
evidence_level: source
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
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
  says: only the executor itself can upgrade it
  for:
  - action
  - upgradeable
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
---

## What happens

This executor runs OpenGov calls only after the Wormhole core verifies a guardian-signed message. Relayers submit those signatures, so a guardian with real code cannot vouch and execution stops. Only the executor can upgrade itself, through the same guardian-signed path.

## Evidence

- [GovernanceExecutor](https://etherscan.io/address/0xef47b42d2872c440232bd3e9224b224793f964f2#code) executes only after the Wormhole core verifies a guardian message.
- [Only the executor itself](https://etherscan.io/address/0xef47b42d2872c440232bd3e9224b224793f964f2#code) can upgrade it, through that same guardian-signed path.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

execute verifies a VAA with the Wormhole core, checks the governance emitter and runs the encoded calls. _authorizeUpgrade is onlySelf, so a new implementation also requires a guardian-signed OpenGov message. There is no independent owner or function that can replace the verifier. Under EIP-8151 a guardian with real code stops counting, so execution stops.

### Checks

- execute: parseAndVerifyVM at src/governance/GovernanceExecutor.sol line 143; _authorizeUpgrade is onlySelf at line 410.
- wormhole() at block 26,660,000: 0x98f3c9e6e3face36baad05fe09d375ef1464288b.
- No independent owner: the executor upgrades only through its own guardian-verified path.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
