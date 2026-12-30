---
id: upgradebeaconproxy-6a39909e-one-updater-key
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
  address: "0x6a39909e805a3eadd2b61fff61147796ca6abb47"
  name: "UpgradeBeaconProxy"
  project: optics
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a39909e805a3eadd2b61fff61147796ca6abb47#code
  proxy_of: "0x67364232a8f8da6f22df3be3408ef9872132f2a6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42303634f37956687fb7ff2c6146ac842481a052"
value:
  usd: 308232
  whose: users
  basis: held
activity:
  txs_90d: 35
  last: 2026-12-28
impact: funds-loss
action: "Upgrade the contracts that receive messages so that a post-quantum signature is needed for each new root."
evidence_level: executed
checks:
- id: fork-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2436a9b22b9d19122fc1570a690f96306ba86eca/optics-bridges/run.txt"
  says: "on a fork, one signature of the updater empties the bridge of WETH, USDC, USDT and DAI"
  for: [what, evidence-1, justification, notes]
- id: manager
  call: "0x6a39909e805a3eadd2b61fff61147796ca6abb47"
  fn: xAppConnectionManager()(address)
  is: "0xcec158a719d11005bd9339865965bed938beafa3"
  says: "the bridge takes messages only from replicas that this manager lists"
  for: [what, notes]
- id: replica
  call: "0xcec158a719d11005bd9339865965bed938beafa3"
  fn: domainToReplica(uint32)(address)
  args: [1667591279]
  is: "0x07b5b57b08202294e657d51eb453a189290f6385"
  says: "for Celo, that is this replica"
  for: [what, notes]
- id: router
  call: "0x6a39909e805a3eadd2b61fff61147796ca6abb47"
  fn: remotes(uint32)(bytes32)
  args: [1667591279]
  is: "0x000000000000000000000000f244ea81f715f343040569398a4e7978de656bf6"
  says: "the bridge knows its counterpart on Celo"
  for: [what, notes]
- id: updater
  call: "0x07b5b57b08202294e657d51eb453a189290f6385"
  fn: updater()(address)
  is: "0xdb2091535eb0ee447ce170ddc25204fea822dd81"
  says: "the replica stores one updater"
  for: [what, evidence-2, justification, notes]
- id: updater-code
  code: "0xdb2091535eb0ee447ce170ddc25204fea822dd81"
  is: empty
  says: "the updater is an account without code"
  for: [justification, notes]
- id: replica-code
  storage: "0x10a432946e24c49866c243a13be7205b3ef929ee"
  slot: 0
  is: "0x000000000000000000000000fc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  says: "the beacon of the replica names its code"
  for: [evidence-2, action, notes]
- id: replica-beacon
  bytecode: "0x07b5b57b08202294e657d51eb453a189290f6385"
  has: "10a432946e24c49866c243a13be7205b3ef929ee"
  says: "the replica reads its code from this beacon"
  for: [evidence-2, action, notes]
- id: sig-line
  source: "0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  file: contracts/Replica.sol
  lines: [128, 129]
  has: "!updater sig"
  says: "a new root needs the updater's signature and nothing else"
  for: [what, evidence-2, justification, notes]
- id: sig-ecdsa
  source: "0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  file: contracts/Common.sol
  line: 186
  has: "ECDSA.recover"
  says: "the signature is checked with ECDSA only"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  selector: "0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks the updater's account for an ERC-1271 answer"
  for: [action, notes]
- id: wait
  call: "0x07b5b57b08202294e657d51eb453a189290f6385"
  fn: optimisticSeconds()(uint256)
  is: "10800"
  says: "a new root counts after three hours"
  for: [what, notes]
- id: pay-line
  source: "0x67364232a8f8da6f22df3be3408ef9872132f2a6"
  file: contracts/bridge/BridgeRouter.sol
  lines: [301, 304]
  has: "escrow in this contract"
  says: "tokens from Ethereum wait here while their copies circulate on the other chain"
  for: [what, whose, notes]
- id: pay
  source: "0x67364232a8f8da6f22df3be3408ef9872132f2a6"
  file: contracts/bridge/BridgeRouter.sol
  line: 304
  has: "_token.safeTransfer(_recipient, _action.amnt())"
  says: "the message names who is paid and how much"
  for: [what, notes]
- id: router-beacon
  bytecode: "0x6a39909e805a3eadd2b61fff61147796ca6abb47"
  has: "3b96b42d1f4962cb21049fb237a886e2860afacb"
  says: "the bridge reads its code from this beacon"
  for: [proxy_of, upgradeable, notes]
