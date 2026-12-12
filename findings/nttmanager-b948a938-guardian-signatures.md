---
id: nttmanager-b948a938-guardian-signatures
format: 2
title: Lido's wstETH bridge releases locked tokens on forgeable committee keys
status: confirmed
severity: MEDIUM
justification: Forged committee keys release the locked wstETH; the fix needs post-quantum verifiers that do not exist yet.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb948a93827d68a82f6513ad178964da487fe2bd9"
  name: "NttManager"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb948a93827d68a82f6513ad178964da487fe2bd9#code
  proxy_of: "0xc6c1f091450b54af3280cfed790047431bc99bb1"
  copies: 1
  family:
  upgradeable: yes
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 2007514
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum transceiver and raise the threshold, once one exists, or move Wormhole and Axelar to post-quantum keys.
evidence_level: source
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
checks:
- id: mode
  call: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  fn: getMode()(uint8)
  is: 0
  says: the manager locks on send and unlocks on receive
  for:
  - what
- id: token
  call: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  fn: token()(address)
  is: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  says: the manager's token is wstETH
  for:
  - what
- id: symbol
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: symbol()(string)
  is: wstETH
  says: the token is wstETH
  for:
  - what
- id: balance
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  is: '1137482008400000000000'
  says: about 1,137 wstETH sit in the manager
  for:
  - what
  - evidence-1
  - justification
- id: threshold
  call: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  fn: getThreshold()(uint8)
  is: 2
  says: both transceivers must approve a message
  for:
  - what
- id: transceivers
  call: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  fn: getTransceivers()(address[])
  is:
  - '0xa1acc1e6edab281febd91e3515093f1de81f25c0'
  - '0x723aead29acee7e9281c32d11ea4ed0070c41b13'
  says: the manager's two transceivers are the Wormhole and the Axelar one
  for:
  - what
