---
id: multichaingovernorv2-8769b70a-guardian-votes
format: 2
title: Moonwell's cross-chain governor counts votes on forgeable guardian signatures
status: candidate
severity: MEDIUM
justification: Forged guardian signatures can pass a proposal that drains Moonwell markets; the fix needs a guardian vote.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x8769b70ac7c93af0e75de0d69877709b66d75838"
  name: "MultichainGovernorV2"
  project: moonwell
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8769b70ac7c93af0e75de0d69877709b66d75838#code
  proxy_of: "0x78c504b6c0ea2adbf6a58b208c9888f3692db169"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7f566868659b683a3bb06fb6747053fc06243cee"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge; this governor then counts only real votes.
evidence_level: source
checks:
- id: verify
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/wormhole/WormholeBridgeBase.sol
  line: 341
  has: .parseAndVerifyVM(signedVAA);
  says: the governor has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: votes
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  lines:
  - 1122
  - 1131
  has: voteCounts.forVotes = forVotes;
  says: the verified payload's vote counts are stored on the proposal
  for:
  - what
  - evidence-2
  - justification
- id: execute
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  line: 603
  has: _functionCallWithValue(
  says: execute calls every target and calldata in the proposal
  for:
  - what
  - evidence-3
  - justification
- id: count
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: proposalCount()(uint256)
  is: '201'
  says: the governor has handled 201 proposals
  for:
  - what
  - notes
- id: paused
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: paused()(bool)
  is: false
  says: the governor is not paused
  for:
  - what
  - notes
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");
  says: a message needs a quorum of guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: project
  ref: https://github.com/moonwell-fi/moonwell-contracts-v2/blob/a1678882e027ce3e78ce0dcfa9f905a6856a512b/src/governance/multichain/MultichainGovernorV2.sol
  says: Moonwell's own repository holds this governor's source at that commit
  for:
  - project
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec (DeepSeek)"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Moonwell's cross-chain governor counts votes delivered by Wormhole when 13 of the 19 guardians sign the message. A forged count can make a proposal succeed, and execute calls whatever the proposal names, including Moonwell's markets. A quantum attacker with 13 guardian keys can pass one.

## Evidence

- [processVAA](https://etherscan.io/address/0x78c504b6c0ea2adbf6a58b208c9888f3692db169#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the VAA before the governor counts it.
- [_bridgeIn](https://etherscan.io/address/0x78c504b6c0ea2adbf6a58b208c9888f3692db169#code) stores the payload's for, against and abstain votes on the proposal.
- [execute](https://etherscan.io/address/0x78c504b6c0ea2adbf6a58b208c9888f3692db169#code) then calls every target and calldata in the proposal; the core bridge needs 13 of the 19 guardian signatures.

## Reviewer notes

### Mechanism

WormholeBridgeBase.processVAA (WormholeBridgeBase.sol 341) calls _wormhole().parseAndVerifyVM on the signed VAA, requires the emitter to be a trusted sender, applies VAA-hash replay protection, checks the payload's target chain and target contract, then calls _bridgeIn. MultichainGovernorV2._bridgeIn (1080-1135) requires the proposal to be in CrossChainVoteCollection (1115), stores the payload's vote counts (1122-1124) and adds them to the proposal (1129-1131). execute (579) requires the Succeeded state and calls every target and calldata (603-607). A forged VAA can therefore supply the votes that make a proposal succeed, and the proposal's calls decide what is drained. The core bridge accepts a message when 13 of the 19 current guardian keys sign it with ecrecover (Messages.sol 54-56, 93). The governor is a TransparentUpgradeableProxy with admin 0x7f566868659b683a3bb06fb6747053fc06243cee; the proxy admin can upgrade it, and the guardians must move to post-quantum keys and upgrade the core bridge.

### Checks

- eth_getCode at block 26,600,000: 2,190 bytes; EIP-1967 implementation 0x78c504b6c0ea2adbf6a58b208c9888f3692db169; EIP-1967 admin 0x7f566868659b683a3bb06fb6747053fc06243cee; upgradeable yes by the admin slot.
- Sourcify: the proxy is TransparentUpgradeableProxy; the implementation is MultichainGovernorV2.
- proposalCount() is 201; paused() is false, so the governor is live.
- The value at stake is Moonwell's markets, which a proposal can call; the governor holds no ETH or priced tokens at the block, so the header value is $0.
- Ruled out: another verifier. processVAA's only signature check is parseAndVerifyVM at 341; the governor's upgrade path is the proxy admin, not a signed function.
- Not enumerated: which live proposals are in CrossChainVoteCollection and what their targets can do.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
