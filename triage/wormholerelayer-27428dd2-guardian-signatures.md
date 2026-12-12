---
id: wormholerelayer-27428dd2-guardian-signatures
format: 2
title: Wormhole's relayer delivers arbitrary messages on forgeable guardian signatures
status: candidate
severity: MEDIUM
justification: Forged guardian signatures deliver any payload to receivers that trust the relayer; the fix needs a guardian vote.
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
  basis: escrow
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
  says: the relayer's default delivery provider is 0x7a0a5384, which only quotes fees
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
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/relayer.ts
  says: Wormhole's own SDK lists this address as the Ethereum relayer
  for:
  - project
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec (DeepSeek)"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Wormhole's relayer delivers a message to a receiver when 13 of the 19 guardians sign the delivery VAA. It calls receiveWormholeMessages with the payload and sender the VAA names. A quantum attacker who recovers 13 guardian keys can deliver any message to a receiver that trusts the relayer.

## Evidence

- [deliver](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the delivery VAA before the relayer acts.
- [executeInstruction](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code) calls receiveWormholeMessages on the target address with the payload and sender from the VAA.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

deliver (WormholeRelayerDelivery.sol 58-...) calls getWormhole().parseAndVerifyVM on the encoded delivery VAA (67), checks its emitter is a registered relayer for the source chain, decodes the delivery instruction, checks the target chain and the message keys, then executeDelivery -> executeInstruction (303). That builds receiveWormholeMessages(payload, signedVaas, senderAddress, sourceChain, deliveryHash) (312-318) and calls the target address (326). The receiver decides what the message authorizes; a receiver that trusts this relayer as a sender can be made to execute an arbitrary payload. The relayer itself holds no ETH or priced tokens at the block; the value at stake is in those receivers, not counted in the header. The core bridge accepts a message when 13 of the 19 current guardian keys sign it with ecrecover (Messages.sol 54-56, 93). WormholeRelayerGovernance.submitContractUpgrade (100) runs on a guardian governance VAA and calls _upgradeTo (104), so the same forged quorum can replace the relayer. The fix is a guardian governance vote to move to post-quantum signatures and upgrade the core bridge and this relayer; the default delivery provider 0x7a0a5384 only quotes fees and is not on the release path.

### Checks

- eth_getCode at block 26,600,000: 209 bytes; EIP-1967 implementation 0x90995dbd1aae85872451b50a569de947d34ac4ee; admin slot empty; the implementation has submitContractUpgrade/_upgradeTo in WormholeRelayerGovernance, so upgradeable yes.
- Sourcify: the proxy is SimpleProxy; the implementation is WormholeRelayer.
- getDefaultDeliveryProvider() is 0x7a0a53847776f7e94cc35742971acb2217b0db81; its implementation source is not verified on Sourcify and it only quotes fees.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0; the relayer forwards receiver value, it does not hold it.
- Ruled out: another verifier. deliver's only signature check is getWormhole().parseAndVerifyVM at line 67; the relayer's upgrade path is the same guardian VAA.
- Not enumerated: which receivers trust this relayer and what they release. The card names the delivery path, not the receivers' balances.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
