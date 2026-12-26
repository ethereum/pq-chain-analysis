---
id: contract-17e410df-rotate-signer-before-migrating
format: 2
title: Dola receiver deliveries stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, withdrawals lock for good, unless Dola registers a new spender first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  name:
  project:
  label:
  code: decompiled
  code_url: code/1379ac53f8611b172c4ba0db7b727c4d8be71279e24fc39d28e8452176d5cc0d.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Dola: register a spender that needs no guardian on the pool, by governance message, before seven guardians' accounts take real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the decompiled path verifies its messages through Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "9f306e42e8b5ba889cea2f96521847546eb93a8f263754ba07d1130fda1be63f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: pool users lose unless Dola registers another spender by a guardian-signed message first (gov-register, pool-register, spender-only). Card corrected. Checks re-ran."
  claims: "10422371279fa6bb232863adca8ae7daf911f14ee384bba381c300d25ed166f8"
related: []
unfixed: third-party
checks:
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for: [notes]
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for: [notes]
- id: core
  call: '0x17e410df2f4c54785d05b18bb58a312047620bf9'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0x17e410df2f4c54785d05b18bb58a312047620bf9'
  has: 'c0fd8bde'
  says: 'the runtime code calls the core bridge parseAndVerifyVM selector'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0x17e410df2f4c54785d05b18bb58a312047620bf9'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: no-upgrade
  selector: '0x17e410df2f4c54785d05b18bb58a312047620bf9'
  fn: upgradeTo(address)
  absent: true
  says: 'there is no upgrade function'
  for:
  - justification
  - evidence-2
- id: no-upgrade2
  selector: '0x17e410df2f4c54785d05b18bb58a312047620bf9'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: 'there is no upgrade-and-call function'
  for:
  - justification
  - evidence-2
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
- id: "calls-core"
  bytecode: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, notes]
- id: "gov-register"
  selector: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "registerSpender(bytes)"
  says: "a governance message can add a spender to the pool"
  for: [what, justification, action, notes]
- id: "gov-delete"
  selector: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "deleteSpender(bytes)"
  says: "a governance message can delete a spender"
  for: [notes]
- id: "pool-register"
  selector: "0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"
  fn: "registerSpender(address)"
  says: "the pool lets a spender register another one"
  for: [what, justification, action, notes]
- id: "spender-now"
  call: "0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"
  fn: "allSpenders(uint256)(address)"
  args: ["0"]
  is: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  says: "this adapter is the pool's first spender"
  for: [what, justification, notes]
- id: "spender-only"
  call: "0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"
  fn: "allSpenders(uint256)(address)"
  args: ["1"]
  reverts: true
  says: "the pool has no second spender"
  for: [justification, notes]
---

## What happens

This adapter pays withdrawals from Dola's pool when a Wormhole message asks for them. The relayer can't make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes, not even one that admits a new adapter. Users' money in the pool then locks.

## Evidence

- [Contract](code/1379ac53f8611b172c4ba0db7b727c4d8be71279e24fc39d28e8452176d5cc0d.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/1379ac53f8611b172c4ba0db7b727c4d8be71279e24fc39d28e8452176d5cc0d.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

Users of the pool lose. registerSpender passes a governance message on to the pool, whose only spender is this adapter. That message needs the guardians' signatures too, so it works only before seven of them migrate.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed from the decompiled path; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): The card now says who loses. HIGH stands without the guardians' own vote: Dola's own registerSpender message prevents it, if made in time.
