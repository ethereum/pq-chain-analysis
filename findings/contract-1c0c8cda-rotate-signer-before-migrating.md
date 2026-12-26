---
id: contract-1c0c8cda-rotate-signer-before-migrating
format: 2
title: SwiftDest settlements stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, open deposits lock, unless Mayan first sets another refund verifier."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  name:
  project:
  label:
  code: decompiled
  code_url: code/de10454db7a2a83bd16c6619ee39b0df1a17f158e8c37a01e9bbd00d7f5ee589.sol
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
action: "Mayan: set a refund verifier that needs no guardian, or close the open orders, before seven guardians' accounts take real code."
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
  claims: "d5015b3dba99d7299014d484f5742c6b4e22f381a18f2e58fae52549e1c0d563"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH: corrected on reading: unlocks keep the core for good, but Mayan can set another refund verifier while guardians still sign (refund-setter, refund-fast), which returns open deposits. Checks re-ran."
  claims: "92a3bc0be6beef92c554d2c18b8900cb9a65b1e0ea4758f0976b67ca5b4982d4"
related: []
unfixed: third-party
checks:
- id: core
  call: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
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
- id: no-upgradeto
  selector: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
- id: "calls-core"
  bytecode: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, notes]
- id: "unlocksingle-fn"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "unlockSingle(bytes)"
  says: "the contract unlocks one order on a message"
  for: [what, notes]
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
- id: refund-setter
  selector: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
  fn: setRefundVerifier(bytes)
  says: Mayan's guardian account can replace the refund verifier by a verified message
  for: [what, justification, action, notes]
- id: refund-fast
  selector: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
  fn: refundOrder(bytes,bool)
  says: a refund can be asked as a fast one, which the refund verifier checks
  for: [what, justification, action, notes]
- id: refund-now
  call: '0x1c0c8cda49eaf0304791a7258d95089b4543e6fc'
  fn: refundVerifier()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: today the refund verifier is the Wormhole core too
  for: [what, justification, notes]
---

## What happens

This contract holds users' deposits for cross-chain swaps until a Wormhole message releases them. Once seven of the 19 guardians' accounts take real code, no message passes, because whoever submits it can't make a guardian vouch. Open deposits lock, unless Mayan has set another refund verifier.

## Evidence

- [Contract](code/de10454db7a2a83bd16c6619ee39b0df1a17f158e8c37a01e9bbd00d7f5ee589.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/de10454db7a2a83bd16c6619ee39b0df1a17f158e8c37a01e9bbd00d7f5ee589.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

A solver fills the user's order on the other chain and is repaid from the deposit here by a guardian-signed unlock message. Mayan's guardian account can replace the verifier of fast refunds with setRefundVerifier, by a message that the guardians sign, so it must do it before seven of them migrate. The verifier of unlocks is fixed.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The owner cannot replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The owner cannot replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed from the decompiled path; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only another refund verifier, which the contract's own operator sets, or a new guardian set prevents it in time.
