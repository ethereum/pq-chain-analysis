---
id: contract-f4830e4f-guardian-signatures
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
  address: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Set a messenger with post-quantum signatures on the bridge, and stop swaps until it is in place."
evidence_level: source
checks:
- id: "core"
  call: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "receivemessage-fn"
  selector: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  fn: "receiveMessage(bytes)"
  says: "anyone may submit a message"
  for: [evidence-1, notes]
- id: "ask"
  source: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  file: "Bridge.sol"
  line: 3300
  has: "require(this.hasReceivedMessage(messageWithSender, messenger), \"Bridge: no message\");"
  says: "the bridge pays only after asking the messenger"
  for: [what, evidence-1, justification]
- id: "ask-wh"
  source: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  file: "Bridge.sol"
  line: 3128
  has: "return wormholeMessenger.receivedMessages(message);"
  says: "for Wormhole messages it reads the mark this contract stores"
  for: [what, evidence-1]
- id: "messenger-slot"
  storage: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  slot: "0x5"
  is: "0x000000000000000000000001f4830e4f739c8eb04efdbf346bae5c82163da83f"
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
  call: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  data: "0x9bb55742000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  is: "0x"
  says: "the bridge's owner can set another Wormhole messenger"
  for: [justification, action, notes]
- id: "set-messenger-other"
  call: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  data: "0x9bb55742000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "nobody else can"
  for: [justification, action, notes]
- id: "withdraw"
  selector: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  fn: "withdrawGasTokens(uint256)"
  says: "the runtime exposes withdrawGasTokens, which the decompiled code limits to the owner and pays to it"
  for: [whose]
- id: "owner"
  call: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  fn: "owner()(address)"
  is: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  says: "the owner is the operator account named as admin"
  for: [whose, admin]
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
  claims: "5e758df2efe34b086466cbd92e4f9d2dbd77b5a7558e766589de10fa63a3e2d1"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-f4830e4f-rotate-signer-before-migrating
---

## What happens

This contract tells the first Allbridge Core bridge which transfers from other chains are genuine, and the bridge then pays from its liquidity pools. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can invent transfers and drain the pools.

## Evidence

- [receiveMessage](code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol) marks a message as received once Wormhole's core bridge verifies it; the [bridge](https://etherscan.io/address/0xa314330482f325d38a83b492ef6b006224a3bea9#code) pays on that mark.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

Decompiled code. receiveMessage calls the core bridge's parseAndVerifyVM, checks the emitter and stores the message hash. receiveTokens on the bridge asks hasReceivedMessage, which reads that mark when the caller names Wormhole as the messenger, and pays from the pool of the token. The bridge's owner sets the messenger by a direct call. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 4,617 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x01a494079dcb715f622340301463ce50cd69a4d0
- Sourcify and Etherscan for 0xf4830e4f739c8eb04efdbf346bae5c82163da83f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $2
- Ruled out: Allbridge's own validators standing in the way: the caller picks the messenger.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