- id: router-code
  storage: "0x3b96b42d1f4962cb21049fb237a886e2860afacb"
  slot: 0
  is: "0x00000000000000000000000067364232a8f8da6f22df3be3408ef9872132f2a6"
  says: "the beacon names the bridge's code"
  for: [proxy_of, upgradeable, notes]
- id: controller-owner
  call: "0xbb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b"
  fn: owner()(address)
  is: "0x42303634f37956687fb7ff2c6146ac842481a052"
  says: "the beacons' controller belongs to the governance contract"
  for: [justification, action, evidence-3, upgradeable, admin, notes]
- id: upgrade
  call: "0xbb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b"
  data: "0x99a88ec400000000000000000000000010a432946e24c49866c243a13be7205b3ef929ee0000000000000000000000008f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  from: "0x42303634f37956687fb7ff2c6146ac842481a052"
  is: "0x"
  says: "governance can set the replica's code"
  for: [justification, action, evidence-3, upgradeable, admin, notes]
- id: upgrade-other
  call: "0xbb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b"
  data: "0x99a88ec400000000000000000000000010a432946e24c49866c243a13be7205b3ef929ee0000000000000000000000008f6b6adb49cdca3b9f6947f61a1201242c3d827f"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "caller is not the owner"
  says: "anyone else is refused"
  for: [evidence-3, notes]
- id: watcher
  call: "0xcec158a719d11005bd9339865965bed938beafa3"
  fn: watcherPermission(address,uint32)(bool)
  args: ["0xee42b7757798cf495cdaa8edb0cc237f07c60c81", 1667591279]
  is: "true"
  says: "one watcher key may switch the Celo replica off"
  for: [notes]
- id: governor
  call: "0x42303634f37956687fb7ff2c6146ac842481a052"
  fn: governor()(address)
  is: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  says: "a Safe on Ethereum is the governor"
  for: [evidence-3, justification, action, notes]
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
- id: no-set-updater
  selector: "0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  fn: setUpdater(address)
  absent: true
  says: "the replica has no function that replaces its updater"
  for: [evidence-3, notes]
- id: recovery
  call: "0x42303634f37956687fb7ff2c6146ac842481a052"
  fn: recoveryManager()(address)
  is: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  says: "a second Safe can put governance into recovery"
  for: [notes]
- id: recovery-wait
  call: "0x42303634f37956687fb7ff2c6146ac842481a052"
  fn: recoveryTimelock()(uint256)
  is: "1"
  says: "after one second"
  for: [notes]
- id: recovery-need
  call: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  fn: getThreshold()(uint256)
  is: "4"
  says: "with four signatures"
  for: [notes]
- id: safe-threshold
  call: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  fn: getThreshold()(uint256)
  is: "3"
  says: "the Safe needs 3 signatures"
  for: [evidence-3, notes]
- id: name
  source: "0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  file: contracts/Common.sol
  line: 151
  has: "OPTICS"
  says: "the project's name is part of every signed message"
  for: [project, notes]
- id: governor-owners
  call: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  fn: "getOwners()(address[])"
  is: ["0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552", "0x63c079444e07d82d33399de7d56d6e48740494c7", "0x5c95fed053997f30b7aa69979c208a5d15479f5d", "0x229d3a236158482728f1dc107e3b01514053307b", "0xbcd15f82ae461335257d0851a18948784cf79e9d", "0xb98e1f5358cd8a285a34ae59898309baa2e2e712", "0x07f5bfe05c5c4bf4a86af7baf667e3737a3ba18f"]
  says: "the seven owners of the governor Safe: three of them make it act"
  for: [justification, action, notes]
- id: governor-owner-1
  code: "0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552"
  is: empty
  says: "this owner of the governor Safe has no code: a plain key"
  for: [justification, action, notes]
- id: governor-owner-2
  code: "0x63c079444e07d82d33399de7d56d6e48740494c7"
  is: empty
  says: "this owner of the governor Safe has no code: a plain key"
  for: [justification, action, notes]
- id: governor-owner-3
  code: "0x5c95fed053997f30b7aa69979c208a5d15479f5d"
  is: empty
  says: "this owner of the governor Safe has no code: a plain key"
  for: [justification, action, notes]
- id: governor-owner-4
  code: "0x229d3a236158482728f1dc107e3b01514053307b"
  is: empty
  says: "this owner of the governor Safe has no code: a plain key"
  for: [justification, action, notes]
- id: governor-owner-safe
  call: "0xbcd15f82ae461335257d0851a18948784cf79e9d"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one governor owner is itself a Safe that needs one signature"
  for: [notes]
- id: governor-owner-6
  code: "0xb98e1f5358cd8a285a34ae59898309baa2e2e712"
  is: empty
  says: "this owner of the governor Safe has no code: a plain key"
  for: [justification, action, notes]
