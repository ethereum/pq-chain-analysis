---
id: wormholerelayer-27428dd2-guardian-signatures
format: 2
title: Wormhole's relayer delivers arbitrary messages on forgeable guardian signatures
status: confirmed
severity: HIGH
justification: "Forged guardian keys deliver any payload to receivers that trust it; only 13 of the 19 guardians can sign the fix."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x27428dd2d3dd32a4d7f7c497eaaa23130d894911"
  name: "WormholeRelayer"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0x27428dd2d3dd32a4d7f7c497eaaa23130d894911#code
  proxy_of: "0x90995dbd1aae85872451b50a569de947d34ac4ee"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge and this relayer to check them.
evidence_level: source
checks:
- id: verify
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  line: 67
  has: getWormhole().parseAndVerifyVM(encodedDeliveryVAA);
  says: the relayer has the core bridge verify the delivery VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: deliver
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  line: 312
  has: bytes memory callData = abi.encodeCall(IWormholeReceiver.receiveWormholeMessages, (
  says: the relayer calls the target's receiveWormholeMessages with the payload and sender from the instruction
  for:
  - what
  - evidence-2
- id: call
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  line: 326
  has: (success, results.additionalStatusInfo) = returnLengthBoundedCall(
  says: the relayer executes that call on the target address named in the VAA
  for:
  - what
  - evidence-2
  - justification
- id: upgrade
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerGovernance.sol
  line: 104
  has: _upgradeTo(newImplementation);
  says: a guardian governance VAA can replace the relayer's implementation
  for:
  - upgradeable
  - action
  - notes
- id: provider
  call: '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  fn: getDefaultDeliveryProvider()(address)
  is: '0x7a0a53847776f7e94cc35742971acb2217b0db81'
  says: the relayer's default delivery provider is 0x7a0a5384, which deliver does not consult
  for:
  - what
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
- id: impl
  storage: '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000090995dbd1aae85872451b50a569de947d34ac4ee'
  says: the proxy runs implementation 0x90995dbd
  for:
  - proxy_of
  - notes
- id: admin-slot
  storage: '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the proxy has no EIP-1967 admin; only the implementation's governance path upgrades it
  for:
  - upgradeable
  - notes
- id: core-immutable
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerBase.sol
  line: 39
  has: IWormhole private immutable wormhole_;
  says: the core bridge address is fixed in the implementation's code
  for:
  - what
  - action
  - notes
- id: core-address
  bytecode: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the implementation's code embeds the Wormhole core bridge 0x98f3c9e6
  for:
  - what
  - evidence-1
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-3
- id: quorum-19
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of 19 guardian signatures
  for:
  - what
  - evidence-3
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - evidence-3
- id: gset-keys
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - what
  - evidence-3
- id: emitter
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  lines:
  - 73
  - 74
  has: bytes32 registeredWormholeRelayer = getRegisteredWormholeRelayerContract(vm.emitterChainId); if (vm.emitterAddress
    != registeredWormholeRelayer) {
  says: a delivery VAA must come from the relayer registered for its source chain
  for:
  - notes
- id: registered-bsc
  call: '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  fn: getRegisteredWormholeRelayerContract(uint16)(bytes32)
  args:
  - '4'
  is: '0x00000000000000000000000027428dd2d3dd32a4d7f7c497eaaa23130d894911'
  says: a relayer is registered for at least one other chain (BNB Chain, Wormhole id 4), so the emitter check can be met
  for:
  - notes
- id: replay
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol
  line: 269
  has: if(getDeliverySuccessState().deliverySuccessBlock[vaaInfo.deliveryVaaHash] != 0) {
  says: a delivery VAA executes successfully only once
  for:
  - notes
- id: gov-emitter
  source: '0x90995dbd1aae85872451b50a569de947d34ac4ee'
  file: contracts/relayer/wormholeRelayer/WormholeRelayerGovernance.sol
  lines:
  - 198
  - 199
  has: bytes32 governanceContract = getWormhole().governanceContract(); if (vm.emitterAddress != governanceContract) {
  says: governance actions, the upgrade included, need a VAA from the core bridge's governance emitter
  for:
  - action
  - justification
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27428dd2d3dd32a4d7f7c497eaaa23130d894911'
  is: 0
  says: the relayer holds no ETH; receiver value comes from the deliverer's msg.value
  for:
  - notes
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/relayer.ts
  says: Wormhole's own SDK lists this address as the Ethereum relayer
  for:
  - project
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deliver verifies the VAA via the immutable core bridge (Delivery.sol:67), ECDSA 13-of-19 guardian quorum (Messages.sol:54,93), then calls receiveWormholeMessages (312-332)"
  claims: "1f4eab1733a7eb6b77067df273e204c5e36ce90c7c5af4ac03559177db28c7df"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 21 checks re-ran ok at block 26,600,000 (1 written-record check skipped): deliver calls receivers on a delivery VAA signed by a guardian quorum; upgrade only on governance VAA, fix needs 13 of 19"
  claims: "377dc54c43aba0ed5cc062b4bb677ced63984862c3c3097ff8653c88b63ca88d"
related: []
---

## What happens

Wormhole's relayer delivers a message to a receiver when 13 of the 19 guardians sign the delivery VAA. It calls receiveWormholeMessages with the payload and sender the VAA names. A quantum attacker who recovers 13 guardian keys can deliver any message to a receiver that trusts the relayer.

## Evidence

- [deliver](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b), fixed in its code, verify the delivery VAA before the relayer acts.
- [executeInstruction](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code) calls receiveWormholeMessages on the target address with the payload and sender from the VAA.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

deliver (WormholeRelayerDelivery.sol 58-132) calls parseAndVerifyVM on the immutable core bridge (67), requires the emitter to be the relayer registered for the source chain (73-76), decodes the instruction, requires msg.value to cover receiver value and refund (113-118), the target chain to be Ethereum (121) and the message keys to match the extra VAAs (126). executeDelivery skips a hash already delivered successfully (269), then executeInstruction calls receiveWormholeMessages on the target with the instruction's payload, senderAddress and source chain (312-332). There is no pause, cap or rate limit. A forger with 13 guardian keys signs a delivery VAA as a registered relayer emitter and makes any receiver that trusts this relayer and the named sender act on any payload. Receiver value comes from the deliverer's msg.value, not from the relayer. Governance (upgrade, register a chain, set the default provider) runs only on a VAA from the core bridge's governance emitter (WormholeRelayerGovernance.sol 182-211), signed by the same guardians; there is no admin key. The fix is post-quantum guardian keys and an upgraded core bridge. Rated HIGH (step 3; the owner's census session, 2026-12-26): 13 of the 19 independent guardians must sign it.

### Checks

- eth_getCode at block 26,600,000: 209 bytes; EIP-1967 implementation 0x90995dbd (check impl); admin slot empty (check admin-slot); upgrade only through submitContractUpgrade on a governance VAA (checks upgrade, gov-emitter).
- Sourcify: the proxy is SimpleProxy (a plain ERC1967Proxy with no admin function); the implementation is WormholeRelayer.
- The implementation's code embeds core bridge 0x98f3c9e6 (check core-address), set as an immutable (check core-immutable); the core bridge runs 0x3c3d457f with guardian set 7, 19 keys, no expiry, quorum 13.
- getRegisteredWormholeRelayerContract(4) is this address; (1) is unset, so Solana deliveries are refused.
- getDefaultDeliveryProvider() is 0x7a0a5384; deliver does not read it.
- value at block 26,600,000: ETH balance 0 (check eth) and 0 priced tokens; the implementation has no token transfer code, so it releases no token it could hold. Nothing is held: the value at stake is in receivers, not counted.
- Ruled out: another verifier. deliver's only signature check is parseAndVerifyVM at line 67.
- Not enumerated: which receivers trust this relayer and what they hold. The card names the delivery path, not the receivers.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: independent read for #2178: read the delivery path and governance from verified source, the proxy slots, the ETH balance, the core bridge, guardian set 7 and the relayer registration at the block; set value basis to held (nothing held, receivers not enumerated).
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): only 13 of the 19 guardians together can sign the fix.
