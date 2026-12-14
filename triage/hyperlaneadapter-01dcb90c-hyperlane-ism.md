---
id: hyperlaneadapter-01dcb90c-hyperlane-ism
format: 2
title: Forged Hyperlane quorum keys fake a confirmation for Aave's hub
status: candidate
severity: MEDIUM
justification: One forged committee confirmation counts toward the hub's lane threshold; the fix is an Aave governance upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1"
  name: "HyperLaneAdapter"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1#code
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
  source: '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
  file: src/contracts/adapters/hyperLane/HyperLaneAdapter.sol
  lines:
  - 81
  - 95
  has: _trustedRemotes[originChainId] == srcAddress && srcAddress != address(0)
  says: handle accepts the mailbox's delivery only when it comes from the trusted remote for that chain
  for:
  - what
  - evidence-1
- id: mailbox
  call: '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
  fn: HL_MAIL_BOX()(address)
  is: '0xc005dc82818d67AF737725bD4bf75435d065D239'
  says: the adapter receives only through Hyperlane's mailbox, whose ISM committee verdicts it inherits
  for:
  - what
  - evidence-1
  - justification
- id: remote-137
  call: '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '137'
  is: '0xF6B99959F0b5e79E1CC7062E12aF632CEb18eF0d'
  says: the trusted remote for the Polygon lane is the a.DI forwarder there
  for:
  - what
- id: remote-43114
  call: '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
  fn: getTrustedRemoteByChainId(uint256)(address)
  args:
  - '43114'
  is: '0x27FC7D54C893dA63C0AE6d57e1B2B13A70690928'
  says: the trusted remote for the Avalanche lane is the a.DI forwarder there
  for:
  - what
- id: forward
  source: '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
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

Aave's Hyperlane receiver for the cross-chain hub: the mailbox delivers a bridged message, the adapter checks it came from a.DI's forwarder and registers one confirmation at the hub. Whoever forges the ISM committee's verdict fakes that confirmation, and the hub acts at a lane's threshold.

## Evidence

- [handle](https://etherscan.io/address/0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1#code) accepts only the mailbox's call for a trusted remote and registers the message.
- [The registration](https://etherscan.io/address/0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1#code) counts as one confirmation at the hub, which delivers at 2-of-3 on Avalanche and 3-of-4 on Polygon.

## Reviewer notes

### Mechanism

handle (lines 81-95) is gated by onlyMailbox (msg.sender == the immutable HL_MAIL_BOX 0xc005dc…, Hyperlane's mainnet mailbox) and requires the message's sender to be the trusted remote for the lane (the a.DI forwarder on Polygon or Avalanche). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. The committee whose signatures make a mailbox delivery valid is the ISM the mailbox applies to this recipient, covered by the Hyperlane multisig ISM cards; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change.

### Checks

- The receive and registration lines come from the adapter's verified source; the mailbox and trusted remotes were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
