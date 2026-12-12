---
id: circleintegrationimplementation-aada05bd-guardian-signatures
format: 2
title: Wormhole's CCTP integration mints USDC on two forgeable quorums
status: candidate
severity: MEDIUM
justification: Minting needs a Wormhole guardian quorum and a Circle attestation, both ECDSA; forging both mints USDC.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xaada05bd399372f0b0463744c09113c137636f6a"
  name: "CircleIntegrationImplementation"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaada05bd399372f0b0463744c09113c137636f6a#code
  proxy_of: "0x37f26277b1927c6bedbd94e5c21c337a706af31c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians and Circle's attesters to post-quantum signatures and upgrade both verifiers to check them.
evidence_level: source
checks:
- id: verify
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 197
  has: wormhole().parseAndVerifyVM(encodedMessage);
  says: the integration has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: pair
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  lines:
  - 178
  - 182
  has: verifyCircleMessage(
  says: the Circle message must match the VAA's source domain, target domain and nonce
  for:
  - what
  - evidence-2
- id: mint
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 185
  has: bool success = circleTransmitter().receiveMessage(params.circleBridgeMessage, params.circleAttestation);
  says: the integration calls Circle's transmitter with the attestation to mint
  for:
  - what
  - evidence-2
  - justification
- id: core
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the integration verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: transmitter
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: circleTransmitter()(address)
  is: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  says: the integration mints through Circle's MessageTransmitter
  for:
  - what
  - evidence-2
- id: domain
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: localDomain()(uint32)
  is: '0'
  says: the integration's Circle domain is Ethereum's
  for:
  - what
  - notes
- id: upgrade
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegrationGovernance.sol
  line: 139
  has: _upgradeTo(newImplementation);
  says: a guardian governance VAA can replace the integration's implementation
  for:
  - upgradeable
  - action
  - notes
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-3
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
  - evidence-3
  - justification
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/circle.ts
  says: Wormhole's own SDK lists this address as the Ethereum Circle integration
  for:
  - project
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec (DeepSeek)"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related:
- messagetransmitter-0a992d19-attester-committee
---

## What happens

Wormhole's Circle integration mints USDC when a Wormhole guardian quorum verifies the transfer message and Circle's transmitter accepts the matching attestation. Forging either quorum alone does not mint; a quantum attacker who forges both can mint USDC to itself.

## Evidence

- [redeemTokensWithPayload](https://etherscan.io/address/0x37f26277b1927c6bedbd94e5c21c337a706af31c#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the Wormhole message before the integration acts.
- The same function checks the Circle message pair and calls [Circle's MessageTransmitter](https://etherscan.io/address/0x0a992d191deec32afe36203ad87d7d289a738f81) with the attestation to mint.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians; Circle's transmitter checks its own attester quorum.

## Reviewer notes

### Mechanism

redeemTokensWithPayload (CircleIntegration.sol 158-190) calls verifyWormholeRedeemMessage (192-...), which calls wormhole().parseAndVerifyVM (197), requires the message to come from a registered integration (verifyEmitter), and consumes its hash. It then decodes the payload, requires the caller to be the mintRecipient (174), requires the Circle message's source domain, target domain and nonce to match the VAA (178-182), and calls circleTransmitter().receiveMessage(circleBridgeMessage, circleAttestation) (185), which mints the token when Circle's attestation is valid. The integration's outgoing transfer path is not cited. The core bridge accepts a message when 13 of the 19 current guardian keys sign it with ecrecover (Messages.sol 54-56, 93). CircleIntegrationGovernance.upgradeContract (118) runs on a guardian governance VAA and calls _upgradeTo (139), so the same forged quorum can replace the integration. The Circle transmitter's attester quorum is a separate card (messagetransmitter-0a992d19-attester-committee); this card covers the Wormhole guardian half of the conjunction. The integration is upgradeable by guardian governance; the guardians and Circle's attesters must both move to post-quantum signatures.

### Checks

- eth_getCode at block 26,600,000: 177 bytes; EIP-1967 implementation 0x37f26277b1927c6bedbd94e5c21c337a706af31c; admin slot empty; the implementation has upgradeContract/_upgradeTo in CircleIntegrationGovernance, so upgradeable yes.
- Sourcify: the proxy is CircleIntegrationProxy; the implementation is CircleIntegrationImplementation.
- wormhole() is 0x98f3c9e6e3face36baad05fe09d375ef1464288b; circleTransmitter() is 0x0a992d191deec32afe36203ad87d7d289a738f81; localDomain() is 0.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0; the USDC a forged pair could mint is not held by this address and is not counted.
- Ruled out: another Wormhole verifier. verifyWormholeRedeemMessage's only signature check is parseAndVerifyVM at 197.
- Not read: the Circle transmitter's attestation check; it is in 0x0a992d19, carded separately. The integration's outgoing token list was not read.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
