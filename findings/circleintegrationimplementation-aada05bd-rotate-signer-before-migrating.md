---
id: circleintegrationimplementation-aada05bd-rotate-signer-before-migrating
format: 2
title: Wormhole's USDC integration stops redeeming if seven guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xaada05bd399372f0b0463744c09113c137636f6a'
  name: CircleIntegrationImplementation
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xaada05bd399372f0b0463744c09113c137636f6a#code
  proxy_of: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Install a new Wormhole guardian set, signed by 13 guardians, before any guardian's account takes real code.
evidence_level: source
checks:
- id: core
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the integration verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 197
  has: wormhole().parseAndVerifyVM(encodedMessage);
  says: a redemption is acted on only after the Wormhole core verifies the message
  for:
  - what
  - evidence-1
- id: caller
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 174
  has: require(addressToBytes32(msg.sender) == depositInfo.mintRecipient, "caller must be mintRecipient");
  says: the message's mint recipient submits the redemption
  for:
  - what
  - evidence-1
  - justification
- id: mint
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 185
  has: bool success = circleTransmitter().receiveMessage(params.circleBridgeMessage, params.circleAttestation);
  says: the integration passes the Circle message and attestation to Circle's transmitter
  for:
  - what
- id: with-caller
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 107
  has: nonce = circleBridge.depositForBurnWithCaller(
  says: sending integrations burn USDC naming the target integration as Circle's caller
  for:
  - what
  - evidence-3
- id: t-caller
  source: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  file: MessageTransmitter.sol
  line: 3420
  has: if (_msg._destinationCaller() != bytes32(0)) {
  says: Circle's transmitter lets only the named caller receive such a message
  for:
  - what
  - evidence-3
- id: upgrade
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegrationGovernance.sol
  line: 139
  has: _upgradeTo(newImplementation);
  says: a guardian governance VAA can replace the integration's implementation
  for:
  - evidence-2
  - upgradeable
- id: gov-emitter
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegrationGovernance.sol
  lines:
  - 193
  - 194
  has: require(vm.emitterAddress == governanceContract(), "invalid governance contract");
  says: governance VAAs must come from Wormhole's governance emitter, verified by the same core bridge
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xaada05bd399372f0b0463744c09113c137636f6a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no proxy admin key is set
  for:
  - notes
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/circle.ts
  says: Wormhole's own SDK lists this address as the Ethereum Circle integration
  for:
  - project
- id: project-source
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 7
  has: import {IWormhole} from "wormhole/interfaces/IWormhole.sol";
  says: the implementation's verified source is built on Wormhole's own package
  for:
  - project
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover and compares it with the guardian at its index
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - what
  - action
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - justification
  - action
  - evidence-2
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - justification
  - action
  - evidence-2
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by an account that is not a guardian
  for:
  - justification
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: caller (CircleIntegration.sol 174) makes the mint recipient submit; ecdsa, quorum 13/19 and current-only settle that guardians alone sign and rotate"
  claims: "eec353778f04c831e4d62d7fb08e5d900f0f67eaabfd539051a5b2fffcb8a33c"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim still holds at block 26,660,000: the redemption, verification, upgrade and quorum checks all re-run ok, and the project claim (wormhole) is now backed by a re-run source check naming Wormhole's own package in the verified implementation, not only the prior ref. No other finding at this address covers the same issue (PQ-5 is a different pattern)."
  claims: "590c6998a3c361343c7fa8100ae49c3da570b33b24aa4a85533682b97ddb19e1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "e0c187ef2d448ff729a52d3a6f22ed70d0b54061a30fe467695363007a24d491"
related:
- circleintegrationimplementation-aada05bd-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Wormhole's Circle integration redeems USDC that Circle lets only it receive, with a message 13 of 19 guardians signed with ECDSA, which the recipient submits. A guardian with real code recovers nothing there and upgrades need the same signatures, so seven such guardians strand those transfers.

## Evidence

- [redeemTokensWithPayload](https://etherscan.io/address/0x37f26277b1927c6bedbd94e5c21c337a706af31c#code) needs the Wormhole core to verify 13 of 19 guardians' ECDSA signatures, and the recipient submits it.
- Its [upgrades](https://etherscan.io/address/0x37f26277b1927c6bedbd94e5c21c337a706af31c#code) take only a governance message the current guardians sign; [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.
- Sending integrations name this contract as the only caller that can redeem at [Circle's transmitter](https://etherscan.io/address/0x0a992d191deec32afe36203ad87d7d289a738f81#code).

## Reviewer notes

### Mechanism

redeemTokensWithPayload (CircleIntegration.sol 158-190) requires the caller to be the message's mint recipient (174), has the Wormhole core verify the message (197) and then receives the Circle message (185). Sending integrations burn with the target integration as Circle's destination caller (107), and Circle's transmitter lets only that caller receive (3420), so these transfers have no other way in. The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch. Upgrades and emitter registrations take only a governance message verified the same way (CircleIntegrationGovernance.sol 139, 193-194); new guardian sets need the current set (Governance.sol 79, 197-199). Relayers or recipients submit, so a guardian's code never runs to vouch; seven guardians with code leave 12, below 13.

### Checks

- eth_getCode at block 26,660,000: 177 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x37f26277b1927c6bedbd94e5c21c337a706af31c
- EIP-1967 admin slot empty and upgradeable is yes, by the upgrade path the checks cite
- Sourcify/Blockscout/Routescan for 0xaada05bd399372f0b0463744c09113c137636f6a: verified, name CircleIntegrationProxy
- Sourcify/Blockscout/Routescan for 0x37f26277b1927c6bedbd94e5c21c337a706af31c: verified, name CircleIntegrationImplementation
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The proxy's EIP-1967 admin slot is empty; upgrades run only through a signed governance message.
- The integration holds no USDC at the block; what waits is USDC burned on other chains for this contract to redeem.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: justification corrected in review: the mint recipient submits the redemption, not a relayer; the guardians still cannot vouch there.
- 2026-12-22: team name backed by a re-run check (#4199).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.
