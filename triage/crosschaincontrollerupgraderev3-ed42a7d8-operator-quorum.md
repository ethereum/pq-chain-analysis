---
id: crosschaincontrollerupgraderev3-ed42a7d8-operator-quorum
format: 2
title: Aave's cross-chain hub delivers envelopes on forged bridge confirmations
status: candidate
severity: MEDIUM
justification: Forged adapter committees reach the lane threshold and deliver any message; the fix is an Aave governance upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xed42a7d8559a463722ca4bed50e0cc05a386b0e1"
  name: "CrossChainControllerUpgradeRev3"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed42a7d8559a463722ca4bed50e0cc05a386b0e1#code
  proxy_of: "0x92f4736b72d131d836b3e4d4c3c23fe53150ce4d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd3cf979e676265e4f6379749dece4708b9a22476"
value:
  usd: 2459
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Plan post-quantum verifier adapters through Aave governance before CRQCs forge two of the Avalanche lane's committees.
evidence_level: source
checks:
- id: lanes
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getSupportedChains()(uint256[])
  is:
  - '137'
  - '43114'
  says: the hub receives from two lanes, Polygon and Avalanche
  for:
  - what
  - evidence-1
- id: poly-conf
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getConfigurationByChain(uint256)((uint8,uint120))
  args:
  - '137'
  is:
  - '3'
  - '0'
  says: the Polygon lane needs 3 confirmations and holds no validity window
  for:
  - what
  - evidence-1
  - justification
- id: ava-conf
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getConfigurationByChain(uint256)((uint8,uint120))
  args:
  - '43114'
  is:
  - '2'
  - '0'
  says: the Avalanche lane needs 2 confirmations and holds no validity window
  for:
  - what
  - evidence-1
  - justification
- id: poly-adapters
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getReceiverBridgeAdaptersByChain(uint256)(address[])
  args:
  - '137'
  is:
  - '0xB7a6618df58626C3a122ABAFD6Ee63Af63f3Ef29'
  - '0x1562F1b2487F892BBA8Ef325aF054Fd157510a71'
  - '0x8410d9BD353b420ebA8C48ff1B0518426C280FCC'
  - '0x01dcb90Cf13b82Cde4A0BAcC655585a83Af3cCC1'
  says: the Polygon lane trusts the CCIP, Polygon, LayerZero and Hyperlane adapters
  for:
  - what
  - evidence-1
- id: ava-adapters
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: getReceiverBridgeAdaptersByChain(uint256)(address[])
  args:
  - '43114'
  is:
  - '0x8410d9BD353b420ebA8C48ff1B0518426C280FCC'
  - '0xB7a6618df58626C3a122ABAFD6Ee63Af63f3Ef29'
  - '0x01dcb90Cf13b82Cde4A0BAcC655585a83Af3cCC1'
  says: the Avalanche lane trusts the LayerZero, CCIP and Hyperlane adapters
  for:
  - what
  - evidence-1
- id: deliver
  source: '0x92f4736b72d131d836b3e4d4c3c23fe53150ce4d'
  file: lib/aave-delivery-infrastructure/src/contracts/CrossChainReceiver.sol
  lines:
  - 205
  - 212
  has: IBaseReceiverPortal(envelope.destination).receiveCrossChainMessage(
  says: once confirmations reach the lane's requirement the hub delivers the envelope to the destination it names
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  fn: owner()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: Aave's governance Executor owns the hub and can change the lane adapters and confirmations
  for:
  - what
  - action
  - notes
- id: project
  ref: https://github.com/aave-dao/aave-delivery-infrastructure/blob/6ead2dba5030cc8f89ee6c5ccf6cc9b8d0cd03e8/README.md
  says: the hub is a.DI, Aave's delivery infrastructure
  for:
  - project
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- votingportal-9ded9406-governance-voting-portal
- polygonadapterethereum-1562f1b2-polygon-state-sync
- layerzeroadapter-8410d9bd-layerzero-dvns
- ccipadapter-b7a6618d-ccip-committee
- hyperlaneadapter-01dcb90c-hyperlane-ism
---

## What happens

Aave's hub counts confirmations per lane from the bridge adapters it trusts and, at the threshold, delivers the message to the destination the message names. The live destination queues Aave governance votes from the counts inside it. Enough forged confirmations deliver a fabricated message.

## Evidence

- [At the block](https://etherscan.io/address/0xed42a7d8559a463722ca4bed50e0cc05a386b0e1#code) the Avalanche lane delivers once 2 of its 3 adapters confirm and the Polygon lane once 3 of its 4 confirm.
- [The delivery call](https://etherscan.io/address/0xed42a7d8559a463722ca4bed50e0cc05a386b0e1#code) sends the envelope to the destination the envelope carries, with the origin and message inside it.

## Reviewer notes

### Mechanism

Each receiving adapter calls receiveCrossChainMessage (CrossChainReceiver.sol line 151) with an envelope; an allowed adapter confirms once per envelope per transaction (lines 158-196). When the confirmations reach the lane's requirement (lines 205-208) the hub marks the envelope Delivered and calls IBaseReceiverPortal(envelope.destination).receiveCrossChainMessage(envelope.origin, envelope.originChainId, envelope.message) — the destination is whatever the envelope carries. The live destination is the VotingPortal, which queues Aave governance votes from the message's counts; the PayloadsController accepts only chain-1 self-loop messages, which need no bridge verdict. deliverEnvelope (line 225) retries a confirmed envelope permissionlessly. The lane adapters are the CCIP, Polygon, LayerZero and Hyperlane adapters (each its own card, each a single bridge committee's verdict); the Avalanche lane needs the fewest forged keys, 2 of its 3 committees. Who can change it: owner() is Aave's governance Executor (updateConfirmations line 125, allow/disallowReceiverBridgeAdapters lines 137-144, validity timestamps line 130), guardian() is a granular guardian contract, and the proxy admin 0xd3cf979e… upgrades the implementation; the same-chain lane (chain 1 through the SameChainAdapter) bypasses bridges and needs no forgery.

### Checks

- The lane list, thresholds and adapter sets were read on the proxy at block 26,590,000; the delivery lines come from the implementation's verified source. The adapters' committees are each card's subject.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
