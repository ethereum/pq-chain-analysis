---
id: polygonadapterethereum-1562f1b2-polygon-state-sync
format: 2
title: Forged Polygon state-sync quorum fakes a confirmation for Aave's hub
status: candidate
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

Aave's Polygon receiver: state sync delivers through the a.DI tunnel, the adapter checks it came from a.DI's Polygon forwarder and registers one confirmation at the hub. Whoever forges the state-sync committee's verdict fakes that confirmation, and the hub acts at the Polygon lane's threshold.

## Evidence

- [processMessage](https://etherscan.io/address/0x1562f1b2487f892bba8ef325af054fd157510a71#code) accepts only the tunnel's call for the trusted remote and registers the message.
- [The registration](https://etherscan.io/address/0x1562f1b2487f892bba8ef325af054fd157510a71#code) counts as one confirmation at the hub, which delivers at 3-of-4 on the Polygon lane.

## Reviewer notes

### Mechanism

processMessage (PolygonAdapterBase.sol lines 59-69) is gated by onlyFxTunnel (msg.sender == the immutable FX_TUNNEL 0xF30FA9e…, a.DI's FxTunnelEthereum, which Polygon's FxChild state sync feeds) and requires the original sender to be the trusted remote for Polygon (the a.DI forwarder there). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. The committee whose attestations make a state sync valid is Polygon's own checkpointing, covered by the Polygon bridge verifier cards; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change. This adapter serves the Polygon lane only, which needs 3 of 4 confirmations — the hub's highest bar.

### Checks

- The receive and registration lines come from the adapter's verified source; the tunnel and trusted remote were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
