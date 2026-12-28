---
id: nttmanager-c072b1ae-rotate-signer-before-migrating
format: 2
title: W NTT manager stops minting if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xc072b1aef336edde59a049699ef4e8fa9d594a48'
  name: NttManager
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc072b1aef336edde59a049699ef4e8fa9d594a48#code
  proxy_of: '0x1a4f1a790f23ffb9772966cb6f36dcd658033e13'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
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
  note: "tools/verify_card.py, another model, from --prepare: the transceiver's receiveMessage is open and gates the mint (threshold 1); setTransceiver and upgrade are onlyOwner, and the owner acts only on guardian VAAs"
  claims: "8e3a2b689c3ae2fff74c041c06d49162354304a369e45fe483c1107b99185979"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "893c92f3f70be707641cab09f242d0198d8c7405eb63d80fd09a3f664ea1e6c6"
related: []
unfixed: third-party
checks:
- id: transceivers
  call: '0xc072b1aef336edde59a049699ef4e8fa9d594a48'
  fn: getTransceivers()(address[])
  is:
  - '0xdb55492d7190d1bae8acbe03911c4e3e7426870c'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: threshold
  call: '0xc072b1aef336edde59a049699ef4e8fa9d594a48'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
- id: t-core
  call: '0xdb55492d7190d1bae8acbe03911c4e3e7426870c'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: t-verify
  source: '0x6883bdb0694751de1545a1057c25b0f4fcc0443d'
  file: src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol
  line: 246
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-1
- id: approved
  source: '0x1a4f1a790f23ffb9772966cb6f36dcd658033e13'
  file: src/NttManager/ManagerBase.sol
  line: 156
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
- id: mode
  call: '0xc072b1aef336edde59a049699ef4e8fa9d594a48'
  fn: getMode()(uint8)
  is: 1
  says: the manager mints tokens on inbound transfers
  for:
  - what
- id: mint
  source: '0x1a4f1a790f23ffb9772966cb6f36dcd658033e13'
  file: src/NttManager/NttManager.sol
  line: 530
  has: INttToken(token).mint(recipient, untrimmedAmount);
  says: an approved inbound message mints the token to the recipient
  for:
  - what
  - evidence-2
- id: symbol
  call: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  fn: symbol()(string)
  is: W
  says: the token is W
  for:
  - what
  - evidence-2
- id: set-transceiver
  source: '0x1a4f1a790f23ffb9772966cb6f36dcd658033e13'
  file: src/NttManager/ManagerBase.sol
  line: 332
  has: function setTransceiver(
  says: only the owner can add or replace a transceiver
  for:
  - evidence-3
  - action
- id: upgrade
  source: '0x1a4f1a790f23ffb9772966cb6f36dcd658033e13'
  file: src/NttManager/ManagerBase.sol
  line: 306
  has: function upgrade(
  says: only the owner can upgrade the manager
  for:
  - upgradeable
  - evidence-3
- id: owner
  call: '0xc072b1aef336edde59a049699ef4e8fa9d594a48'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: the manager's owner is Wormhole's governance executor
  for:
  - what
  - evidence-3
  - justification
  - admin
- id: verify
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 119
  has: wormhole.parseAndVerifyVM(encodedVM);
  says: the executor acts only after the Wormhole core verifies a guardian message
  for:
  - evidence-3
  - justification
- id: core
  bytecode: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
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

This manager mints W when a Wormhole attestation arrives. Relayers submit guardian signatures, so a guardian with real code cannot vouch and minting stops. Its owner acts only on those same guardian signatures.

## Evidence

- [WormholeTransceiver](https://etherscan.io/address/0x6883bdb0694751de1545a1057c25b0f4fcc0443d#code) accepts a message only after the core bridge verifies guardian signatures.
- [The manager](https://etherscan.io/address/0xc072b1aef336edde59a049699ef4e8fa9d594a48#code) mints W on an approved inbound message.
- [The owner](https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code) is Wormhole's governance executor, which acts only on guardian messages.

## Reviewer notes

### Mechanism

The manager's transceiver calls the Wormhole core's parseAndVerifyVM; ManagerBase requires the attestation before NttManager mints the token. The threshold is one Wormhole transceiver. setTransceiver and upgrade are onlyOwner, and the owner is the governance executor, which acts only on a guardian-signed Wormhole message.

### Checks

- getTransceivers/getThreshold at block 26,660,000: 0xdb55492d7190d1bae8acbe03911c4e3e7426870c; threshold 1
- getMode: 1 (burning/mint); token 0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91 (W)
- owner() at block 26,660,000: 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf
- transceiver source: parseAndVerifyVM at line 246; manager source: setTransceiver line 332, upgrade line 306
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.
