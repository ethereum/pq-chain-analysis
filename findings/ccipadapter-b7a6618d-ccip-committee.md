---
id: ccipadapter-b7a6618d-ccip-committee
format: 2
title: Forged Chainlink committee keys fake a confirmation for Aave's hub
status: confirmed
severity: MEDIUM
justification: One forged committee confirmation counts toward the hub's lane threshold; the fix is an Aave governance upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb7a6618df58626c3a122abafd6ee63af63f3ef29"
  name: "CCIPAdapter"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7a6618df58626c3a122abafd6ee63af63f3ef29#code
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
  source: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
  file: src/contracts/adapters/ccip/CCIPAdapter.sol
  lines:
  - 106
  - 120
  has: _trustedRemotes[originChainId] == srcAddress && srcAddress != address(0)
  says: ccipReceive accepts the router's delivery only when it comes from the trusted remote for that chain
  for:
  - what
  - evidence-1
- id: router
  call: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
  fn: CCIP_ROUTER()(address)
  is: '0x80226fc0Ee2b096224EeAc085Bb9a8cba1146f7D'
  says: the adapter receives only through Chainlink's CCIP router, whose committee verdicts it inherits
  for:
  - what
  - evidence-1
  - justification
- id: remote-137
  call: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '137'
  is: '0xF6B99959F0b5e79E1CC7062E12aF632CEb18eF0d'
  says: the trusted remote for the Polygon lane is the a.DI forwarder there
  for:
  - what
- id: remote-43114
  call: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '43114'
  is: '0x27FC7D54C893dA63C0AE6d57e1B2B13A70690928'
  says: the trusted remote for the Avalanche lane is the a.DI forwarder there
  for:
  - what
- id: forward
  source: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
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
  call: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
  fn: nativeToInfraChainId(uint256)(uint256)
  args:
  - '6433500567565415381'
  is: 43114
  says: the adapter maps CCIP chain 6433500567565415381 to the Avalanche lane
  for:
  - notes
- id: offramp-43114
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '6433500567565415381'
  - '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: true
  says: the Router lists the OffRamp 0x408428bc for Avalanche messages
  for:
  - what
  - notes
- id: map-137
  call: '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
  fn: nativeToInfraChainId(uint256)(uint256)
  args:
  - '4051577828743386545'
  is: 137
  says: the adapter maps CCIP chain 4051577828743386545 to the Polygon lane
  for:
  - notes
- id: offramp-137
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '4051577828743386545'
  - '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: true
  says: the Router lists the OffRamp 0x408428bc for Polygon messages
  for:
  - what
  - notes
- id: hub-allows-137
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: isReceiverBridgeAdapterAllowed(address,uint256)(bool)
  args:
  - '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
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
  - '0xb7a6618df58626c3a122abafd6ee63af63f3ef29'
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
  note: "tools/verify_card.py, another model, from --prepare: ccipReceive (CCIPAdapter.sol 106-120) trusts the Router, which lists ECDSA-committee OffRamp 0x408428bc for both lanes; the hub counts it toward 2-of-3 and 3-of-4"
  claims: "1fb0cbde498e55a426289971c124572a7497ac8037ed40ffc9584566d4f8d5f0"
related:
- offramp-408428bc-ocr-don-ecdsa-signers
- crosschaincontrollerupgraderev3-ed42a7d8-operator-quorum
---

## What happens

Aave's CCIP receiver for the cross-chain hub: the router delivers a bridged message, the adapter checks it came from a.DI's forwarder and registers one confirmation at the hub. Whoever forges the CCIP committee's verdict fakes that confirmation, and the hub acts at a lane's threshold.

## Evidence

- [ccipReceive](https://etherscan.io/address/0xb7a6618df58626c3a122abafd6ee63af63f3ef29#code) accepts only the router's call for a trusted remote and registers the message.
- [The registration](https://etherscan.io/address/0xb7a6618df58626c3a122abafd6ee63af63f3ef29#code) counts as one confirmation at the hub, which delivers at 2-of-3 on Avalanche and 3-of-4 on Polygon.

## Reviewer notes

### Mechanism

ccipReceive (lines 106-120) is gated by onlyRouter (msg.sender == the immutable CCIP_ROUTER 0x80226fc…, Chainlink's mainnet router) and requires the decoded sender to be the trusted remote for the lane (the a.DI forwarder on Polygon or Avalanche). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. The Router lists for both lanes the OffRamp 0x408428bc, whose ECDSA committees have their own card, beside a 1.5 off-ramp per lane; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change.

### Checks

- The receive and registration lines come from the adapter's verified source; the router and trusted remotes were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the hub's acceptance of this adapter, the lane thresholds, the chain mapping and the Router's off-ramps
