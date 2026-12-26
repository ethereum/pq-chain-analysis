---
id: swiftsource-95a479e2-rotate-signer-before-migrating
format: 2
title: SwiftSource refunds stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, open deposits lock, unless Mayan first sets another refund verifier."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x95a479e230f91968e97b12013868bf7b165dea62"
  name: "SwiftSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95a479e230f91968e97b12013868bf7b165dea62#code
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
  claims: "6d9319d2f709a859332cd0aa6fde178d42dbea2527915f1579157d1dedaadd4d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH: corrected on reading: unlocks keep the core for good, but Mayan can set another refund verifier while guardians still sign (refund-other, refund-setter), which returns open deposits. Checks re-ran."
  claims: "799253c9e272c762789da979e1d23b74d08e4d8db2da2243f02b4713258070a1"
related: []
unfixed: third-party
checks:
- id: core
  call: '0x95a479e230f91968e97b12013868bf7b165dea62'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x95a479e230f91968e97b12013868bf7b165dea62'
  file: src/swift/SwiftSource.sol
  line: 259
  has: '(vm, valid,reason) = wormhole.parseAndVerifyVM(encodedVm);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x95a479e230f91968e97b12013868bf7b165dea62'
  file: src/swift/SwiftSource.sol
  line: 30
  has: 'IWormhole public immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0x95a479e230f91968e97b12013868bf7b165dea62'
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
  selector: '0x95a479e230f91968e97b12013868bf7b165dea62'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x95a479e230f91968e97b12013868bf7b165dea62'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
- id: "pay"
  source: "0x95a479e230f91968e97b12013868bf7b165dea62"
  file: "src/swift/SwiftSource.sol"
  line: 245
  has: "IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));"
  says: "the deposit goes to the receiver named in the message"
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
- id: refund-other
  source: '0x95a479e230f91968e97b12013868bf7b165dea62'
  file: SwiftSource.sol
  line: 257
  has: '(vm, valid,reason) = refundVerifier.parseAndVerifyVM(encodedVm);'
  says: a fast refund asks the refund verifier, not the Wormhole core
  for: [what, justification, action, notes]
- id: refund-setter
  source: '0x95a479e230f91968e97b12013868bf7b165dea62'
  file: SwiftSource.sol
  line: 417
  has: 'function setRefundVerifier(bytes memory encodedVm) public {'
  says: Mayan's guardian account can replace the refund verifier
  for: [what, justification, action, notes]
- id: refund-setter-message
  source: '0x95a479e230f91968e97b12013868bf7b165dea62'
  file: SwiftSource.sol
  line: 421
  has: 'IWormhole(wormhole).parseAndVerifyVM(encodedVm);'
  says: it needs a guardian-signed message for that, so only before seven guardians migrate
  for: [what, justification, action, notes]
---

## What happens

This contract holds users' deposits for cross-chain swaps until a Wormhole message releases them. Once seven of the 19 guardians' accounts take real code, no message passes, because whoever submits it can't make a guardian vouch. Open deposits lock, unless Mayan has set another refund verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x95a479e230f91968e97b12013868bf7b165dea62#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x95a479e230f91968e97b12013868bf7b165dea62#code) has no function that replaces Wormhole core.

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
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum (seven migrated guardians stop the path, one does not).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only another refund verifier, which the contract's own operator sets, or a new guardian set prevents it in time.
