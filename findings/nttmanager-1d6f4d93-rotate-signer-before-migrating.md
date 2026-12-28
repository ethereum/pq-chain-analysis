---
id: nttmanager-1d6f4d93-rotate-signer-before-migrating
format: 2
title: LIT NTT manager locks its tokens if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x1d6f4d93ac7aa8574865666ab863de72129c1781'
  name: NttManager
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x1d6f4d93ac7aa8574865666ab863de72129c1781#code
  proxy_of: '0x5ac8d63cefff25a5336c601655b6b72de9708b9d'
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
  note: "tools/verify_card.py, another model, from --prepare: the transceiver's receiveMessage is open and gates the unlock (threshold 1); setTransceiver and upgrade are onlyOwner, and the owner acts only on guardian VAAs"
  claims: "32655af08bcc3384f3b83c1c34f561e8ed399d5c5981ee4f9a033406bfc730d9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "6d5db6e83c31d5e31e63617abcb88131d81c05f5ea7b01c12003552a27549133"
related: []
unfixed: third-party
checks:
- id: transceivers
  call: '0x1d6f4d93ac7aa8574865666ab863de72129c1781'
  fn: getTransceivers()(address[])
  is:
  - '0x8b870c6e13e4889a0293cfefc8cdb4b0a03e8ddb'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x1d6f4d93ac7aa8574865666ab863de72129c1781'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
- id: t-core
  call: '0x8b870c6e13e4889a0293cfefc8cdb4b0a03e8ddb'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: t-verify
  source: '0xff73390ac6bcbb14851a08a563e8fcad2c525f59'
  file: src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol
  line: 254
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-1
- id: approved
  source: '0x5ac8d63cefff25a5336c601655b6b72de9708b9d'
  file: src/NttManager/ManagerBase.sol
  line: 165
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
- id: mode
  call: '0x1d6f4d93ac7aa8574865666ab863de72129c1781'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
- id: unlock
  source: '0x5ac8d63cefff25a5336c601655b6b72de9708b9d'
  file: src/NttManager/NttManager.sol
  line: 634
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: in locking mode the manager transfers the token it holds to the recipient
  for:
  - what
  - evidence-2
  - whose
- id: symbol
  call: '0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2'
  fn: symbol()(string)
  is: LIT
  says: the token is LIT
  for:
  - what
  - evidence-2
- id: balance
  call: '0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d6f4d93ac7aa8574865666ab863de72129c1781'
  is: '631841963987990000000000'
  says: the manager holds 631,841.96 LIT
  for:
  - evidence-2
  - whose
- id: set-transceiver
  source: '0x5ac8d63cefff25a5336c601655b6b72de9708b9d'
  file: src/NttManager/ManagerBase.sol
  line: 353
  has: function setTransceiver(
  says: only the owner can add or replace a transceiver
  for:
  - evidence-3
  - action
- id: upgrade
  source: '0x5ac8d63cefff25a5336c601655b6b72de9708b9d'
  file: src/NttManager/ManagerBase.sol
  line: 323
  has: function upgrade(
  says: only the owner can upgrade the manager
  for:
  - upgradeable
  - evidence-3
- id: owner
  call: '0x1d6f4d93ac7aa8574865666ab863de72129c1781'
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
- id: declared-name
  source: '0x5ac8d63cefff25a5336c601655b6b72de9708b9d'
  file: src/NttManager/NttManager.sol
  line: 38
  has: contract NttManager is
  says: the source Etherscan matches to this bytecode declares NttManager
  for:
  - name
  - notes
---

## What happens

This manager holds 631,841.96 LIT for cross-chain transfers and releases it on a Wormhole attestation. Relayers submit guardian signatures, so a guardian with real code cannot vouch and releases stop. Its owner acts only on those same guardian signatures.

## Evidence

- [WormholeTransceiver](https://etherscan.io/address/0xff73390ac6bcbb14851a08a563e8fcad2c525f59#code) accepts a message only after the core bridge verifies guardian signatures.
- [The manager](https://etherscan.io/address/0x1d6f4d93ac7aa8574865666ab863de72129c1781#code) holds 631,841.96 LIT and pays it out in locking mode.
- [The owner](https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code) is Wormhole's governance executor, which acts only on guardian messages.

## Reviewer notes

### Mechanism

The manager's transceiver calls the Wormhole core's parseAndVerifyVM; ManagerBase requires the attestation before NttManager transfers the locked token. The threshold is one Wormhole transceiver. setTransceiver and upgrade are onlyOwner, and the owner is the governance executor, which acts only on a guardian-signed Wormhole message.

### Checks

- getTransceivers/getThreshold at block 26,660,000: 0x8b870c6e13e4889a0293cfefc8cdb4b0a03e8ddb; threshold 1
- getMode: 0 (locking); token 0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2 (LIT)
- owner() at block 26,660,000: 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf
- transceiver source: parseAndVerifyVM at line 254; manager source: setTransceiver line 353, upgrade line 323
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13
- Etherscan shows the implementation's source only as a Similar Match, so `code` is bytecode.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.
