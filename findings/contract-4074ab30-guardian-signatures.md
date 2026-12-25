---
id: contract-4074ab30-guardian-signatures
format: 2
title: "Allbridge pools pay out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures pay out the pools; the bridge's owner can set another messenger or stop swaps."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4074ab30ec58f97bbb65dc16de42efeb9eba3b62"
  name:
  project:
  label:
  code: decompiled
  code_url: code/6921958ca14619fae4cd963fe29eff96b64ebe67608d05dbc09a4c94204bfb74.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Set a messenger with post-quantum signatures on the bridge, and stop swaps until it is in place."
evidence_level: source
checks:
- id: "calls-core"
  bytecode: "0x4074ab30ec58f97bbb65dc16de42efeb9eba3b62"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "receivemessage-fn"
  selector: "0x4074ab30ec58f97bbb65dc16de42efeb9eba3b62"
  fn: "receiveMessage(bytes)"
  says: "anyone may submit a message"
  for: [evidence-1, notes]
- id: "ask"
  source: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  file: "contracts/Bridge.sol"
  line: 143
  has: "require(this.hasReceivedMessage(messageWithSender, messenger), \"Bridge: no message\");"
  says: "the bridge pays only after asking the messenger"
  for: [what, evidence-1, justification]
- id: "ask-wh"
  source: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  file: "contracts/MessengerGateway.sol"
  line: 79
  has: "return wormholeMessenger.receivedMessages(message) != 0;"
  says: "for Wormhole messages it reads the mark this contract stores"
  for: [what, evidence-1]
- id: "messenger-slot"
  storage: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  slot: "0x9"
  is: "0x0000000000000000000000004074ab30ec58f97bbb65dc16de42efeb9eba3b62"
  says: "the bridge names this contract as its Wormhole messenger"
  for: [what, evidence-1]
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
- id: "set-messenger"
  call: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  data: "0x9bb55742000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  is: "0x"
  says: "the bridge's owner can set another Wormhole messenger"
  for: [justification, action, notes]
- id: "set-messenger-other"
  call: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  data: "0x9bb55742000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "nobody else can"
  for: [justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the relay or mint path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "a47ead33b2b35fd461aadd0702abe57a80d50a289d90b61aae41e9131df61934"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-4074ab30-rotate-signer-before-migrating
---

## What happens

This contract tells the Allbridge Core bridge which transfers from other chains are genuine, and the bridge then pays from its liquidity pools. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can invent transfers and drain the pools.

## Evidence

- [receiveMessage](code/6921958ca14619fae4cd963fe29eff96b64ebe67608d05dbc09a4c94204bfb74.sol) marks a message as received once Wormhole's core bridge verifies it; the [bridge](https://etherscan.io/address/0x609c690e8f7d68a59885c9132e812eebdaaf0c9e#code) pays on that mark.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

Decompiled code. receiveMessage calls the core bridge's parseAndVerifyVM, checks the emitter and stores the message hash. receiveTokens on the bridge asks hasReceivedMessage, which reads that mark when the caller names Wormhole as the messenger, and pays from the pool of the token. The bridge's owner sets the messenger by a direct call. Swaps on this bridge are stopped at the block; its owner can start them again. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 4,824 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x01a494079dcb715f622340301463ce50cd69a4d0
- Sourcify and Etherscan for 0x4074ab30ec58f97bbb65dc16de42efeb9eba3b62: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: Allbridge's own validators standing in the way: the caller picks the messenger.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
