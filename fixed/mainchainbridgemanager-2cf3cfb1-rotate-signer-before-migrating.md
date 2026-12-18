---
id: mainchainbridgemanager-2cf3cfb1-rotate-signer-before-migrating
format: 2
title: 'Ronin bridge manager: replace a governor before its account takes real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only once governors take real code; the proxy admin can replace governors with the operator
  functions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  name: MainchainBridgeManager
  code: verified
  code_url: https://etherscan.io/address/0x0ac26945032143f6196d4bb5ae03592bfaf822fd#code
  proxy_of: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a governor with removeBridgeOperators and addBridgeOperators before its account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/sequential-governance/governance-relay/CommonGovernanceRelay.sol
  has: _signer = ECDSA.recover(_forDigest, _sig.v, _sig.r, _sig.s);
  says: each vote is recovered with ECDSA
  line: 45
  for:
  - evidence-1
  - justification
  - what
- id: sum
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/sequential-governance/governance-relay/CommonGovernanceRelay.sol
  has: if (_totalForVoteWeight >= _minimumForVoteWeight) {
  says: the signers' weight must reach the minimum
  lines:
  - 71
  - 72
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/mainchain/MainchainBridgeManager.sol
  has: _relayProposal(proposal, supports_, signatures, msg.sender);
  says: relayProposal takes the votes as signatures
  lines:
  - 39
  - 45
  for:
  - evidence-1
  - what
- id: add
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/bridge-operator-governance/BridgeManager.sol
  has: function addBridgeOperators(uint96[] calldata voteWeights, address[] calldata governors, address[] calldata
    bridgeOperators) external onlyProxyAdmin {
  says: the proxy admin changes the governors
  line: 216
  for:
  - action
  - justification
- id: admin
  storage: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000051f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  says: the proxy admin
  for:
  - action
  - justification
- id: admincode
  code: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  is: contract
  says: the proxy admin is a contract
  for:
  - action
- id: min
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: minimumVoteWeight()(uint256)
  is: 1540
  says: minimum vote weight
  for:
  - what
- id: total
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: getTotalWeight()(uint256)
  is: 2200
  says: total weight
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cf3cfb1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Ronin bridge manager: replace a governor before its account takes real code''. Ronin''s Ethereum
    bridge manager runs a proposal when governor votes signed with ECDSA reach 1,540 of 2,200 weight. A governor
    whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The relayer must be a
    governor but votes only by signature. Replace a governor with removeBridgeOperators and addBridgeOperators before
    its account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter
    agreed.'
related: []
---

## What happens

Ronin's Ethereum bridge manager runs a proposal when governor votes signed with ECDSA reach 1,540 of 2,200 weight. A governor whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The relayer must be a governor but votes only by signature.

## Evidence

- [relayProposal](https://etherscan.io/address/0x0ac26945032143f6196d4bb5ae03592bfaf822fd#code) recovers each governor vote with ECDSA and sums the governors' weight.

## Reviewer notes

### Mechanism

relayProposal (MainchainBridgeManager.sol 39-46, onlyGovernor) calls _relayVotesBySignatures (CommonGovernanceRelay.sol 16-90): each vote is recovered with ECDSA.recover, the governors' weights are summed and compared with the minimum vote weight. addBridgeOperators (BridgeManager.sol 216, onlyProxyAdmin) changes the governor set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for governors with code: none in _relayVotesBySignatures.
- Ruled out: a direct vote on this chain: relayProposal takes only signatures.

### Questions

- Who controls the proxy admin 0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e (345 bytes of code)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
