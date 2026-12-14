---
id: hyperlaneadapter-01dcb90c-hyperlane-ism
format: 2
title: Forged Hyperlane quorum keys fake a confirmation for Aave's hub
status: confirmed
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
- id: ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: recipientIsm(address)(address)
  args:
  - '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the mailbox applies its default ISM 0x9890de74 to this adapter
  for:
  - what
  - notes
- id: ism-default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: 0x9890de74 is the mailbox's default ISM
  for:
  - notes
- id: ism-parts
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the default ISM needs both a pausable module and a routing ISM
  for:
  - notes
- id: ism-unpaused
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: the pausable module is not paused
  for:
  - notes
- id: route-43114
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: module(uint32)(address)
  args:
  - '43114'
  is: '0x8ee4cf34afa7191841da1ae60fd51872afbc8546'
  says: the routing ISM sends Avalanche messages to 0x8ee4cf34
  for:
  - notes
- id: agg-43114
  call: '0x8ee4cf34afa7191841da1ae60fd51872afbc8546'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x062750269c37cf8d71128723a14f79281b4ea12f'
    - '0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8'
  - 1
  says: that ISM passes on either of two multisig ISMs
  for:
  - notes
- id: vt-43114
  call: '0x062750269c37cf8d71128723a14f79281b4ea12f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x4488dbc191c39ae026b4a1fdb2aefe21960226d5'
    - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x74de235ace64fa8a3d5e3d5e414360888e655c62'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 3
  says: the Avalanche multisig needs 3 of its 4 validators
  for:
  - what
  - notes
- id: clone-43114
  bytecode: '0x062750269c37cf8d71128723a14f79281b4ea12f'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: that multisig ISM delegates to the implementation 0xd4dacca0
  for:
  - notes
- id: route-137
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: module(uint32)(address)
  args:
  - '137'
  is: '0xf31e242e0be22595a809086e8cb1d4e70fb7d2f9'
  says: the routing ISM sends Polygon messages to 0xf31e242e
  for:
  - notes
- id: agg-137
  call: '0xf31e242e0be22595a809086e8cb1d4e70fb7d2f9'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x4712e96086e3f79da18c32425b2220e82ef9fe28'
    - '0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  - 1
  says: that ISM passes on either of two multisig ISMs
  for:
  - notes
- id: vt-137
  call: '0x4712e96086e3f79da18c32425b2220e82ef9fe28'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: the Polygon multisig needs 2 of its 3 validators
  for:
  - what
  - notes
- id: clone-137
  bytecode: '0x4712e96086e3f79da18c32425b2220e82ef9fe28'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: that multisig ISM delegates to the implementation 0xd4dacca0
  for:
  - notes
- id: recover
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 86
  - 96
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the multisig ISM recovers each validator signature with ECDSA
  for:
  - what
  - notes
- id: hub-allows-137
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: isReceiverBridgeAdapterAllowed(address,uint256)(bool)
  args:
  - '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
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
  - '0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1'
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
  note: "tools/verify_card.py, another model, from --prepare: handle (81-95) trusts the mailbox whose default ISM routes to 3-of-4 and 2-of-3 ECDSA validator multisigs (AbstractMultisigIsm 86-96); hub counts it"
  claims: "0a6e8f206892aa4ca34514ba1e3908744b1b0a55bcd3ec173ff11e6c766b61aa"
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

handle (lines 81-95) is gated by onlyMailbox (msg.sender == the immutable HL_MAIL_BOX 0xc005dc…, Hyperlane's mainnet mailbox) and requires the message's sender to be the trusted remote for the lane (the a.DI forwarder on Polygon or Avalanche). It then calls BaseAdapter._registerReceivedMessage (line 79), which forwards the payload to the CrossChainController as a confirmation from this adapter. The mailbox applies its default ISM 0x9890de74 to this adapter: a pausable module (not paused) and a routing ISM that sends Avalanche messages to 3-of-4 and Polygon messages to 2-of-3 ECDSA validator multisigs; the adapter itself is standalone (no proxy, no owner, trusted remotes fixed at deployment), so the fix is a governance redeployment of the adapter or a hub-side change.

### Checks

- The receive and registration lines come from the adapter's verified source; the mailbox and trusted remotes were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the hub's acceptance of this adapter, the lane thresholds and the ISM chain down to its ECDSA validators; the notes no longer cite ISM cards these multisigs do not have
