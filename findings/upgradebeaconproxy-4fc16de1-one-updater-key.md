---
id: upgradebeaconproxy-4fc16de1-one-updater-key
format: 2
title: "One forged updater key can empty this bridge between Celo and Ethereum"
status: confirmed
severity: MEDIUM
justification: "One ECDSA key approves the messages that pay out pooled tokens; the bridge's governance can upgrade that check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4fc16de11deac71e8b2db539d82d93be4b486892"
  name: "UpgradeBeaconProxy"
  project: optics
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4fc16de11deac71e8b2db539d82d93be4b486892#code
  proxy_of: "0x688a54c4b1c5b917154ea2f61b8a4a4cbdff4738"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
value:
  usd: 476911
  whose: users
  basis: held
activity:
  txs_90d: 82
  last: 2026-12-29
impact: funds-loss
action: "Upgrade the contracts that receive messages so that a post-quantum signature is needed for each new root."
evidence_level: executed
checks:
- id: fork-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2436a9b22b9d19122fc1570a690f96306ba86eca/optics-bridges/run.txt"
  says: "on a fork, one signature of the updater empties the bridge of WETH, USDC, USDT and DAI"
  for: [what, evidence-1, justification, notes]
- id: manager
  call: "0x4fc16de11deac71e8b2db539d82d93be4b486892"
  fn: xAppConnectionManager()(address)
  is: "0x8a926ce79f83a5a4c234bee93feafcc85b1e40cd"
  says: "the bridge takes messages only from replicas that this manager lists"
  for: [what, notes]
- id: replica
  call: "0x8a926ce79f83a5a4c234bee93feafcc85b1e40cd"
  fn: domainToReplica(uint32)(address)
  args: [1667591279]
  is: "0x27658c5556a9a57f96e69bbf6d3b8016f001a785"
  says: "for Celo, that is this replica"
  for: [what, notes]
- id: router
  call: "0x4fc16de11deac71e8b2db539d82d93be4b486892"
  fn: remotes(uint32)(bytes32)
  args: [1667591279]
  is: "0x0000000000000000000000001548cf5cf7dbd93f4da11f45fcce315573d21b60"
  says: "the bridge knows its counterpart on Celo"
  for: [what, notes]
- id: updater
  call: "0x27658c5556a9a57f96e69bbf6d3b8016f001a785"
  fn: updater()(address)
  is: "0x703643995262c92ab013e3cca810bdcb9239d45a"
  says: "the replica stores one updater"
  for: [what, evidence-2, justification, notes]
- id: updater-code
  code: "0x703643995262c92ab013e3cca810bdcb9239d45a"
  is: empty
  says: "the updater is an account without code"
  for: [justification, notes]
- id: replica-code
  storage: "0xa734ede8229970776e1b68085d579b6b6e97dad4"
  slot: 0
  is: "0x0000000000000000000000008f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  says: "the beacon of the replica names its code"
  for: [evidence-2, action, notes]
- id: replica-beacon
  bytecode: "0x27658c5556a9a57f96e69bbf6d3b8016f001a785"
  has: "a734ede8229970776e1b68085d579b6b6e97dad4"
  says: "the replica reads its code from this beacon"
  for: [evidence-2, action, notes]
- id: sig-line
  source: "0x8f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  file: contracts/Replica.sol
  lines: [158, 159]
  has: "!updater sig"
  says: "a new root needs the updater's signature and nothing else"
  for: [what, evidence-2, justification, notes]
- id: sig-ecdsa
  source: "0x8f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  file: contracts/Common.sol
  line: 192
  has: "ECDSA.recover"
  says: "the signature is checked with ECDSA only"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  selector: "0x8f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks the updater's account for an ERC-1271 answer"
  for: [action, notes]
- id: wait
  call: "0x27658c5556a9a57f96e69bbf6d3b8016f001a785"
  fn: optimisticSeconds()(uint256)
  is: "1800"
  says: "a new root counts after 30 minutes"
  for: [what, notes]
- id: pay-line
  source: "0x688a54c4b1c5b917154ea2f61b8a4a4cbdff4738"
  file: contracts/bridge/BridgeRouter.sol
  lines: [301, 304]
  has: "escrow in this contract"
  says: "tokens from Ethereum wait here while their copies circulate on the other chain"
  for: [what, whose, notes]
- id: pay
  source: "0x688a54c4b1c5b917154ea2f61b8a4a4cbdff4738"
  file: contracts/bridge/BridgeRouter.sol
  line: 304
  has: "_token.safeTransfer(_recipient, _action.amnt())"
  says: "the message names who is paid and how much"
  for: [what, notes]