- id: governor-owner-7
  code: "0x07f5bfe05c5c4bf4a86af7baf667e3737a3ba18f"
  is: empty
  says: "this owner of the governor Safe has no code: a plain key"
  for: [justification, action, notes]
- id: recovery-owners
  call: "0x2bb2a5a724170357cb691841f40d26a950d8c33d"
  fn: "getOwners()(address[])"
  is: ["0xfccd3516d6bb62b009088adae1e349430ddf6e77", "0x63c079444e07d82d33399de7d56d6e48740494c7", "0xa725898d6f73c512f803b564a89dfbd96cf298ec", "0xd85dc9a21378ef738a248236e970c2e0be89c9c2", "0xee2b1e23e71052860c14f69e84aaf78478606d63", "0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552", "0x7519db53b63d72721470319a5f4462d587bb3008"]
  says: "the seven owners of the recovery Safe: four of them make it act"
  for: [action, notes]
- id: governor-used
  nonce: "0x229d3a236158482728f1dc107e3b01514053307b"
  min: 22
  says: "a governor owner had sent 22 transactions"
  for: [justification, action, notes]
- id: governor-acts
  call: "0x42303634f37956687fb7ff2c6146ac842481a052"
  data: "0x4626abee000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004499a88ec400000000000000000000000010a432946e24c49866c243a13be7205b3ef929ee0000000000000000000000008f6b6adb49cdca3b9f6947f61a1201242c3d827f00000000000000000000000000000000000000000000000000000000"
  from: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  is: "0x"
  says: "the governor Safe orders the router to set the replica's code (callLocal)"
  for: [justification, action, evidence-3, notes]
- id: governor-orders
  call: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  fn: "nonce()(uint256)"
  is: 2
  says: "the governor Safe has run two orders"
  for: [notes]
- id: governor-order
  tx: "0x39afd1a341f65572e64b14ed93bfae614bd413f7be5c8738ddbcc5dd3d5453b4"
  to: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  ok: true
  says: "the second of them, on 10 December 2021"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block; the governor Safe (3 of 7, plain keys) orders the replica's upgrade through the router at once, and another account is refused."
  claims: "37d8af22a926798668ce3b681a72226321d1cd077494965293ed35e735a599fc"
related:
- upgradebeaconproxy-4fc16de1-one-updater-key
- upgradebeaconproxy-07b5b57b-signer-upgrade-only
---

## What happens

This bridge holds tokens that people sent to Celo and pays them back when a message from Celo says so. One updater key vouches for all such messages. An attacker with a quantum computer who derives that key can write a message for each token and, three hours later, take them all.

## Evidence

- In [a test on a fork](https://github.com/ethereum/pq-chain-analysis/blob/2436a9b22b9d19122fc1570a690f96306ba86eca/optics-bridges/run.txt), one signature of the updater's key emptied the bridge of its WETH, USDC, USDT and DAI.
- The contract that receives Celo's messages [asks for the updater's signature](https://etherscan.io/address/0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04#code) and checks it with ECDSA only.
- A Safe with three signatures [is the governor](https://etherscan.io/address/0x42303634f37956687fb7ff2c6146ac842481a052#readProxyContract), and governance can upgrade the check.

## Reviewer notes

### Mechanism

- The bridge takes a message only from a replica listed in its connection manager. Celo's replica stores one updater. `update` accepts any new root the updater signed over the last one. After the wait, anyone proves a message against that root and the bridge transfers the named token and amount.
- The code never asks an account for an ERC-1271 answer, so another updater account alone does not fix it. The replica reads its code from a beacon that governance can change.
- A watcher key can switch the replica off during the wait. It is one ECDSA key too, and it acts only if someone notices.

### Checks

Who can fix it:

- The governor is a Safe on Ethereum, 0x5fa96b62, that needs three of seven owners. The replica has no function that replaces the updater, so the fix is an upgrade, which this Safe can order at once.
- A second Safe, 0x2bb2a5a7, four of seven, can put governance into recovery one second after it asks and then has the same powers.
- The governor Safe has run two orders, the later on 2021-12-10. At least one owner of the second Safe is in use: 0x7519db53 sent a transaction on 2026-12-21. Nothing shows that the owners can no longer sign.

What was read:

- Fork test at the block: all four tokens leave; one second before the wait ends no message is accepted; a key that is not the updater's is refused. The updater's address was swapped for a test key's.
- Rated MEDIUM: an upgrade by the project's governance fixes it, with no protocol change.
- The value counts the tokens the tool prices; the bridge holds others.

### History

- 2026-12-30: filed by parithosh:01a257b2-46d3, from the search for contracts that act as owner on another chain's message.
- 2026-12-30: after skylenet's reading (#6603), the Safe that makes the fix is shown ordering it; its past orders have checks.
