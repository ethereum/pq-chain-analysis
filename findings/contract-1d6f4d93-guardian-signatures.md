---
id: contract-1d6f4d93-guardian-signatures
format: 2
title: "LIT bridge releases locked tokens on forgeable Wormhole signatures"
status: confirmed
severity: HIGH
justification: "Forged guardian keys release the locked LIT; its owner acts only on a message that 13 of the 19 guardians sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  name: NttManager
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
action: "Have the guardians approve a transceiver that checks post-quantum signatures, then remove this one."
evidence_level: bytecode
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
- id: "custody"
  call: "0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1d6f4d93ac7aa8574865666ab863de72129c1781"]
  is: 657051980191360000000000
  says: "the LIT in the manager's custody at the block"
  for: [what, notes]
- id: "transceiver-set-ok"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  is: "0x"
  says: "the owner's setTransceiver call passes, so a post-quantum transceiver can be added"
  for: [justification, action]
- id: "transceiver-set-no"
  call: "0x1d6f4d93ac7aa8574865666ab863de72129c1781"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x118cdaa7"
  says: "another account's setTransceiver reverts with OwnableUnauthorizedAccount"
  for: [justification]
- id: "name"
  source: "0x5ac8d63cefff25a5336c601655b6b72de9708b9d"
  file: "src/NttManager/NttManager.sol"
  line: 38
  has: "contract NttManager is INttManager, RateLimiter, ManagerBase {"
  says: "the twin's verified source (a Similar Match of 0x2bbacb40) declares the proxy's implementation NttManager"
  for: [name]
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
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows the manager paying out its custody on the transceivers' approvals, the custody balance is read at the block, and only the owner's setTransceiver and upgrade calls pass"
  claims: "c4a185db745196deb736e55284bff083ece7dedda30ff5a180dfc2e3ffe6ae4a"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified implementation behind the proxy declares itself NttManager at src/NttManager/NttManager.sol line 38, and the custody balance, transceiver gate and upgrade gate read at the block"
  claims: "af11c5f8d584be77248b3bd220f29d3b7da9ca83638a326a200cfddbf9159a03"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release path, custody balance, transceiver gate and upgrade gate read at the block, and the code field now says bytecode because a Similar Match is another address's source (the lead, 10:34)"
  claims: "8d5027ead1bcde1ab87e69b44ae10ce14edaa360c7c39b698e08386ebc06102a"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release path, custody balance, transceiver and upgrade gates read at the block; the code-fact line fails only because this environment lacks an Etherscan key, so its Similar-Match twin check cannot settle and Routescan serves the twin's source unmarked, while the gate's environment settles it not verified and the bytecode value follows the lead's 10:34 ruling"
  claims: "4d28784631d2f8d7bf600e6c4409345cf75722f37547297fcde7857b9069b92c"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 27 checks re-ran ok at block 26,700,000: locking-mode manager pays out on one Wormhole transceiver's guardian quorum; owner is governance 0x23fea551, which acts only on 13 of 19 guardians."
  claims: "3a641b6d2f8fb46be164b3034dd7f56232df846d132928618b1853314a3eb2ea"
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

The transceiver's receiveMessage calls the core bridge's parseAndVerifyVM and hands the payload to the manager, which counts the approval. executeMsg then pays the token to the recipient in the payload. Transfers above the inbound rate limit are queued and can be completed later, so the limit delays a theft. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The core bridge's address is fixed in the transceiver, and the consumer's way to add a check beside it is the owner's setTransceiver (only the owner's call passes), which can add a post-quantum transceiver and raise the threshold; the manager has no pause. The owner is Wormhole's governance contract 0x23fea551, which only runs calls that 13 of the 19 guardians sign. Rated HIGH (step 3; the owner's census session, 2026-12-26): more than ten independent guardians must act.

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5ac8d63cefff25a5336c601655b6b72de9708b9d
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0x1d6f4d93ac7aa8574865666ab863de72129c1781: not verified; Etherscan shows only a Similar Match of 0x2bac47bcb99eec5099ec7e51402dc193139d5318, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x5ac8d63cefff25a5336c601655b6b72de9708b9d: not verified; Etherscan shows only a Similar Match of 0x2bbacb406d043d93997344f28a74a25069f3e9e3, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the rate limit stopping a theft: queued transfers complete after a delay.
- Ruled out: a balance-move simulation of the release: the transceiver's entry needs Wormhole's relayer contract as sender, which a wrapped call cannot be, so the payout proof is the source verified for a contract with the same bytecode (a Similar Match of 0x2bbacb406d043d93997344f28a74a25069f3e9e3) beside the custody balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the custody balance, the owner's transceiver and upgrade gates read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation plus the owner's transceiver change).
- 2026-12-25: contract.code set to bytecode and evidence_level to match — a Similar Match is another address's source (the lead, 10:34).
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): the owner acts only on what 13 of the 19 guardians sign.
