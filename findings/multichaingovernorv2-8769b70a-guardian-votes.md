---
id: multichaingovernorv2-8769b70a-guardian-votes
format: 2
title: Moonwell's cross-chain governor counts votes on forgeable guardian signatures
status: confirmed
severity: MEDIUM
justification: Forged guardian votes pass any proposal, which can upgrade the WELL token; a Moonwell governance vote can fix it.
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
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Stop counting Wormhole votes or switch to a post-quantum relay by a governance upgrade, or move Wormhole's guardians to post-quantum keys.
evidence_level: source
checks:
- id: verify
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/wormhole/WormholeBridgeBase.sol
  lines:
  - 339
  - 347
  has: function processVAA(bytes calldata signedVAA) external { (IWormhole.VM memory vm, bool valid, string memory reason)
    = _wormhole() .parseAndVerifyVM(signedVAA); require(valid, reason); require( isTrustedSender(vm.emitterChainId, vm.emitterAddress),
    "untrusted emitter" );
  says: anyone can submit a VAA; it is counted once the core bridge verifies it and its emitter is a trusted sender, with
    no pause check
  for:
  - what
  - evidence-1
  - justification
- id: replay
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/wormhole/WormholeBridgeBase.sol
  lines:
  - 349
  - 363
  has: targetChain == _wormhole().chainId() && targetContract == address(this), "invalid target" ); _bridgeIn(vm.emitterChainId,
    payload);
  says: each VAA is used once and must name this chain and this contract as its target
  for:
  - notes
- id: core
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the governor verifies VAAs with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: core-slot
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  line: 184
  has: wormhole = IWormhole(initData.wormholeCore);
  says: the core bridge address is set only in initialize; only an upgrade of the governor changes it
  for:
  - notes
  - action
- id: chains
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: getAllTargetChains()(uint16[])
  is:
  - 24
  - 30
  says: votes are accepted from two Wormhole chains, 24 (Optimism) and 30 (Base)
  for:
  - what
  - notes
- id: sender-op
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: targetAddress(uint16)(address)
  args:
  - 24
  is: '0x3c968481be3ba1a99fed5f73db2ff51151037738'
  says: the trusted vote collector on Optimism
  for:
  - notes
- id: sender-base
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: targetAddress(uint16)(address)
  args:
  - 30
  is: '0xe0278b32c627ff6ffbbe7de6a18ade145603e949'
  says: the trusted vote collector on Base
  for:
  - notes
- id: votes
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  lines:
  - 1106
  - 1134
  has: voteCounts.forVotes = forVotes;
  says: the verified payload's vote counts, once per chain and proposal during cross-chain vote collection, are added to
    the proposal
  for:
  - what
  - evidence-1
  - justification
- id: succeeded
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  lines:
  - 434
  - 437
  has: proposal.forVotes <= proposal.againstVotes || proposal.totalVotes < quorum
  says: a proposal is defeated only when for votes do not beat against votes or total votes miss quorum
  for:
  - what
  - evidence-2
- id: execute
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  lines:
  - 579
  - 607
  has: _functionCallWithValue( proposal.targets[i], proposal.calldatas[i], proposal.values[i] );
  says: execute, when not paused, calls every target and calldata of a succeeded proposal as the governor
  for:
  - what
  - evidence-2
  - justification
- id: quorum-gov
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: quorum()(uint256)
  is: 100000000000000000000000000
  says: the governor's quorum is 100 million votes, which a forged count can supply
  for:
  - notes
- id: threshold
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: proposalThreshold()(uint256)
  is: 1000000000000000000000000
  says: proposing needs 1 million votes of voting power
  for:
  - notes
- id: count
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: proposalCount()(uint256)
  is: '201'
  says: the governor has numbered 201 proposals
  for:
  - notes
- id: live
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: state(uint256)(uint8)
  args:
  - 201
  is: 0
  says: proposal 201 is in its voting period
  for:
  - notes
- id: paused
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: paused()(bool)
  is: false
  says: the governor is not paused
  for:
  - what
  - notes
- id: pause-guardian
  call: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  fn: pauseGuardian()(address)
  is: '0x5b710010586c1b728b047c3e42473c700eea4026'
  says: the pause guardian is 0x5b710010
  for:
  - notes
- id: pause-cancels
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  lines:
  - 860
  - 887
  has: proposals[allProposals[i]].canceled = true;
  says: a pause cancels every live proposal that is not executed, defeated or already canceled
  for:
  - notes
- id: admin-owner
  call: '0x7f566868659b683a3bb06fb6747053fc06243cee'
  fn: owner()(address)
  is: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  says: the proxy admin that upgrades the governor is owned by the governor itself
  for:
  - admin
  - upgradeable
  - action
  - evidence-3
  - justification
