---
id: hashflowwormholemessenger-0a09b370-guardian-signatures
format: 2
title: Hashflow's Wormhole messenger fills pool trades on forgeable guardian keys
status: candidate
severity: LOW
justification: A forged trade message pays out a pool's tokens; its owner alone can switch the verifier it trusts.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-14
block: 26627000
contract:
  address: "0x0a09b370950f69adc4c2fbf8677c7b0047599c9f"
  name: "HashflowWormholeMessenger"
  project: hashflow
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a09b370950f69adc4c2fbf8677c7b0047599c9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xac6a83b29e5ff66fd558171ead7ed9d619b055d0"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Point the messenger at a post-quantum verifier once Wormhole has one, or have pools revoke it until then.
evidence_level: source
checks:
- id: core
  call: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  fn: wormholeEndpoint()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the messenger verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  file: contracts/xchain/HashflowWormholeMessenger.sol
  line: 208
  has: ) = IWormhole(wormholeEndpoint).parseAndVerifyVM(encodedVM);
  says: wormholeReceive starts by having the core bridge verify the message's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: remote
  source: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  file: contracts/xchain/HashflowWormholeMessenger.sol
  line: 229
  has: authorizedRemote == vm.emitterAddress,
  says: the message must come from the Hashflow messenger registered for its source chain
  for:
  - notes
- id: chain-6
  call: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  fn: wormholeChainIdToHChainId(uint16)(uint16)
  args:
  - 6
  is: '4'
  says: a source chain is configured for Wormhole chain 6, so the emitter guard names a messenger a forger can sign as
  for:
  - notes
- id: fill
  source: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  file: contracts/xchain/HashflowWormholeMessenger.sol
  line: 308
  has: IHashflowRouter(router).fillXChain(fillMessage);
  says: the messenger passes the trade in the message to Hashflow's router to fill
  for:
  - what
  - evidence-2
- id: router
  call: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  fn: router()(address)
  is: '0x55084ee0fef03f14a305cd24286359a35d735151'
  says: the messenger fills through Hashflow's router
  for:
  - what
  - evidence-2
- id: router-messenger
  source: '0x55084ee0fef03f14a305cd24286359a35d735151'
  file: contracts/HashflowRouter.sol
  line: 321
  has: authorizedXChainMessengersByPool[fillMessage.dstPool][_msgSender()],
  says: the router fills only for a pool that authorized this messenger
  for:
  - what
  - evidence-2
  - notes
- id: router-pay
  source: '0x55084ee0fef03f14a305cd24286359a35d735151'
  file: contracts/HashflowRouter.sol
  line: 346
  has: IHashflowPool(fillMessage.dstPool).fillXChain(
  says: the router has that pool send the message's quote token and amount to its trader
  for:
  - what
  - evidence-2
  - justification
- id: switch
  source: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  file: contracts/xchain/HashflowWormholeMessenger.sol
  line: 42
  has: function updateWormhole(address wormhole) external override onlyOwner {
  says: the owner can change the verifier the messenger trusts
  for:
  - justification
  - action
  - notes
- id: owner
  call: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  fn: owner()(address)
  is: '0xac6a83b29e5ff66fd558171ead7ed9d619b055d0'
  says: the owner is 0xac6a83b2
  for:
  - notes
- id: withdraw
  source: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  file: contracts/xchain/HashflowXChainMessengerBase.sol
  line: 50
  has: payable(_msgSender()).sendValue(address(this).balance);
  says: the ETH the messenger holds is its owner's to withdraw
  for:
  - whose
- id: project
  source: '0x0a09b370950f69adc4c2fbf8677c7b0047599c9f'
  file: contracts/xchain/HashflowWormholeMessenger.sol
  line: 16
  has: contract HashflowWormholeMessenger is
  says: the verified source names Hashflow
  for:
  - project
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
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-3
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '7'
  says: guardian set 7 is current
  for:
  - notes
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-3
sources:
- who: "skylenet:T-01a27399-ba69-7178-b9dc-3cdc48becc09"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

Hashflow's Wormhole messenger fills cross-chain trades: once 13 of Wormhole's 19 guardians sign a trade message with ECDSA, Hashflow's router has the named pool pay the trader. A quantum attacker with 13 guardian keys can sign trades that pay out any pool that authorized this messenger.

## Evidence

- [wormholeReceive](https://etherscan.io/address/0x0a09b370950f69adc4c2fbf8677c7b0047599c9f#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the message, then passes its trade to the router.
- [Hashflow's router](https://etherscan.io/address/0x55084ee0fef03f14a305cd24286359a35d735151#code) has the message's pool send its quote token and amount to the trader, if that pool authorized the messenger.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

wormholeReceive (HashflowWormholeMessenger.sol 199-311) is permissionless. It calls parseAndVerifyVM on wormholeEndpoint (208), maps the emitter chain to a Hashflow chain (217-221), requires the emitter to be the registered remote messenger (223-231), decodes the trade, requires this chain as destination and, when set, the permissioned relayer as caller, and calls the router's fillXChain (308). The router (HashflowRouter.sol 316-360) requires the destination pool to have authorized this messenger (321) and the source pool as a peer (325-328), then calls the pool's fillXChain, which sends quoteToken to dstTrader (346). A forger signs a trade as a registered remote messenger with an authorized source pool and drains the destination pool's quote tokens. The owner can call updateWormhole (42) to trust another endpoint, and each pool can revoke the messenger on the router; neither needs the guardians.

### Checks

- eth_getCode at block 26,627,000: 11,232 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,627,000: 0xac6a83b29e5ff66fd558171ead7ed9d619b055d0
- Sourcify/Blockscout/Routescan for 0x0a09b370950f69adc4c2fbf8677c7b0047599c9f: verified, name HashflowWormholeMessenger
- value at block 26,627,000: 0.00 ETH + 0 priced tokens = $1
- Remotes read for Wormhole chains 1, 4, 5, 6, 23, 24 and 30: each maps to a Hashflow chain and a registered messenger.
- The router at 0x55084ee0 is verified on Sourcify as HashflowRouter.
- Rated LOW: one known operator, the owner, can switch the endpoint, and pools can revoke the messenger.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26627000.
- 2026-12-14: filed for #2554 against Sourcify source and the node at the block.

### Questions

- Which Hashflow pools on Ethereum have authorized this messenger, and what do they hold? Only the router's UpdateXChainMessengerAuthorization logs show them, over a range wider than one allowed window. This decides the impact (funds-loss if any authorized pool holds tokens).
