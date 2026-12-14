---
id: mainchainbridgemanager-2cf3cfb1-governor-signatures
format: 2
title: Ronin bridge manager runs any call on forgeable governor signatures
status: confirmed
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
- id: gw-delegate
  source: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  file: contracts/v0.8/extensions/TransparentUpgradeableProxyV2.sol
  line: 24
  has: function functionDelegateCall(bytes memory _data) public payable ifAdmin {
  says: the gateway's admin can run any of its implementation functions in the proxy's context
  for:
  - what
  - evidence-2
- id: gw-upgrade
  source: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 107
  has: function upgradeToAndCall(address newImplementation, bytes calldata data) external payable ifAdmin {
  says: and can replace the gateway's implementation
  for:
  - what
  - evidence-2
  - justification
- id: gw-limits
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/extensions/WithdrawalLimitation.sol
  line: 149
  has: function setDailyWithdrawalLimits(address[] calldata _tokens, uint256[] calldata _limits) external virtual onlyProxyAdmin {
  says: the gateway's limits are set by its proxy admin, this manager
  for:
  - what
  - notes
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
reviews:
- who: "skylenet:T-01a2745a-7370-70b0-a9d0-2316c48987ea, DeepSeek"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/workspace/repo/.amp/in/orb-backup/lean_reader.py {folder} deepseek-v4.1-flash: The card establishes a PQ-5 committee: governor votes are ECDSA signatures weighted to a 1,540/2,200 threshold, and an approved proposal can execute arbitrary calls. The manager is the gateway's EIP-1967 admin and can upgrade or delegate-call the gateway, so forged governor keys can reach bridge funds. The stated fix is an upgrade by the 3-of-5 admin Safe, which is a contract upgrade by a known admin."
  claims: "0d082b75f50568951f3bc7a759f23d95e1d568c260a36b39157462976937806b"
related:
- mainchainbridgemanager-2cf3cfb1-rotate-signer-before-migrating
- mainchaingatewayv3-64192819-operator-signatures
---

## What happens

This contract governs Ronin's Ethereum bridge and is its gateway's admin. It runs any call once governor votes, signed with ECDSA, reach 1,540 of 2,200 weight. A quantum attacker who derives enough governor keys could upgrade the gateway and take what it holds.

## Evidence

- [relayProposal](https://etherscan.io/address/0x0ac26945032143f6196d4bb5ae03592bfaf822fd#code) recovers each governor vote with ECDSA, and an approved proposal calls any target.
- The manager is the admin of Ronin's [gateway](https://etherscan.io/address/0x64192819ac13ef72bf6b5ae239ac672b43a9af08#readProxyContract), whose implementation it can replace and whose functions it can run through functionDelegateCall.

## Reviewer notes

### Mechanism

relayProposal and relayGlobalProposal (onlyGovernor) pass signed votes to _relayVotesBySignatures, which recovers each with ECDSA and sums the governors' weights against minimumVoteWeight (1,540 of 2,200). An approved proposal executes arbitrary target calls (Proposal.sol 136). The manager holds the gateway proxy's admin slot, so a forged proposal can replace the gateway's implementation with upgradeToAndCall, or run any gateway function as the proxy admin through functionDelegateCall (setDailyWithdrawalLimits, setThreshold), then drain it; the relayer must itself be a governor, also an ECDSA key. The manager's own proxy admin, a Safe needing 3 of 5 signatures, can replace governors (addBridgeOperators) and upgrade the manager: the fix is an upgrade, MEDIUM. The PQ-17 card on this address covers governors migrating their own accounts, a different issue.

### Checks

- eth_getCode at block 26,590,000: 2,391 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0ac26945032143f6196d4bb5ae03592bfaf822fd
- EIP-1967 admin slot at block 26,590,000: 0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e
- minimumVoteWeight() at block 26,590,000: 1,540; getTotalWeight(): 2,200; getThreshold(): 7/10; getGovernors() lists 22 governors
- the gateway's EIP-1967 admin slot at block 26,590,000: 0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb, and its implementation slot: 0x5019d41b0737e39b51fd6da4859f3e27579e4e69
- the manager's proxy admin Safe 0x51f6696a is Safe 1.3.0 with 5 owners and a threshold of 3
- Sourcify/Blockscout/Routescan for 0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb: verified, name TransparentProxyV2
- Sourcify/Blockscout/Routescan for 0x0ac26945032143f6196d4bb5ae03592bfaf822fd: verified, name MainchainBridgeManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Rated MEDIUM: a forged governor quorum reaches the gateway's funds, and the fix is an upgrade of the manager by its admin Safe.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: judgment written for issue #2568; proposed MEDIUM.
- 2026-12-14: checked and moved to findings by skylenet's agent (DeepSeek): re-read the governor threshold and weights, the gateway's admin slot and proxy functions, and the manager's admin Safe at block 26,590,000.