- id: remove-senders
  source: '0x78c504b6c0ea2adbf6a58b208c9888f3692db169'
  file: src/governance/multichain/MultichainGovernorV2.sol
  lines:
  - 740
  - 743
  has: function removeExternalChainConfigs( WormholeTrustedSender.TrustedSender[] memory _trustedSenders ) external onlyGovernor
    { _removeTargetAddresses(_trustedSenders);
  says: a governance proposal can remove the trusted vote collectors
  for:
  - action
- id: well-symbol
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: symbol()(string)
  is: WELL
  says: the token at 0xa88594d4 is WELL
  for:
  - evidence-3
- id: well-admin
  storage: '0xa88594d404727625a9437c3f886c7643872296ae'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007f566868659b683a3bb06fb6747053fc06243cee'
  says: the WELL token is a proxy upgraded by the same proxy admin, which the governor owns
  for:
  - what
  - evidence-3
  - justification
- id: well-owner
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: owner()(address)
  is: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  says: the governor is the WELL token's owner
  for:
  - evidence-3
- id: well-supply
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: totalSupply()(uint256)
  is: 133082919993805404471419350
  says: about 133,082,920 WELL exist on Ethereum
  for:
  - notes
- id: well-allowance
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: allowance(address,address)(uint256)
  args:
  - '0xa20864b193a8146de8c97f2a4cebea0305ca30f0'
  - '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  is: 8333332800000001400000000
  says: the governor may spend about 8,333,333 WELL of 0xa20864b1
  for:
  - evidence-3
- id: well-held
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  is: 0
  says: the governor holds no WELL itself
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  is: 0
  says: the governor holds no ETH
  for:
  - notes
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-1
- id: gset-keys
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - what
  - evidence-1
- id: project
  ref: https://github.com/moonwell-fi/moonwell-contracts-v2/blob/a1678882e027ce3e78ce0dcfa9f905a6856a512b/src/governance/multichain/MultichainGovernorV2.sol
  says: Moonwell's own repository holds this governor's source at that commit
  for:
  - project
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processVAA (WormholeBridgeBase.sol:339-363) adds _bridgeIn counts (1106-1134) after 13-of-19 ecrecover; execute (579-607) runs them; governor owns the proxy admin; paused false: live"
  claims: "c91b6d83c86ec0ed16b01b657ab64df941f6af659e20936b9da84cf557d21d73"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

Moonwell's governor on Ethereum adds vote counts sent from Optimism and Base once 13 of Wormhole's 19 guardians sign them with ECDSA. A quantum attacker with 13 keys can make a proposal pass, and execute runs its calls as the governor, which can upgrade itself and the WELL token.

## Evidence

- [processVAA](https://etherscan.io/address/0x78c504b6c0ea2adbf6a58b208c9888f3692db169#code) adds a message's votes once the [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ecrecover.
- [execute](https://etherscan.io/address/0x78c504b6c0ea2adbf6a58b208c9888f3692db169#code) runs every call of a proposal whose for votes beat against votes and reach quorum.
- The governor owns the [proxy admin](https://etherscan.io/address/0x7f566868659b683a3bb06fb6747053fc06243cee) of itself and of [WELL](https://etherscan.io/token/0xa88594d404727625a9437c3f886c7643872296ae), and may spend about 8.33 million WELL of 0xa20864b1.

## Reviewer notes

### Mechanism

processVAA (WormholeBridgeBase.sol 339-363) is permissionless and has no pause check: it calls parseAndVerifyVM on the core bridge set in initialize, requires the emitter to be the trusted collector of chain 24 or 30, marks the VAA hash used, requires this chain and contract as target, then calls _bridgeIn. _bridgeIn (1080-1143) accepts one count per chain and proposal, only in CrossChainVoteCollection, and adds it to the proposal. A forged count can carry any for votes, so it beats any against votes and the 100 million quorum. execute (579-612) is whenNotPaused and calls each target as the governor within the execution window. The attacker needs a proposal in that window: its own, with 1 million votes of voting power, or a live one. The governor owns proxy admin 0x7f566868, which upgrades both the governor and the WELL token, and owns WELL. The pause guardian can pause once, which cancels every live proposal: it can stop one attack it sees, not fix the path. Governance can remove the trusted collectors or upgrade to another vote relay; the core bridge moves to post-quantum keys only by guardian messages (see its card).

### Checks

- eth_getCode at block 26,600,000: 2,190 bytes; EIP-1967 implementation 0x78c504b6; EIP-1967 admin 0x7f566868, whose owner() is the governor (check admin-owner).
- Sourcify: the proxy is TransparentUpgradeableProxy; the implementation MultichainGovernorV2, exact match.
- Guards read at the block: paused() false; getAllTargetChains() [24, 30] with the two collectors; quorum 1e26; proposalThreshold 1e24; proposal 201 in its voting period; pauseGuardian 0x5b710010.
- Holdings: no ETH and no WELL; new_finding found no priced token, so value is $0. What a passed proposal reaches is not priced: WELL is not in the priced list, so no escrow value is stated.
- The governor has no setter for wormhole: line 184 in initialize is its only write.
- Ruled out: another verifier. processVAA's only signature check is parseAndVerifyVM.
- Not read: what Moonwell's governors on Base and Optimism trust, and other contracts the governor owns.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: checked for #2178 against Sourcify source and the node at the block: added the guards, the trusted chains, the proxy admin owner, the WELL token's admin, owner and allowance, the guardian set and quorum; basis set to held; MEDIUM kept, as the governor's own vote can switch the verifier.
