---
id: polygonadapterethereum-1562f1b2-polygon-state-sync
format: 2
title: Forged Polygon checkpoint signers fake a confirmation for Aave's hub
status: confirmed
severity: MEDIUM
justification: One forged committee confirmation counts toward the hub's Polygon threshold; the fix is an Aave governance upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1562f1b2487f892bba8ef325af054fd157510a71"
  name: "PolygonAdapterEthereum"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1562f1b2487f892bba8ef325af054fd157510a71#code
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
impact: funds-loss
action: Plan post-quantum verification for this adapter through Aave governance before CRQCs forge the committee.
evidence_level: source
checks:
- id: receive
  source: '0x1562f1b2487f892bba8ef325af054fd157510a71'
  file: src/contracts/adapters/polygon/PolygonAdapterBase.sol
  lines:
  - 59
  - 69
  has: _trustedRemotes[originChainId] == originalSender && originalSender != address(0)
  says: processMessage accepts the tunnel's delivery only when it comes from the trusted remote on Polygon
  for:
  - what
  - evidence-1
- id: tunnel
  call: '0x1562f1b2487f892bba8ef325af054fd157510a71'
  fn: FX_TUNNEL()(address)
  is: '0xF30FA9e36FdDd4982B722432FD39914e9ab2b033'
  says: the adapter receives only through the a.DI FxTunnel, which Polygon's state sync feeds
  for:
  - what
  - evidence-1
  - justification
- id: remote-137
  call: '0x1562f1b2487f892bba8ef325af054fd157510a71'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '137'
  is: '0xF6B99959F0b5e79E1CC7062E12aF632CEb18eF0d'
  says: the trusted remote for the Polygon lane is the a.DI forwarder there
  for:
  - what
- id: forward
  source: '0x1562f1b2487f892bba8ef325af054fd157510a71'
  file: src/contracts/adapters/BaseAdapter.sol
  line: 79
  has: CROSS_CHAIN_CONTROLLER.receiveCrossChainMessage(_payload, originChainId);
  says: an accepted message is registered as one confirmation at the cross-chain controller
  for:
  - what
  - evidence-2
  - justification
- id: project
  ref: https://github.com/aave-dao/aave-delivery-infrastructure/blob/6ead2dba5030cc8f89ee6c5ccf6cc9b8d0cd03e8/README.md
  says: the adapter is a.DI, Aave's delivery infrastructure
  for:
  - project
- id: tunnel-checkpoints
  call: '0xf30fa9e36fddd4982b722432fd39914e9ab2b033'
  fn: checkpointManager()(address)
  is: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  says: the tunnel proves messages against Polygon's RootChain 0x86e4dc95
  for:
  - what
  - evidence-1
  - notes
- id: tunnel-proof
  source: '0xf30fa9e36fddd4982b722432fd39914e9ab2b033'
  file: lib/fx-portal/contracts/tunnel/FxBaseRootTunnel.sol
  line: 137
  has: checkpointManager.headerBlocks(headerNumber);
  says: a message counts only if its block is in a RootChain checkpoint
  for:
  - what
  - notes
- id: rc-impl
  call: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  fn: implementation()(address)
  is: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  says: RootChain runs the implementation 0x536c55cf
  for:
  - notes
- id: rc-call
  source: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  file: RootChain.sol
  lines:
  - 869
  - 870
  has: uint256 _reward = stakeManager.checkSignatures(
  says: RootChain stores a checkpoint only after the stake manager checks its signatures
  for:
  - what
  - notes
- id: sm-impl
  call: '0x5e3ef299fddf15eaa0432e6e66473ace8c13d908'
  fn: implementation()(address)
  is: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  says: the stake manager runs the implementation 0x1d9ee26f
  for:
  - notes
- id: sm-ecdsa
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 546
  has: address signer = ECVerify.ecrecovery(voteHash, sigs[i]);
  says: each checkpoint signature is recovered with ECDSA
  for:
  - what
  - justification
  - notes
- id: sm-quorum
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 766
  has: require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");
  says: the signers must hold two thirds of the stake plus one
  for:
  - what
  - notes
- id: hub-allows-137
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: isReceiverBridgeAdapterAllowed(address,uint256)(bool)
  args:
  - '0x1562f1b2487f892bba8ef325af054fd157510a71'
  - '137'
  is: true
  says: the hub counts this adapter's confirmations on the Polygon lane
  for:
  - what
  - evidence-2
- id: hub-conf-137
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getConfigurationByChain(uint256)((uint8,uint120))
  args:
  - '137'
  is:
  - '3'
  - '0'
  says: the hub delivers a Polygon message at 3 confirmations
  for:
  - evidence-2
- id: hub-owner
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: owner()(address)
  is: '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a'
  says: Aave's governance Executor owns the hub, which chooses the adapters it counts
  for:
  - action
  - justification
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a272a2-f258-70fc-b7c1-ca813ab10d10, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processMessage takes the FxBaseRootTunnel's checkpoint-proven message; RootChain checkpoints need 2/3+1 stake ECDSA signatures (StakeManager 546, 766)"
  claims: "ca0bbb48947d518d0bdf89ce99f0034f6a450655d26f94f5aa22719731e62a0a"
related:
- erc20predicateproxy-40ec5b33-checkpoint-validator-keys
- crosschaincontrollerupgraderev3-ed42a7d8-operator-quorum
---

## What happens

Aave's Polygon receiver: a.DI's tunnel takes a message proven against a checkpoint Polygon's validators sign, the adapter checks it came from a.DI's Polygon forwarder and registers one confirmation at the hub. Forged checkpoint signatures fake that confirmation toward the Polygon lane's threshold.

## Evidence

- [processMessage](https://etherscan.io/address/0x1562f1b2487f892bba8ef325af054fd157510a71#code) accepts only the tunnel's call for the trusted remote and registers the message.
- [The registration](https://etherscan.io/address/0x1562f1b2487f892bba8ef325af054fd157510a71#code) counts as one confirmation at the hub, which delivers at 3-of-4 on the Polygon lane.

## Reviewer notes

### Mechanism

processMessage (PolygonAdapterBase.sol lines 59-69) is gated by onlyFxTunnel (msg.sender == the immutable FX_TUNNEL 0xF30FA9e…, a.DI's FxTunnelEthereum, whose receiveMessage proves the message's log into a checkpoint of RootChain 0x86e4dc95) and requires the original sender to be the trusted remote for Polygon (the a.DI forwarder there). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. RootChain stores a checkpoint only once the stake manager recovers ECDSA signatures of validators holding two thirds of the stake plus one; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change. This adapter serves the Polygon lane only, which needs 3 of 4 confirmations — the hub's highest bar.

### Checks

- The receive and registration lines come from the adapter's verified source; the tunnel and trusted remote were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; the receive path corrected from state sync to checkpoint proofs, with checks for the tunnel, RootChain and the stake manager's signature check, and for the hub's acceptance of this adapter