- id: router-beacon
  bytecode: "0x4fc16de11deac71e8b2db539d82d93be4b486892"
  has: "b6bb41b1fb8c381b002c405b8abb5d1de0c0abfe"
  says: "the bridge reads its code from this beacon"
  for: [proxy_of, upgradeable, notes]
- id: router-code
  storage: "0xb6bb41b1fb8c381b002c405b8abb5d1de0c0abfe"
  slot: 0
  is: "0x000000000000000000000000688a54c4b1c5b917154ea2f61b8a4a4cbdff4738"
  says: "the beacon names the bridge's code"
  for: [proxy_of, upgradeable, notes]
- id: controller-owner
  call: "0x4f50a7081792063693f46a6402390b9647562457"
  fn: owner()(address)
  is: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  says: "the beacons' controller belongs to the governance contract"
  for: [justification, action, evidence-3, upgradeable, admin, notes]
- id: upgrade
  call: "0x4f50a7081792063693f46a6402390b9647562457"
  data: "0x99a88ec4000000000000000000000000a734ede8229970776e1b68085d579b6b6e97dad4000000000000000000000000fc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  from: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  is: "0x"
  says: "governance can set the replica's code"
  for: [justification, action, evidence-3, upgradeable, admin, notes]
- id: upgrade-other
  call: "0x4f50a7081792063693f46a6402390b9647562457"
  data: "0x99a88ec4000000000000000000000000a734ede8229970776e1b68085d579b6b6e97dad4000000000000000000000000fc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "caller is not the owner"
  says: "anyone else is refused"
  for: [evidence-3, notes]
- id: watcher
  call: "0x8a926ce79f83a5a4c234bee93feafcc85b1e40cd"
  fn: watcherPermission(address,uint32)(bool)
  args: ["0xd0d09d9cf712cce87141dfa22a3abbdb7b1c296e", 1667591279]
  is: "true"
  says: "one watcher key may switch the Celo replica off"
  for: [notes]
- id: governor-domain
  call: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  fn: governorDomain()(uint32)
  is: "1667591279"
  says: "governance is led from Celo"
  for: [evidence-3, notes]
- id: governor-here
  call: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  fn: governor()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: "no governor on Ethereum"
  for: [notes]
- id: recovery
  call: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  fn: recoveryManager()(address)
  is: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  says: "a recovery Safe can take over on Ethereum"
  for: [evidence-3, justification, action, notes]
- id: recovery-wait
  call: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  fn: recoveryTimelock()(uint256)
  is: "1209600"
  says: "after 14 days"
  for: [evidence-3, notes]
- id: owner-live
  tx: "0x1f976f52d4ad67eb197d6127263483f5322fe6d4525f86e3b1016f89c219541d"
  ok: true
  says: "an owner of the recovery Safe, 0x7519…3008, sent this transaction on 21 December 2026"
  for: [action, justification, notes]
- id: recovery-owner
  call: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  fn: isOwner(address)(bool)
  args: ["0x7519db53b63d72721470319a5f4462d587bb3008"]
  is: "true"
  says: "that account is one of its seven owners"
  for: [action, notes]
- id: set-updater
  source: "0x8f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  file: contracts/Replica.sol
  line: 136
  has: "function setUpdater(address _updater) external onlyOwner"
  says: "only the owner, the governance contract, can replace the updater"
  for: [notes]
- id: rep-owner
  call: "0x27658c5556a9a57f96e69bbf6d3b8016f001a785"
  fn: owner()(address)
  is: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  says: "the governance contract owns the Celo replica"
  for: [notes]
- id: safe-threshold
  call: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  fn: getThreshold()(uint256)
  is: "4"
  says: "the Safe needs 4 signatures"
  for: [evidence-3, notes]
- id: name
  source: "0x8f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  file: contracts/Common.sol
  line: 157
  has: "OPTICS"
  says: "the project's name is part of every signed message"
  for: [project, notes]
- id: recovery-owners
  call: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  fn: "getOwners()(address[])"
  is: ["0xfccd3516d6bb62b009088adae1e349430ddf6e77", "0x63c079444e07d82d33399de7d56d6e48740494c7", "0xa725898d6f73c512f803b564a89dfbd96cf298ec", "0xd85dc9a21378ef738a248236e970c2e0be89c9c2", "0xee2b1e23e71052860c14f69e84aaf78478606d63", "0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552", "0x7519db53b63d72721470319a5f4462d587bb3008"]
  says: "the seven owners of the recovery Safe: four of them make it act"
  for: [action, notes]
