---
id: nttmanager-8cc2bc32-rotate-signer-before-migrating
format: 2
title: WUD NTT manager locks its tokens if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x8cc2bc323d5d113ca3d199a416e59da32679c7b7'
  name: NttManager
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8cc2bc323d5d113ca3d199a416e59da32679c7b7#code
  proxy_of: '0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Have the guardians move this manager to another transceiver, or rotate their set, before any guardian's account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the transceiver's receiveMessage is open and gates the unlock (threshold 1); setTransceiver and upgrade are onlyOwner, and the owner acts only on guardian VAAs"
  claims: "2192dd46b0bf0ef222f8e97fa02b41cd4568d80f34a758a38b3c6e665270564d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "58a9e8d8b43eb40e8a30b6487a9f4396923984beaf3655be19c63a347d0944e0"
related: []
unfixed: third-party
checks:
- id: transceivers
  call: '0x8cc2bc323d5d113ca3d199a416e59da32679c7b7'
  fn: getTransceivers()(address[])
  is:
  - '0x7982cb2778971c9c9c22185984cdc963a5f54624'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x8cc2bc323d5d113ca3d199a416e59da32679c7b7'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
- id: t-core
  call: '0x7982cb2778971c9c9c22185984cdc963a5f54624'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: t-verify
  source: '0x9030bf1d3dca1da603ae2e226449dd00c73d38b0'
  file: src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol
  line: 148
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-1
- id: approved
  source: '0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f'
  file: src/NttManager/ManagerBase.sol
  line: 170
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
- id: mode
  call: '0x8cc2bc323d5d113ca3d199a416e59da32679c7b7'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
- id: unlock
  source: '0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f'
  file: src/NttManager/NttManager.sol
  line: 662
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: in locking mode the manager transfers the token it holds to the recipient
  for:
  - what
  - evidence-2
  - whose
- id: symbol
  call: '0x5fdcd48f09fb67de3d202cd854b372aec1100ed5'
  fn: symbol()(string)
  is: WUD
  says: the token is WUD
  for:
  - what
  - evidence-2
- id: balance
  call: '0x5fdcd48f09fb67de3d202cd854b372aec1100ed5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8cc2bc323d5d113ca3d199a416e59da32679c7b7'
  is: '181792938578070800300'
  says: the manager holds 18,179,293,857.81 WUD
  for:
  - evidence-2
  - whose
- id: set-transceiver
  source: '0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f'
  file: src/NttManager/ManagerBase.sol
  line: 361
  has: function setTransceiver(
  says: only the owner can add or replace a transceiver
  for:
  - evidence-3
  - action
- id: upgrade
  source: '0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f'
  file: src/NttManager/ManagerBase.sol
  line: 331
  has: function upgrade(
  says: only the owner can upgrade the manager
  for:
  - upgradeable
  - evidence-3
- id: owner
  call: '0x8cc2bc323d5d113ca3d199a416e59da32679c7b7'
  fn: owner()(address)
  is: '0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f'
  says: the manager's owner is Wormhole's governance executor
  for:
  - what
  - evidence-3
  - justification
  - admin
- id: verify
  source: '0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f'
  file: src/wormhole/Governance.sol
  line: 124
  has: wormhole.parseAndVerifyVM(encodedVM);
  says: the executor acts only after the Wormhole core verifies a guardian message
  for:
  - evidence-3
  - justification
- id: core
  bytecode: '0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the executor code embeds the Wormhole core contract as the verifier it calls
  for:
  - evidence-3
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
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
---

## What happens

This manager holds 18,179,293,857.81 WUD for cross-chain transfers and releases it on a Wormhole attestation. Relayers submit guardian signatures, so a guardian with real code cannot vouch and releases stop. Its owner acts only on those same guardian signatures.

## Evidence

- [WormholeTransceiver](https://etherscan.io/address/0x9030bf1d3dca1da603ae2e226449dd00c73d38b0#code) accepts a message only after the core bridge verifies guardian signatures.
- [The manager](https://etherscan.io/address/0x8cc2bc323d5d113ca3d199a416e59da32679c7b7#code) holds 18,179,293,857.81 WUD and pays it out in locking mode.
- [The owner](https://etherscan.io/address/0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f#code) is Wormhole's governance executor, which acts only on guardian messages.

## Reviewer notes

### Mechanism

The manager's transceiver calls the Wormhole core's parseAndVerifyVM; ManagerBase requires the attestation before NttManager transfers the locked token. The threshold is one Wormhole transceiver. setTransceiver and upgrade are onlyOwner, and the owner is the governance executor, which acts only on a guardian-signed Wormhole message.

### Checks

- getTransceivers/getThreshold at block 26,660,000: 0x7982cb2778971c9c9c22185984cdc963a5f54624; threshold 1
- getMode: 0 (locking); token 0x5fdcd48f09fb67de3d202cd854b372aec1100ed5 (WUD)
- owner() at block 26,660,000: 0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f
- transceiver source: parseAndVerifyVM at line 148; manager source: setTransceiver line 361, upgrade line 331
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.
