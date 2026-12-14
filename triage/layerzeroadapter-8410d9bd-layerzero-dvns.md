---
id: layerzeroadapter-8410d9bd-layerzero-dvns
format: 2
title: Forged LayerZero quorum keys fake a confirmation for Aave's hub
status: candidate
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
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- crosschaincontrollerupgraderev3-ed42a7d8-operator-quorum
---

## What happens

Aave's LayerZero receiver for the cross-chain hub: the endpoint delivers a bridged message, the adapter checks it came from a.DI's forwarder and registers one confirmation at the hub. Whoever forges the endpoint's DVN committee verdict fakes that confirmation, and the hub acts at a lane's threshold.

## Evidence

- [lzReceive](https://etherscan.io/address/0x8410d9bd353b420eba8c48ff1b0518426c280fcc#code) accepts only the endpoint's call for a trusted remote and registers the message.
- [The registration](https://etherscan.io/address/0x8410d9bd353b420eba8c48ff1b0518426c280fcc#code) counts as one confirmation at the hub, which delivers at 2-of-3 on Avalanche and 3-of-4 on Polygon.

## Reviewer notes

### Mechanism

lzReceive (lines 53-65) is gated by onlyLZEndpoint (msg.sender == the immutable LZ_ENDPOINT 0x1a44076…, LayerZero's mainnet EndpointV2) and by allowInitializePath (lines 68-73), which requires the message's sender to be the trusted remote for the lane (the a.DI forwarder on Polygon or Avalanche). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. The DVN set and threshold that make an endpoint delivery valid are LayerZero's own security config for this OApp, covered by the LayerZero verifier cards; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change.

### Checks

- The receive and registration lines come from the adapter's verified source; the endpoint and trusted remotes were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