- id: recovery-owner-1
  code: "0xfccd3516d6bb62b009088adae1e349430ddf6e77"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: recovery-owner-2
  code: "0x63c079444e07d82d33399de7d56d6e48740494c7"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: recovery-owner-3
  code: "0xa725898d6f73c512f803b564a89dfbd96cf298ec"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: recovery-owner-4
  code: "0xd85dc9a21378ef738a248236e970c2e0be89c9c2"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: recovery-owner-5
  code: "0xee2b1e23e71052860c14f69e84aaf78478606d63"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: recovery-owner-6
  code: "0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: recovery-owner-7
  code: "0x7519db53b63d72721470319a5f4462d587bb3008"
  is: empty
  says: "this owner of the recovery Safe has no code: a plain key"
  for: [action, notes]
- id: owner-used
  nonce: "0xa725898d6f73c512f803b564a89dfbd96cf298ec"
  min: 125
  says: "another recovery owner had sent 125 transactions"
  for: [action, notes]
- id: recovery-start
  call: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  data: "0x316c92b6"
  from: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  is: "0x"
  says: "the recovery Safe can start the 14-day recovery"
  for: [justification, action, evidence-3, notes]
- id: recovery-acts
  call: "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94"
  data: "0x4626abee0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000004f50a7081792063693f46a6402390b96475624570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004499a88ec4000000000000000000000000a734ede8229970776e1b68085d579b6b6e97dad4000000000000000000000000fc4060e4fd5979f848b8edc8505d2f89d83b9e0400000000000000000000000000000000000000000000000000000000"
  from: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  override:
    "0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "once recovery is active (recoveryActiveAt, slot 1, set), the recovery Safe orders the router to set the replica's code"
  for: [justification, action, evidence-3, notes]
- id: recovery-orders
  call: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  fn: "nonce()(uint256)"
  is: 2
  says: "the recovery Safe has run two orders"
  for: [notes]
- id: recovery-order
  tx: "0x9599e514120494c0d7a82177590660e88b09893f47482ee8b1db1512ca0ad597"
  to: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  ok: true
  says: "the second of them, on 26 November 2021"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block; the recovery Safe can start recovery and, once it is active, order the replica's upgrade through the router; the Celo route is stated as unchecked."
  claims: "250ed4d36ff9a7573b8aeacd56754e739830d4963171f7c224ac7540bce89e30"
related:
- upgradebeaconproxy-6a39909e-one-updater-key
---

## What happens

This bridge holds tokens that people sent to Celo and pays them back when a message from Celo says so. One updater key vouches for all such messages. An attacker with a quantum computer who derives that key can write a message for each token and, 30 minutes later, take them all.

## Evidence

- In [a test on a fork](https://github.com/ethereum/pq-chain-analysis/blob/2436a9b22b9d19122fc1570a690f96306ba86eca/optics-bridges/run.txt), one signature of the updater's key emptied the bridge of its WETH, USDC, USDT and DAI.
- The contract that receives Celo's messages [asks for the updater's signature](https://etherscan.io/address/0x8f6b6adb49cdca3b9f6947f61a1201242c3d827f#code) and checks it with ECDSA only.
- Upgrades [are ordered from Celo](https://etherscan.io/address/0xcbcf180dbd02460dcfcdd282a0985ddc049a4c94#readProxyContract). On Ethereum, a Safe with four signatures can take over after 14 days.

## Reviewer notes

### Mechanism

- The bridge takes a message only from a replica listed in its connection manager. Celo's replica stores one updater. `update` accepts any new root the updater signed over the last one. After the wait, anyone proves a message against that root and the bridge transfers the named token and amount.
- The code never asks an account for an ERC-1271 answer, so another updater account alone does not fix it. The replica reads its code from a beacon that governance can change.
- A watcher key can switch the replica off during the wait. It is one ECDSA key too, and it acts only if someone notices.

### Checks

Who can fix it:

- Governance is led by a Safe on Celo, 0x070c2843, that needs four of seven owners (read on Celo's public node on 2026-12-30; no check here can read Celo, and the rating rests on the route on Ethereum below). Its orders cross through the same Celo replica. It can replace the updater or upgrade the replica.
- If Celo's side fails, the recovery Safe on Ethereum, 0x2bb2a5a7, with the same seven owners and the same threshold, can take over 14 days after it asks, and then has the same powers here.
- The Safe on Ethereum has run two orders, the later on 2021-11-26. Its owners are accounts without code and at least one is in use: 0x7519db53 sent a transaction on 2026-12-21. Nothing shows that four can no longer sign.

What was read:

- Fork test at the block: all four tokens leave; one second before the wait ends no message is accepted; a key that is not the updater's is refused. The updater's address was swapped for a test key's.
- Rated MEDIUM: an upgrade by the project's governance fixes it, with no protocol change.
- The value counts the tokens the tool prices; the bridge holds others.

### History

- 2026-12-30: filed by parithosh:01a257b2-46d3, from the search for contracts that act as owner on another chain's message.
- 2026-12-30: after skylenet's reading (#6603), the Safe that makes the fix is shown ordering it; its past orders have checks.
