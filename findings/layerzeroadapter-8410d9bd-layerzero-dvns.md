---
id: layerzeroadapter-8410d9bd-layerzero-dvns
format: 2
title: Forged LayerZero quorum keys fake a confirmation for Aave's hub
status: confirmed
severity: MEDIUM
justification: One forged committee confirmation counts toward the hub's lane threshold; the fix is an Aave governance upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8410d9bd353b420eba8c48ff1b0518426c280fcc"
  name: "LayerZeroAdapter"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8410d9bd353b420eba8c48ff1b0518426c280fcc#code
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
  source: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  file: src/contracts/adapters/layerZero/LayerZeroAdapter.sol
  lines:
  - 53
  - 65
  has: require(allowInitializePath(_origin), Errors.REMOTE_NOT_TRUSTED);
  says: lzReceive accepts the endpoint's delivery only when it comes from the trusted remote for that chain
  for:
  - what
  - evidence-1
- id: endpoint
  call: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  fn: LZ_ENDPOINT()(address)
  is: '0x1a44076050125825900e736c501f859c50fE728c'
  says: the adapter receives only through LayerZero's endpoint, whose DVN committee verdicts it inherits
  for:
  - what
  - evidence-1
  - justification
- id: remote-137
  call: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '137'
  is: '0xF6B99959F0b5e79E1CC7062E12aF632CEb18eF0d'
  says: the trusted remote for the Polygon lane is the a.DI forwarder there
  for:
  - what
- id: remote-43114
  call: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '43114'
  is: '0x27FC7D54C893dA63C0AE6d57e1B2B13A70690928'
  says: the trusted remote for the Avalanche lane is the a.DI forwarder there
  for:
  - what
- id: forward
  source: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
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
- id: map-43114
  call: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  fn: nativeToInfraChainId(uint256)(uint256)
  args:
  - '30106'
  is: 43114
  says: the adapter maps endpoint id 30106 to the Avalanche lane
  for:
  - notes
- id: lib-43114
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  - '30106'
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - true
  says: Avalanche messages use the default receive library 0xc02ab410
  for:
  - notes
- id: dvns-43114
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args:
  - '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  - '30106'
  is:
  - 12
  - 4
  - 0
  - 0
  - - '0x380275805876ff19055ea900cdb2b46a94ecf20d'
    - '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
    - '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
    - '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  - []
  says: a Avalanche message needs all four required DVNs
  for:
  - what
  - notes
- id: map-137
  call: '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  fn: nativeToInfraChainId(uint256)(uint256)
  args:
  - '30109'
  is: 137
  says: the adapter maps endpoint id 30109 to the Polygon lane
  for:
  - notes
- id: lib-137
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  - '30109'
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - true
  says: Polygon messages use the default receive library 0xc02ab410
  for:
  - notes
- id: dvns-137
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args:
  - '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  - '30109'
  is:
  - 120
  - 4
  - 0
  - 0
  - - '0x380275805876ff19055ea900cdb2b46a94ecf20d'
    - '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
    - '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
    - '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  - []
  says: a Polygon message needs all four required DVNs
  for:
  - what
  - notes
- id: hub-allows-137
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: isReceiverBridgeAdapterAllowed(address,uint256)(bool)
  args:
  - '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  - '137'
  is: true
  says: the hub counts this adapter's confirmations on the Polygon lane
  for:
  - what
  - evidence-2
- id: hub-allows-43114
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: isReceiverBridgeAdapterAllowed(address,uint256)(bool)
  args:
  - '0x8410d9bd353b420eba8c48ff1b0518426c280fcc'
  - '43114'
  is: true
  says: the hub counts this adapter's confirmations on the Avalanche lane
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
- id: hub-conf-43114
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getConfigurationByChain(uint256)((uint8,uint120))
  args:
  - '43114'
  is:
  - '2'
  - '0'
  says: the hub delivers a Avalanche message at 2 confirmations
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
  note: "tools/verify_card.py, another model, from --prepare: lzReceive (53-65) trusts the endpoint; the default ULN needs 4 required DVNs on both lanes, each a carded ECDSA quorum; the hub counts it"
  claims: "a405893cf4d9002d00910383deaee81f467c82171ca648dce3fd4cae7e47b101"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
- crosschaincontrollerupgraderev3-ed42a7d8-operator-quorum
---

## What happens

Aave's LayerZero receiver for the cross-chain hub: the endpoint delivers a bridged message, the adapter checks it came from a.DI's forwarder and registers one confirmation at the hub. Whoever forges the endpoint's DVN committee verdict fakes that confirmation, and the hub acts at a lane's threshold.

## Evidence

- [lzReceive](https://etherscan.io/address/0x8410d9bd353b420eba8c48ff1b0518426c280fcc#code) accepts only the endpoint's call for a trusted remote and registers the message.
- [The registration](https://etherscan.io/address/0x8410d9bd353b420eba8c48ff1b0518426c280fcc#code) counts as one confirmation at the hub, which delivers at 2-of-3 on Avalanche and 3-of-4 on Polygon.

## Reviewer notes

### Mechanism

lzReceive (lines 53-65) is gated by onlyLZEndpoint (msg.sender == the immutable LZ_ENDPOINT 0x1a44076…, LayerZero's mainnet EndpointV2) and by allowInitializePath (lines 68-73), which requires the message's sender to be the trusted remote for the lane (the a.DI forwarder on Polygon or Avalanche). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. On both lanes the default receive library 0xc02ab410 requires all four DVNs 0x38027580, 0x589dedbd, 0xa4fe5a5b and 0xa59ba433, each an ECDSA signer quorum with its own card; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change.

### Checks

- The receive and registration lines come from the adapter's verified source; the endpoint and trusted remotes were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the hub's acceptance of this adapter, the lane thresholds, the receive library and its four required DVNs
