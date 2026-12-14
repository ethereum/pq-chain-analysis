---
id: automationtaskmanager-940f62f7-operator-bls-bn254
format: 2
title: "Automation task manager records task answers on BN254 quorums quantum can forge"
status: confirmed
severity: LOW
justification: "Forged operator keys change only this contract's task records; nothing moves on them here."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x940f62f75cbbbd723d37c9171dc681dfba653b49"
  name: "AutomationTaskManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, in a new deployment."
evidence_level: source
checks:
- id: call
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 143
  has: checkSignatures(message, quorumNumbers, taskCreatedBlock, nonSignerStakesAndSignature);
  says: respondToTask checks the aggregate BLS signature
  for:
  - what
  - evidence-1
  - action
- id: gate
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 116
  has: onlyAggregator
  says: only the aggregator may respond
  for:
  - what
- id: record
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 158
  has: allTaskResponses[taskResponse.referenceTaskIndex] = keccak256(
  says: it stores the response hash
  for:
  - what
  - evidence-1
- id: square
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 198
  has: uint actualSquaredOutput = numberToBeSquared * numberToBeSquared;
  says: the challenge checks a squared number
  for:
  - evidence-2
  - justification
- id: sm
  call: '0x18343aa10e3d2f3a861e5649627324aead987adf'
  fn: automationTaskManager()(address)
  is: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  says: the Automation service manager 0x18343aa1, registered with the AVSDirectory, names this task manager
  for:
  - notes
- id: sm-slot
  storage: '0x18343aa10e3d2f3a861e5649627324aead987adf'
  slot: '0x97'
  is: '0x000000000000000000000000940f62f75cbbbd723d37c9171dc681dfba653b49'
  says: the service manager stores this address itself as its task manager, not a proxy of it
  for:
  - notes
- id: no-slash
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 233
  has: //                 ).serviceManager().freezeOperator(operatorAddress);
  says: a successful challenge freezes no operator; the call is commented out
  for:
  - justification
  - notes
- id: agg-set
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 82
  has: aggregator = _aggregator;
  says: the aggregator is set in initialize
  for:
  - what
  - notes
- id: no-aggregator
  call: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  fn: aggregator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no aggregator is set, so no response can be recorded
  for:
  - what
  - evidence-3
  - notes
- id: no-task
  call: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  fn: latestTaskNum()(uint32)
  is: 0
  says: no task was ever created here
  for:
  - what
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2645f-2401-722b-a029-592ec40ef8ff, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: respondToTask checks checkSignatures (line 143) and stores the hash (158); aggregator() is zero and latestTaskNum() 0 at the block, so the path is dormant as stated"
  claims: "799d00a7eb8a0ac2a07ef20ab4f9f3301f29e977411d127f3471186871902f7c"
related: []
---

## What happens

This task manager, from EigenLayer's number-squaring example AVS, records a task response its aggregator submits with the operators' aggregate BLS signature on BN254. Forged operator keys and the aggregator's key would record any response. Here no aggregator is set and no task was ever created.

## Evidence

- [respondToTask](https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#code) calls checkSignatures and stores the response hash.
- Its [challenge](https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#code) compares a squared number, as in EigenLayer's template AVS, and freezes no operator.
- Its [aggregator](https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#readContract) is the zero address, and its task counter reads 0.

## Reviewer notes

### Mechanism

respondToTask (AutomationTaskManager.sol line 110, onlyAggregator) checks the aggregate signature (line 143) and stores the response hash (line 158); raiseAndResolveChallenge (line 171) lets anyone challenge a wrong square, and only marks the task challenged: the call that would freeze operators is commented out (line 233). Nothing in this contract moves value on a record. This is EigenLayer's incredible-squaring template; the service manager 0x18343aa1 stores this address itself as its task manager (slot 0x97).

### Checks

- Path state: dormant. At block 26,590,000 aggregator() is the zero address, so respondToTask (onlyAggregator) cannot run, and latestTaskNum() is 0: no task was ever created. The aggregator and the task generator are set only in initialize (line 82).
- The address in use: deployed in block 20,194,338 by 0x70d3060a, which set it in the service manager in block 20,194,625 (XATU storage writes, blocks 20,194,000 to 20,196,999). No storage write in those blocks, nor in the blocks of the deployer's 45 later transactions (to block 25,649,711), holds this address elsewhere, and no proxy the deployer created (its ProxyAdmin 0x5989934d's proxies included) points to it at block 26,590,000. XATU shows no call into it in blocks 20,194,000 to 20,195,999. The service manager was last used at block 20,194,675.
- Rating: LOW. Forged keys change only task records, and nothing moves on them.
- eth_getCode at block 26,590,000: 23,455 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x940f62f75cbbbd723d37c9171dc681dfba653b49: verified, name AutomationTaskManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate; a check cannot settle its question.
- 2026-12-11: checked on #1840: confirmed at LOW. Its question settled from the chain: the service manager names this address itself, no proxy runs its code, and no aggregator or task was ever set; path state dormant.
