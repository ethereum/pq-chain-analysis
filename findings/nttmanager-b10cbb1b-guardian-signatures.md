---
id: nttmanager-b10cbb1b-guardian-signatures
format: 2
title: Ternoa's Capsule Coin bridge releases locked supply on forgeable keys
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures release locked CAPS; the fix needs a post-quantum verifier that does not exist yet.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0"
  name: "NttManager"
  project: ternoa
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0#code
  proxy_of: "0x75e5327d8a2e601b7186ec1f5faef9596fc92310"
  copies: 1
  family:
  upgradeable: yes
  admin: "0x0a08a4de7f3e06d050ccc451c6a051f8069c1f7c"
value:
  usd:
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum transceiver and raise the threshold, once one exists, or move Wormhole to post-quantum guardian keys.
evidence_level: source
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
checks:
- id: mode
  call: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  fn: getMode()(uint8)
  is: 0
  says: the manager locks on send and unlocks on receive
  for:
  - what
- id: token
  call: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  fn: token()(address)
  is: '0x03be5c903c727ee2c8c4e9bc0acc860cca4715e2'
  says: the manager's token is CAPS
  for:
  - what
- id: symbol
  call: '0x03be5c903c727ee2c8c4e9bc0acc860cca4715e2'
  fn: symbol()(string)
  is: CAPS
  says: the token is CAPS
  for:
  - what
- id: balance
  call: '0x03be5c903c727ee2c8c4e9bc0acc860cca4715e2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  is: '236422775706667780000000000'
  says: about 236.4 million CAPS sit in the manager
  for:
  - what
  - evidence-1
  - justification
- id: supply
  call: '0x03be5c903c727ee2c8c4e9bc0acc860cca4715e2'
  fn: totalSupply()(uint256)
  is: '2500000000000000000000000000'
  says: the manager holds about 9.5% of the 2.5 billion CAPS supply
  for:
  - what
  - justification
- id: threshold
  call: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's approval approves a message
  for:
  - what
- id: transceivers
  call: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  fn: getTransceivers()(address[])
  is:
  - '0xc455603cc6d4ae566940bf093630ce0c4c50ce57'
  says: the manager has one transceiver, the Wormhole one
  for:
  - what
- id: approved
  source: '0x75e5327d8a2e601b7186ec1f5faef9596fc92310'
  file: ManagerBase.sol
  line: 165
  has: if (!isMessageApproved(digest)) {
  says: the release runs only after the message is approved
  for:
  - what
- id: unlock
  source: '0x75e5327d8a2e601b7186ec1f5faef9596fc92310'
  file: NttManager.sol
  line: 634
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: a verified message pays the release from the manager's balance
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0x75e5327d8a2e601b7186ec1f5faef9596fc92310'
  file: ManagerBase.sol
  lines: [323, 326]
  has: function upgrade( address newImplementation ) external onlyOwner {
  says: the manager's owner can upgrade it
  for:
  - upgradeable
  - admin
  - notes
- id: owner
  call: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  fn: owner()(address)
  is: '0x0a08a4de7f3e06d050ccc451c6a051f8069c1f7c'
  says: the manager has an owner that can act
  for:
  - action
  - admin
  - notes
- id: t-core
  call: '0xc455603cc6d4ae566940bf093630ce0c4c50ce57'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver checks signatures against the Wormhole core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0xc455603cc6d4ae566940bf093630ce0c4c50ce57'
  fn: nttManager()(address)
  is: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  says: the transceiver serves this manager
  for:
  - what
- id: t-verify
  source: '0x9eae7543665084dff0766b963aeb1be222c0c241'
  file: WormholeTransceiver.sol
  line: 250
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-2
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - notes
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: paused
  call: '0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0'
  fn: isPaused()(bool)
  is: false
  says: the manager is not paused, so executeMsg can release tokens
  for:
  - what
  - notes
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
  - evidence-2
- id: set-transceiver
  source: '0x75e5327d8a2e601b7186ec1f5faef9596fc92310'
  file: ManagerBase.sol
  lines: [353, 356]
  has: function setTransceiver( address transceiver ) external onlyOwner {
  says: the owner can add a transceiver, such as a post-quantum one
  for:
  - action
- id: project
  source: '0x03be5c903c727ee2c8c4e9bc0acc860cca4715e2'
  file: contracts/CapsuleCoin.sol
  line: 8
  has: Capsule Coin is the ERC20 token for the Ternoa platform
  says: the token's verified source names Ternoa
  for:
  - project
related:
- wormhole-98f3c9e6-guardian-signatures
reviews:
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: locking mode safeTransfers CAPS from the manager balance on one Wormhole transceiver approval, core bridge quorum 13 of 19 ecrecover; owner can upgrade, so MEDIUM fits."
  claims: "18d0e4cfd1e3fa4e3a26cee37c3a8582c4c2d359dbffda15849010d419eba55a"
---

## What happens

This Wormhole NTT manager holds Capsule Coin users locked to bridge to other chains and releases CAPS on a message its one Wormhole transceiver approves. Wormhole accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys releases the manager's whole balance.

## Evidence

- The [manager](https://etherscan.io/address/0xb10cbb1bfb14e5eae25ed50fa57cbb5f3f3475e0#code) holds about 236.4 million CAPS, some 9.5% of the [supply](https://etherscan.io/address/0x03be5c903c727ee2c8c4e9bc0acc860cca4715e2#code), and [pays](https://etherscan.io/address/0x75e5327d8a2e601b7186ec1f5faef9596fc92310#code) a verified message from its own balance.
- Its [transceiver](https://etherscan.io/address/0xc455603cc6d4ae566940bf093630ce0c4c50ce57#code) accepts a message only after the [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ecrecover.

## Reviewer notes

### Mechanism

CAPS holders call `transfer` on the manager, which locks the token. On the way back, `receiveWormholeMessages` on the transceiver calls `wormhole.parseAndVerifyVM` and delivers the payload to the manager, which records the attestation. `getThreshold()` is 1 and `getTransceivers()` lists only this transceiver, so one Wormhole message approves a transfer. `executeMsg` then calls `_mintOrUnlockToRecipient`, which in locking mode (`getMode()` 0) `safeTransfer`s CAPS from the manager's balance to the recipient. Transfers above the inbound rate limit are queued and can be completed after the limit's duration, so the limit delays a drain but does not stop it. The core bridge accepts a message when signatures from 13 of the 19 current guardians recover with ecrecover (its own card covers the core bridge). The manager's owner can upgrade it or add transceivers, which is the fix once a post-quantum verifier exists.

### Checks

Read all state at block 26,590,000 with one eth_call per check. getMode() 0 (locking), token() CAPS, symbol CAPS, balanceOf 236422775706667780000000000, totalSupply 2500000000000000000000000000 (about 9.5% of supply held; unpriced), getThreshold() 1, getTransceivers() the one Wormhole transceiver, isPaused false. The transceiver's wormhole() is the core bridge and nttManager() points back; the core bridge's implementation storage is 0x3c3d457f, whose Messages.sol recovers each signature with ecrecover; guardian set 7 is current, holds 19 keys, and quorum(19) is 13. The manager's owner is 0x0a08a4de, and ManagerBase.sol lets the owner upgrade and add transceivers. Project: the token's verified source says Capsule Coin is the ERC20 token for the Ternoa platform. Rated MEDIUM like the other NTT managers: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-11: filed by parithosh:01a25f3a-cd7a from the Wormhole NTT pass of the discover task (#1891).
