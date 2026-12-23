---
id: wormholerelayer-27428dd2-rotate-signer-before-migrating
format: 2
title: Wormhole's standard relayer stops delivering if seven guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch there, and only guardians change the
  set.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  name: WormholeRelayer
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x27428dd2d3dd32a4d7f7c497eaaa23130d894911#code
  proxy_of: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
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
impact: liveness
unfixed: third-party
action: Install a new Wormhole guardian set, signed by 13 guardians, before any guardian's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  line: 67
  has: getWormhole().parseAndVerifyVM(encodedDeliveryVAA);
  says: a delivery is acted on only after the Wormhole core verifies it
  for:
  - what
  - evidence-1
- id: deliver
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  line: 312
  has: bytes memory callData = abi.encodeCall(IWormholeReceiver.receiveWormholeMessages, (
  says: the relayer calls the target's receiveWormholeMessages with the payload and sender from the instruction
  for:
  - what
  - evidence-1
- id: core-immutable
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerBase.sol
  line: 39
  has: IWormhole private immutable wormhole_;
  says: the core bridge address is fixed in the implementation's code
  for:
  - evidence-1
  - what
- id: core-address
  bytecode: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the implementation's code embeds the Wormhole core bridge 0x98f3c9e6
  for:
  - evidence-1
- id: upgrade
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerGovernance.sol
  line: 104
  has: _upgradeTo(newImplementation);
  says: a guardian governance VAA can replace the relayer's implementation
  for:
  - evidence-2
  - upgradeable
- id: gov-emitter
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerGovernance.sol
  lines:
  - 198
  - 199
  has: bytes32 governanceContract = getWormhole().governanceContract(); if (vm.emitterAddress != governanceContract) {
  says: governance actions, the upgrade included, need a VAA from the core bridge's governance emitter
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the proxy has no EIP-1967 admin; only the implementation's governance path upgrades it
  for:
  - notes
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/relayer.ts
  says: Wormhole's own SDK lists this address as the Ethereum relayer
  for:
  - project
- id: project-source
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerGovernance.sol
  line: 40
  has: https://github.com/wormhole-foundation/wormhole/blob/main/whitepapers/0002_governance_messaging.md
  says: the implementation's verified source cites the Wormhole Foundation's own repository for its governance messages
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
  note: "tools/verify_card.py, another model, from --prepare: verify (WormholeRelayerDelivery.sol 67), immutable core, governance-only upgrade (104, 198-199) and empty admin slot settle it"
  claims: "ca388b1d344f422515d24d769d756feb0b1ec22daca0469d51fcaa5e5822f00e"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the delivery and governance checks re-run ok, and the project claim (wormhole) is now backed by a re-run source check citing the Wormhole Foundation's own repository in the verified implementation. No other finding here covers this issue."
  claims: "8851297d2890c35ef53f53d3b126886fd6ff73d45911b4f9e307a4e37178dfd9"
related:
- wormholerelayer-27428dd2-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Wormhole's standard relayer delivers a message to its receiver only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures, sent by delivery providers. A guardian with real code recovers nothing there and upgrades need the same signatures, so seven such guardians stop every delivery.

## Evidence

- [deliver](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code) calls the receiver only after the Wormhole core, fixed in its code, verifies 13 of 19 guardians' ECDSA signatures.
- Its [governance](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code), upgrades included, takes only messages the current guardians sign; [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.

## Reviewer notes

### Mechanism

deliver (WormholeRelayerDelivery.sol 58-132) has the immutable Wormhole core (WormholeRelayerBase.sol 39) verify the delivery message (67), checks the registered relayer emitter, then calls receiveWormholeMessages on the target (312-332). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch. Governance, upgrades included, runs only on a message from the core's governance emitter (WormholeRelayerGovernance.sol 104, 198-199); new guardian sets need the current set (Governance.sol 79, 197-199). Delivery providers submit, so a guardian's code never runs to vouch; seven guardians with code leave 12, below 13, and no delivery, set change or upgrade passes again.

### Checks

- eth_getCode at block 26,660,000: 209 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x90995dbd1aae85872451b50a569de947d34ac4ee
- EIP-1967 admin slot empty and upgradeable is yes, by the upgrade path the checks cite
- Sourcify/Blockscout/Routescan for 0x27428dd2d3dd32a4d7f7c497eaaa23130d894911: verified, name SimpleProxy
- Sourcify/Blockscout/Routescan for 0x90995dbd1aae85872451b50a569de947d34ac4ee: verified, name WormholeRelayer
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The proxy's EIP-1967 admin slot is empty; upgrades run only through a signed governance message.
- The relayer holds nothing; what stops is every delivery to Ethereum receivers that use it.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-22: team name backed by a re-run check (#4199).
