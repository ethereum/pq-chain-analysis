---
id: contract-1d6f4d93-guardian-signatures
format: 2
title: "LIT bridge releases locked tokens on forgeable Wormhole signatures"
status: candidate
severity: MEDIUM
justification: "Forged messages release locked LIT; the owner can swap the transceiver, and the guardians their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1d6f4d93ac7aa8574865666ab863de72129c1781#code
  proxy_of: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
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
action: "Add a transceiver with post-quantum checks and raise the threshold, or ask Wormhole's guardians to change keys."
evidence_level: source
checks:
- id: "transceivers"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  fn: "getTransceivers()(address[])"
  is: ["0x8b870c6e13e4889a0293cfefc8cdb4b0a03e8ddb"]
  says: "the manager trusts only this transceiver"
  for: [what, evidence-1]
- id: "threshold"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver's approval is enough"
  for: [what, evidence-1, justification]
- id: "t-core"
  call: "0x8b870c6e13e4889a0293cfefc8cdb4b0a03e8ddb"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the Wormhole transceiver's verifier is the core bridge"
  for: [what, evidence-1]
- id: "mode"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  fn: "getMode()(uint8)"
  is: 0
  says: "the manager pays out tokens it has locked"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2"
  fn: "symbol()(string)"
  is: "LIT"
  says: "the token is LIT"
  for: [what, evidence-1]
- id: "approved"
  source: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
  file: "src/NttManager/ManagerBase.sol"
  line: 165
  has: "if (!isMessageApproved(digest)) {"
  says: "a transfer runs only once enough transceivers approved it"
  for: [evidence-1, notes]
- id: "pay"
  source: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
  file: "src/NttManager/NttManager.sol"
  line: 634
  has: "IERC20(token).safeTransfer(recipient, untrimmedAmount);"
  says: "the token goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "t-verify"
  source: "0xff73390ac6bcbb14851a08a563e8fcad2c525f59"
  file: "src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol"
  line: 254
  has: "wormhole.parseAndVerifyVM(encodedMessage);"
  says: "the transceiver has the core bridge verify each message"
  for: [what, evidence-1]
- id: "set-transceiver"
  source: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
  file: "src/NttManager/ManagerBase.sol"
  line: 353
  has: "function setTransceiver("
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
- id: "do-upgrade"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  data: "0x0900f0100000000000000000000000005ac8d63cefff25a5336c601655b6b72de9708b9d"
  from: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  is: "0x"
  says: "an upgrade passes when the owner calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  data: "0x0900f0100000000000000000000000005ac8d63cefff25a5336c601655b6b72de9708b9d"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "unlock"
  source: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
  file: "src/NttManager/NttManager.sol"
  line: 634
  has: "IERC20(token).safeTransfer(recipient, untrimmedAmount);"
  says: "in locking mode the manager transfers the token it holds to the recipient"
  for: [whose]
- id: "upgrade"
  source: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
  file: "src/NttManager/ManagerBase.sol"
  line: 323
  has: "function upgrade("
  says: "only the owner can upgrade the manager"
  for: [upgradeable]
- id: "owner"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  fn: "owner()(address)"
  is: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  says: "the manager's owner is Wormhole's governance executor"
  for: [admin]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wormhole-98f3c9e6-guardian-signatures
- nttmanager-1d6f4d93-rotate-signer-before-migrating
---

## What happens

This manager locks LIT for other chains and pays it out when a transfer message arrives. Its only transceiver asks Wormhole's core bridge, which accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 keys can take all locked LIT.

## Evidence

- [The manager](https://etherscan.io/address/0x5ac8d63cefff25a5336c601655b6b72de9708b9d#code) pays out LIT to the recipient in a message once its Wormhole transceiver has approved it.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls the core bridge's parseAndVerifyVM and hands the payload to the manager, which counts the approval. executeMsg then pays the token to the recipient in the payload. Transfers above the inbound rate limit are queued and can be completed later, so the limit delays a theft. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card).

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5ac8d63cefff25a5336c601655b6b72de9708b9d
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0x1d6f4d93ac7aa8574865666ab863de72129c1781: not verified; Etherscan shows only a Similar Match of 0x2bac47bcb99eec5099ec7e51402dc193139d5318, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x5ac8d63cefff25a5336c601655b6b72de9708b9d: not verified; Etherscan shows only a Similar Match of 0x2bbacb406d043d93997344f28a74a25069f3e9e3, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the rate limit stopping a theft: queued transfers complete after a delay.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
