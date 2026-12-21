---
id: contract-a3d2fea7-rotate-signer-before-migrating
format: 2
title: USDT bridge releases stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the owner cannot replace the verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  name:
  project:
  label:
  code: decompiled
  code_url: code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa665151933cfa41b1a28681408ec01efdf69ee7d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a successor before any Wormhole guardian account takes real code; the owner cannot change the verifier.
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: emergencyRefund (0x70e5deb9) repays a deal's depositor in USDT after 604,800 s with no message, so impact liveness; the fixed Wormhole core's 13-of-19 quorum gates receiveMessage"
  claims: "0517708b1b878b32e12d5815f2459abe4a34df7debde129f95883bf520d59b0e"
related: []
unfixed: third-party
checks:
- id: core
  call: '0xa3d2fea768b22af36022e94f639ecddcb320dd07'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xa3d2fea768b22af36022e94f639ecddcb320dd07'
  has: 'f953cec7'
  says: 'the runtime exposes receiveMessage, whose decompiled body calls parseAndVerifyVM'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xa3d2fea768b22af36022e94f639ecddcb320dd07'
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
- id: refund
  bytecode: '0xa3d2fea768b22af36022e94f639ecddcb320dd07'
  has: '70e5deb9'
  says: 'the runtime exposes emergencyRefund, which pays a deal depositor its USDT with no message'
  for:
  - what
  - notes
- id: grace
  bytecode: '0xa3d2fea768b22af36022e94f639ecddcb320dd07'
  has: '62093a80'
  says: 'the runtime carries the 604,800-second (seven-day) grace period emergencyRefund waits for'
  for:
  - notes
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. The owner cannot replace the Wormhole verifier.

## Evidence

- [Contract](code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The owner cannot replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

emergencyRefund (0x70e5deb9) lets a deal's depositor, and only the depositor, take its USDT back once seven days (604,800 seconds) have passed since the deal; it calls USDT directly and checks no Wormhole message. So the guardians' path stopping delays a deal but does not lock it: impact liveness. At the block the only recorded deals, 1 and 2, are the owner's finished 0.2 USDT tests.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The owner cannot replace the Wormhole verifier.
- emergencyRefund and its seven-day wait are checked in the runtime bytecode.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate with the question below.
- 2026-12-21: #4222 (third reader): confirmed; emergencyRefund returns a deal's USDT to its depositor after seven days with no message, so impact liveness.
