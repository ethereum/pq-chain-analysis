---
id: mainchainbridgemanager-2cf3cfb1-governor-signatures
format: 2
title: Ronin bridge manager runs any call on forgeable governor signatures
status: candidate
severity: MEDIUM
justification: Forged governor keys can upgrade Ronin's Ethereum gateway; the fix is an upgrade by its admin Safe.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  name: MainchainBridgeManager
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb#code
  proxy_of: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move governor votes to a post-quantum scheme, through an upgrade of the manager by its admin Safe.
evidence_level: source
checks:
- id: relay
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/mainchain/MainchainBridgeManager.sol
  lines:
  - 39
  - 43
  has: ) external onlyGovernor {
  says: a governor relays a proposal with its votes
  for:
  - what
  - evidence-1
- id: relay-global
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/mainchain/MainchainBridgeManager.sol
  lines:
  - 54
  - 58
  has: ) external onlyGovernor {
  says: and a global proposal the same way
  for:
  - what
- id: ecdsa
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/sequential-governance/governance-relay/CommonGovernanceRelay.sol
  line: 45
  has: _signer = ECDSA.recover(_forDigest, _sig.v, _sig.r, _sig.s);
  says: each vote is recovered with ECDSA and its governor's weight counted
  for:
  - what
  - evidence-1
  - justification
- id: execute
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/libraries/Proposal.sol
  line: 136
  has: '(successCalls[i], returnDatas[i]) = proposal.targets[i].call{ value: proposal.values[i], gas: proposal.gasAmounts[i] }(proposal.calldatas[i]);'
  says: an approved proposal calls any target with any data
  for:
  - what
  - evidence-1
- id: min-weight
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: minimumVoteWeight()(uint256)
  is: 1540
  says: votes must reach this weight
  for:
  - what
  - notes
- id: total-weight
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: getTotalWeight()(uint256)
  is: 2200
  says: out of this total
  for:
  - notes
- id: gw-admin
  storage: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  says: the gateway's EIP-1967 admin is this manager
  for:
  - what
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  fn: getThreshold()(uint256)
  is: 3
  says: the manager's proxy admin is a Safe needing 3 signatures
  for:
  - justification
  - action
- id: set-operators
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/bridge-operator-governance/BridgeManager.sol
  line: 216
  has: function addBridgeOperators(uint96[] calldata voteWeights, address[] calldata governors, address[] calldata bridgeOperators) external onlyProxyAdmin {
  says: only the proxy admin changes the governor set
  for:
  - justification
  - action
  - notes
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- mainchainbridgemanager-2cf3cfb1-rotate-signer-before-migrating
- mainchaingatewayv3-64192819-operator-signatures
---

## What happens

This contract governs Ronin's Ethereum bridge and is its gateway's admin. It runs any call once governor votes, signed with ECDSA, reach 1,540 of 2,200 weight. A quantum attacker who derives enough governor keys could upgrade the gateway and take what it holds.

## Evidence

- [relayProposal](https://etherscan.io/address/0x0ac26945032143f6196d4bb5ae03592bfaf822fd#code) recovers each governor vote with ECDSA, and an approved proposal calls any target.
- The manager is the admin of Ronin's [gateway](https://etherscan.io/address/0x64192819ac13ef72bf6b5ae239ac672b43a9af08#readProxyContract), which it can upgrade.

## Reviewer notes

### Mechanism

relayProposal and relayGlobalProposal (onlyGovernor) pass signed votes to _relayVotesBySignatures, which recovers each with ECDSA and sums the 22 governors' weights against minimumVoteWeight (1,540 of 2,200; one governor reads 100). An approved proposal executes arbitrary target calls (Proposal.sol 136). The manager holds the gateway proxy's admin slot, so a forged proposal can upgrade the gateway, reset its withdrawal limits or replace its operators, then drain it; the relayer must itself be a governor, also an ECDSA key. The manager's own proxy admin, a Safe needing 3 of 5 signatures, can replace governors (addBridgeOperators) and upgrade the manager: the fix is an upgrade, MEDIUM. The PQ-17 card on this address covers governors migrating their own accounts, a different issue.

### Checks

- eth_getCode at block 26,590,000: 2,391 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0ac26945032143f6196d4bb5ae03592bfaf822fd
- EIP-1967 admin slot at block 26,590,000: 0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e
- Sourcify/Blockscout/Routescan for 0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb: verified, name TransparentProxyV2
- Sourcify/Blockscout/Routescan for 0x0ac26945032143f6196d4bb5ae03592bfaf822fd: verified, name MainchainBridgeManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: judgment written for issue #2568; proposed MEDIUM.
