---
id: nttmanager-c072b1ae-guardian-signatures
format: 2
title: "W bridge mints tokens on forgeable Wormhole signatures"
status: confirmed
severity: HIGH
justification: "Forged guardian keys mint W; its owner acts only on a message that 13 of the 19 guardians sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc072b1aef336edde59a049699ef4e8fa9d594a48#code
  proxy_of: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the guardians approve a transceiver that checks post-quantum signatures, then remove this one."
evidence_level: source
checks:
- id: "transceivers"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "getTransceivers()(address[])"
  is: ["0xdb55492d7190d1bae8acbe03911c4e3e7426870c"]
  says: "the manager trusts only this transceiver"
  for: [what, evidence-1]
- id: "threshold"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver's approval is enough"
  for: [what, evidence-1, justification]
- id: "t-core"
  call: "0xdb55492d7190d1bae8acbe03911c4e3e7426870c"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the Wormhole transceiver's verifier is the core bridge"
  for: [what, evidence-1]
- id: "mode"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "getMode()(uint8)"
  is: 1
  says: "the manager mints"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91"
  fn: "symbol()(string)"
  is: "W"
  says: "the token is W"
  for: [what, evidence-1]
- id: "approved"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/ManagerBase.sol"
  line: 156
  has: "if (!isMessageApproved(digest)) {"
  says: "a transfer runs only once enough transceivers approved it"
  for: [evidence-1, notes]
- id: "pay"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/NttManager.sol"
  line: 530
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "the token goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "t-verify"
  source: "0x6883bdb0694751de1545a1057c25b0f4fcc0443d"
  file: "src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol"
  line: 246
  has: "wormhole.parseAndVerifyVM(encodedMessage);"
  says: "the transceiver has the core bridge verify each message"
  for: [what, evidence-1]
- id: "set-transceiver"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/ManagerBase.sol"
  line: 332
  has: "function setTransceiver(address transceiver) external onlyOwner {"
  says: "the owner can add or replace a transceiver"
  for: [action, justification, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
- id: "transceiver-set-ok"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  is: "0x"
  says: "the owner's setTransceiver call passes, so a post-quantum transceiver can be added"
  for: [justification, action]
- id: "transceiver-set-no"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x118cdaa7"
  says: "another account's setTransceiver reverts with OwnableUnauthorizedAccount"
  for: [justification]
- id: "do-upgrade"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x0900f0100000000000000000000000001a4f1a790f23ffb9772966cb6f36dcd658033e13"
  from: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  is: "0x"
  says: "an upgrade passes when the owner calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x0900f0100000000000000000000000001a4f1a790f23ffb9772966cb6f36dcd658033e13"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/ManagerBase.sol"
  line: 306
  has: "function upgrade("
  says: "only the owner can upgrade the manager"
  for: [upgradeable]
- id: "owner"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "owner()(address)"
  is: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  says: "the manager's owner is Wormhole's governance executor"
  for: [admin]
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
- id: "owner-acts"
  source: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  file: "src/wormhole/Governance.sol"
  line: 119
  has: "wormhole.parseAndVerifyVM(encodedVM);"
  says: "the manager's owner acts only after the Wormhole core verifies a guardian message"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows the manager minting on one transceiver's approval, and only the owner's setTransceiver and upgrade calls pass, so a post-quantum transceiver can be added"
  claims: "133e5fddf45055e617ef58e3fb29c6fbdc3f6d72ed7127cdc4e4f8cfd541503b"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 24 checks re-ran ok at block 26,700,000: minting-mode manager mints on one Wormhole transceiver's guardian quorum; owner is governance 0x23fea551, which acts only on 13 of 19 guardians."
  claims: "ef740ea0a12956ba3151d7f1977192a9c7ac7a6bb58b6350b5c7e3466a97ee02"
related:
- wormhole-98f3c9e6-guardian-signatures
- nttmanager-c072b1ae-rotate-signer-before-migrating
---

## What happens

This manager mints W when a transfer message arrives. Its only transceiver asks Wormhole's core bridge, which accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 keys can mint any amount of W.

## Evidence

- [The manager](https://etherscan.io/address/0x1a4f1a790f23ffb9772966cb6f36dcd658033e13#code) mints W to the recipient in a message once its Wormhole transceiver has approved it.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls the core bridge's parseAndVerifyVM and hands the payload to the manager, which counts the approval. executeMsg then mints the token to the recipient in the payload. Transfers above the inbound rate limit are queued and can be completed later, so the limit delays a theft. The core bridge's address is fixed in the transceiver, and the consumer's way to add a check beside it is the owner's setTransceiver (only the owner's call passes), which can add a post-quantum transceiver and raise the threshold; the manager has no pause. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The owner is Wormhole's governance contract 0x23fea551, which only runs calls that 13 of the 19 guardians sign. Rated HIGH (step 3; the owner's census session, 2026-12-26): more than ten independent guardians must act.

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1a4f1a790f23ffb9772966cb6f36dcd658033e13
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xc072b1aef336edde59a049699ef4e8fa9d594a48: verified, name ERC1967Proxy
- Sourcify for 0x1a4f1a790f23ffb9772966cb6f36dcd658033e13: verified, name NttManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the rate limit stopping a theft: queued transfers complete after a delay.
- Ruled out: a balance-move simulation of the forged mint: the transceiver's entry needs Wormhole's relayer contract as sender, which a wrapped call cannot be, so the mint proof is the verified source (the manager mints on one transceiver's approval) beside the checks that read the mode and the threshold.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the owner's transceiver and upgrade gates read at the block (only the owner's calls pass); MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation plus the owner's transceiver change).
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): the owner acts only on what 13 of the 19 guardians sign.
