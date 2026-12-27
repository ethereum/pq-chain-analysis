---
id: nttmanager-495fe6c2-rotate-signer-before-migrating
format: 2
title: WUD NTT manager locks its tokens if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' tokens lock for good; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099'
  name: NttManager
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099#code
  proxy_of: '0xe043af0b17893676f1fa1cb2e039695303c1876d'
  copies: 1
  family: null
  upgradeable: "no"
  admin: '0x000000000000000000000000000000000000dead'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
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
  note: "tools/verify_card.py, another model, from --prepare: the transceivers' receiveMessage is open and gates the unlock (threshold 2); the owner is 0xdead with no code, so no transceiver or upgrade change is possible"
  claims: "7d7ed03a5e314cacbd1aa47f034d96890f6febef5afb2e447681bf2c8a5b4c3e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH, on the reading that signers replacing their own keys count: 13 of 19 guardians install a new set with no single key needed (replace-set, replace-current); the owner is dead (dead-code). Checks re-ran."
  claims: "b7c278247d15c778353dc24312c23180ccace2498f900b98923328942860ea3c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "c1a8bf3bbb77c1cad737598c00d16e71816a3bd46ea2ad844a4414d51f07ad46"
related: []
unfixed: third-party
checks:
- id: core-upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 27
  has: 'function submitContractUpgrade(bytes memory _vm) public {'
  says: a governance message that the guardians sign installs new code in the core
  for:
  - justification
  - action
  - notes
- id: core-upgrade-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/19c080520c3f6cfc33b52b5ad0fc9ce9712fb84f/verifier-upgrades/README.md'
  says: on a fork, 13 of 19 stand-in guardians upgrade the core and its answers then come from the new code; 12 are refused
  for:
  - justification
  - action
  - notes
- id: transceivers
  call: '0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099'
  fn: getTransceivers()(address[])
  is:
  - '0x1731cbe58f2132cbbe80e89f06e94241f08693ff'
  - '0x10a0332316f326713cd4f718c15aeaae95a4623d'
  says: both transceivers must approve
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099'
  fn: getThreshold()(uint8)
  is: 2
  says: both transceivers must approve a message
  for:
  - what
  - evidence-1
- id: t-core
  call: '0x1731cbe58f2132cbbe80e89f06e94241f08693ff'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: t-verify
  source: '0xd0b2fe27407df376551fdea6d99a6924051ccfe0'
  file: src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol
  line: 148
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-1
- id: approved
  source: '0xe043af0b17893676f1fa1cb2e039695303c1876d'
  file: src/NttManager/ManagerBase.sol
  line: 170
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
- id: mode
  call: '0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
- id: unlock
  source: '0xe043af0b17893676f1fa1cb2e039695303c1876d'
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
  - '0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099'
  is: '10000000000000'
  says: the manager holds 1,000 WUD
  for:
  - evidence-2
  - whose
- id: set-transceiver
  source: '0xe043af0b17893676f1fa1cb2e039695303c1876d'
  file: src/NttManager/ManagerBase.sol
  line: 361
  has: function setTransceiver(
  says: only the owner can add or replace a transceiver
  for:
  - evidence-3
  - action
- id: upgrade
  source: '0xe043af0b17893676f1fa1cb2e039695303c1876d'
  file: src/NttManager/ManagerBase.sol
  line: 331
  has: function upgrade(
  says: only the owner can upgrade the manager
  for:
  - upgradeable
  - evidence-3
- id: owner
  call: '0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099'
  fn: owner()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: the owner is a dead address with no code
  for:
  - what
  - evidence-3
  - justification
  - admin
  - upgradeable
- id: dead-code
  code: '0x000000000000000000000000000000000000dead'
  is: empty
  says: the owner address has no code and cannot act
  for:
  - evidence-3
  - justification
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
- id: replace-set
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the guardians install a new set in the Wormhole core with a signed message
  for:
  - justification
  - action
  - notes
- id: replace-current
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 198
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: the current guardian set signs that message, with the usual 13 of 19 signatures
  for:
  - justification
  - action
  - notes
---

## What happens

This manager holds 1,000 WUD for cross-chain transfers and releases it on a Wormhole attestation. Relayers submit guardian signatures, so a guardian with real code cannot vouch and releases stop. Its owner is a dead address, so no one can replace the transceiver.

## Evidence

- [WormholeTransceiver](https://etherscan.io/address/0xd0b2fe27407df376551fdea6d99a6924051ccfe0#code) accepts a message only after the core bridge verifies guardian signatures.
- [The manager](https://etherscan.io/address/0x495fe6c20c0951ab06bf2f4b8731f757c3f4b099#code) holds 1,000 WUD and pays it out in locking mode.
- [The owner](https://etherscan.io/address/0x000000000000000000000000000000000000dead) is an address with no code.

## Reviewer notes

### Mechanism

The manager's transceiver calls the Wormhole core's parseAndVerifyVM; ManagerBase requires the attestation before NttManager transfers the locked token. The threshold is 2 of 2 transceivers. The owner is dead, so neither setTransceiver nor upgrade can be called. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- getTransceivers/getThreshold at block 26,660,000: 0x1731cbe58f2132cbbe80e89f06e94241f08693ff, 0x10a0332316f326713cd4f718c15aeaae95a4623d; threshold 2
- getMode: 0 (locking); token 0x5fdcd48f09fb67de3d202cd854b372aec1100ed5 (WUD)
- owner() at block 26,660,000: 0x000000000000000000000000000000000000dead
- transceiver source: parseAndVerifyVM at line 148; manager source: setTransceiver line 361, upgrade line 331
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25) and the lead's reading of 13:05 UTC on #5325, which the owner has not confirmed: the guardians replace their set with submitNewGuardianSet, a 13-of-19 vote that needs no single key. The manager's own owner is the dead address.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
