---
id: wormholemessenger-7f02294f-rotate-signer-before-migrating
format: 2
title: WormholeMessenger delivery stops if guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: "It stops if seven guardians' accounts take real code, but no transfer depends on it: the bridge uses another messenger."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7f02294f065a605c8d21d9812b8d1de7e5e1da74"
  name: "WormholeMessenger"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f02294f065a605c8d21d9812b8d1de7e5e1da74#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep this messenger out of use; the bridge's owner has already set another one."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the contract verifies its messages through the fixed Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "0012c04058272a72d11893796b9d4e6025814fbcd43df3a4932987ffae7e6361"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL on reading: the bridge that read this messenger uses another one now (bridge-then, bridge-now), so nobody's money waits on it. Impact corrected to liveness. Checks re-ran."
  claims: "7877e5e2558af7d0358d4ead7372aaffe51ec7083677f027547ec684954ba9d2"
related: []
unfixed: third-party
checks:
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for:
  - notes
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - notes
- id: core
  bytecode: '0x7f02294f065a605c8d21d9812b8d1de7e5e1da74'
  has: '98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the runtime code embeds Wormhole core'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x7f02294f065a605c8d21d9812b8d1de7e5e1da74'
  file: contracts/WormholeMessenger.sol
  line: 64
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedMsg);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x7f02294f065a605c8d21d9812b8d1de7e5e1da74'
  file: contracts/WormholeMessenger.sol
  line: 15
  has: 'IWormhole private immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0x7f02294f065a605c8d21d9812b8d1de7e5e1da74'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: bridge-then
  storage: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  slot: '0x9'
  at: 18000000
  is: '0x0000000000000000000000007f02294f065a605c8d21d9812b8d1de7e5e1da74'
  says: "the bridge asked this messenger at block 18,000,000"
  for: [what, notes]
- id: bridge-now
  storage: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  slot: '0x9'
  is: '0x0000000000000000000000004074ab30ec58f97bbb65dc16de42efeb9eba3b62'
  says: "the bridge asks another messenger at the block"
  for: [what, justification, action, notes]
- id: bridge-asks
  source: '0x609c690e8f7d68a59885c9132e812eebdaaf0c9e'
  file: 'Bridge.sol'
  line: 143
  has: 'require(this.hasReceivedMessage(messageWithSender, messenger), "Bridge: no message");'
  says: "the bridge pays a transfer only if its messenger reports the message"
  for: [what, notes]
---

## What happens

This messenger once told a bridge which Wormhole messages had arrived. The bridge now asks another messenger, so no transfer depends on this one. Once seven of the 19 guardians' accounts take real code it accepts no message, and nothing in it replaces the Wormhole verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x7f02294f065a605c8d21d9812b8d1de7e5e1da74#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x7f02294f065a605c8d21d9812b8d1de7e5e1da74#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The bridge pays on the word of the messenger in its storage slot 9, which is now 0x4074ab30.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum (seven migrated guardians stop the path, one does not).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH back to INFORMATIONAL, impact liveness (was funds-locked): the bridge that read it uses another messenger now, so nobody's money waits.