- id: approved
  source: '0xc6c1f091450b54af3280cfed790047431bc99bb1'
  file: ManagerBase.sol
  line: 156
  has: if (!isMessageApproved(digest)) {
  says: the release runs only after the message is approved
  for:
  - what
- id: unlock
  source: '0xc6c1f091450b54af3280cfed790047431bc99bb1'
  file: NttManager.sol
  line: 527
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: a verified message pays the release from the manager's balance
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0xc6c1f091450b54af3280cfed790047431bc99bb1'
  file: ManagerBase.sol
  line: 306
  has: function upgrade(address newImplementation) external onlyOwner {
  says: the manager's owner can upgrade it
  for:
  - upgradeable
  - admin
  - notes
- id: owner
  call: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  fn: owner()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: the manager has an owner that can act
  for:
  - action
  - admin
  - notes
- id: t-core
  call: '0xa1acc1e6edab281febd91e3515093f1de81f25c0'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the Wormhole transceiver checks signatures against the Wormhole core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0xa1acc1e6edab281febd91e3515093f1de81f25c0'
  fn: nttManager()(address)
  is: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
  says: the Wormhole transceiver serves this manager
  for:
  - what
- id: t-verify
  source: '0x3ce1230f39302e62b67bbf2316558f79c25424a2'
  file: WormholeTransceiver.sol
  line: 250
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the Wormhole transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-2
- id: a-gateway
  call: '0x723aead29acee7e9281c32d11ea4ed0070c41b13'
  fn: gateway()(address)
  is: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  says: the Axelar transceiver verifies with the Axelar gateway
  for:
  - what
  - evidence-3
- id: a-approve
  source: '0x87fc4b27385bb4e69a40027931229d74ef4d1943'
  file: AxelarTransceiver.sol
  line: 181
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: the Axelar transceiver accepts a message only after the gateway approves it
  for:
  - what
  - evidence-3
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
  says: a Wormhole message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: paused
  call: '0xb948a93827d68a82f6513ad178964da487fe2bd9'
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
  source: '0xc6c1f091450b54af3280cfed790047431bc99bb1'
  file: ManagerBase.sol
  line: 332
  has: function setTransceiver(address transceiver) external onlyOwner {
  says: the owner can add a transceiver, such as a post-quantum one
  for:
  - action
- id: project
  source: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  file: WstETH.sol
  line: 1003
  has: "SPDX-FileCopyrightText: 2021 Lido <info@lido.fi>"
  says: the wstETH token's verified source names Lido
  for:
  - project
related:
- wormhole-98f3c9e6-guardian-signatures
- axelargatewayproxymultisig-4f449524-operator-quorum
reviews:
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: threshold 2 of 2 transceivers, so both the Wormhole 13-of-19 ecrecover quorum and Axelar's weighted signer set must approve before the locking-mode safeTransfer; owner can upgrade, so MEDIUM fits."
  claims: "ea6f1b9fd113db5b80a11d2553aeaa28774eb54d3d892e143a64664e7904e74c"
---

## What happens

This Wormhole NTT manager holds wstETH users locked to bridge to other chains and releases it on approval. Both transceivers must approve: Wormhole's 13-of-19 ECDSA guardian quorum and Axelar's weighted signer set, so an attacker who forges both committees releases the manager's balance.

## Evidence

- The [manager](https://etherscan.io/address/0xb948a93827d68a82f6513ad178964da487fe2bd9#code) holds about 1,137 wstETH and [pays](https://etherscan.io/address/0xc6c1f091450b54af3280cfed790047431bc99bb1#code) a verified message from its own balance.
- Its [Wormhole transceiver](https://etherscan.io/address/0xa1acc1e6edab281febd91e3515093f1de81f25c0#code) verifies through the [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code), which recovers 13 of 19 guardian signatures with ecrecover.
- Its [Axelar transceiver](https://etherscan.io/address/0x87fc4b27385bb4e69a40027931229d74ef4d1943#code) verifies through the [Axelar gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code).

## Reviewer notes

### Mechanism

wstETH holders call `transfer` on the manager, which locks the token. On the way back, each transceiver verifies its own way: `receiveWormholeMessages` calls `wormhole.parseAndVerifyVM` on the core bridge, and the Axelar transceiver calls `gateway().validateContractCall`. Both deliveries reach the manager, which records each attestation; `getThreshold()` is 2 of 2 transceivers, so both committees must approve a transfer. `executeMsg` then calls `_mintOrUnlockToRecipient`, which in locking mode (`getMode()` 0) `safeTransfer`s wstETH from the manager's balance to the recipient. Transfers above the inbound rate limit are queued and can be completed after the limit's duration, so the limit delays a drain but does not stop it. The core bridge accepts a message when 13 of the 19 current guardians' signatures recover with ecrecover; the Axelar gateway checks its own weighted signer set (both are carded separately). The manager's owner can upgrade it or add transceivers, which is the fix once post-quantum verifiers exist.

### Checks

Read all state at block 26,590,000 with one eth_call per check. getMode() 0 (locking), token() wstETH, balanceOf 1137482008400000000000 (about 1,137 wstETH; the scaffold priced the balance at block), getThreshold() 2, getTransceivers() the Wormhole and Axelar transceivers, isPaused false. The Wormhole transceiver's wormhole() is the core bridge and nttManager() points back; the core bridge's implementation storage is 0x3c3d457f, whose Messages.sol recovers each signature with ecrecover; guardian set 7 is current, holds 19 keys, and quorum(19) is 13. The Axelar transceiver's gateway() is the gateway proxy, whose card covers its signer quorum. The manager's owner is 0x3e40d73e, the Lido DAO Aragon Agent, and ManagerBase.sol lets the owner upgrade and add transceivers. Project: the wstETH token's verified source names Lido, and Lido's deployed-contracts docs list the manager and both transceivers. Rated MEDIUM like the other NTT managers: the owner's setting is the fix, but it needs post-quantum verifiers that do not exist yet.

### History

- 2026-12-11: filed by parithosh:01a25f3a-cd7a from the Wormhole NTT pass of the discover task (#1891).
