---
id: bridge-fe8dd8c0-rotate-signer-before-migrating
format: 2
title: Bridge relay must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Relays are matched by ECDSA recovery; a relay moving to real code would need replacing first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb#code
  proxy_of: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6509d3a139f9c556d15289b9455860a7ad261944'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  has: contract Bridge is
  says: the contract declaration
  line: 29
  for:
  - name
- id: impl
  storage: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  says: the implementation slot holds the source's address
  for:
  - proxy_of
- id: map
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  has: mapping (uint32 => mapping(address => bool)) public relays;
  says: relays are stored per round
  line: 34
  for:
  - justification
  - what
- id: recover
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  has: tryRecover(signature);
  says: the signature is recovered with ECDSA
  lines:
  - 248
  - 255
  for:
  - justification
  - what
- id: count
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  has: if (isRelay(round, signer) && !isBanned(signer)) {
  says: a recovered signer counts when it is a relay
  line: 415
  for:
  - evidence-1
  - justification
  - what
- id: granted
  logs: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  topic: '0x94819138a8ba708dfe846523a28de6ec7c2838e707270e6be73644534e5979ef'
  from: 25539102
  to: 25539102
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  has: cb0a24ad4f840f09cda4b36a1d2d84e58c749e5b
  says: a RoundRelay event of round 2 names this relay
  for:
  - notes
- id: relay
  call: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  fn: relays(uint32,address)(bool)
  args:
  - '2'
  - '0xcb0a24ad4f840f09cda4b36a1d2d84e58c749e5b'
  is: true
  says: the address is a relay of round 2 at the block
  for:
  - what
- id: code
  code: '0xcb0a24ad4f840f09cda4b36a1d2d84e58c749e5b'
  is: empty
  says: the relay has no code
  for:
  - what
- id: nonce
  nonce: '0xcb0a24ad4f840f09cda4b36a1d2d84e58c749e5b'
  is: 0
  says: the relay has sent no transactions
  for:
  - what
- id: last
  call: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  fn: lastRound()(uint32)
  is: 2
  says: lastRound reads 2
  for:
  - notes
- id: paused
  call: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - notes
- id: minsig
  call: '0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b'
  fn: minimumRequiredSignatures()(uint32)
  is: 3
  says: minimumRequiredSignatures reads 3
  for:
  - notes
- id: forcefn
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  lines:
  - 267
  - 276
  has: require(msg.sender == roundSubmitter
  says: forceRoundRelays requires the round submitter then calls _setRound
  for:
  - what
- id: setfn
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  lines:
  - 296
  - 323
  has: verifySignedTvmEvent(
  says: setRoundRelays verifies signatures then calls _setRound
  for:
  - what
- id: setround
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  lines:
  - 376
  - 399
  has: relays[round][relay] = true;
  says: _setRound sets the relays
  for:
  - what
- id: forcecall
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  line: 273
  has: _setRound(lastRound + 1, _relays, roundEnd);
  says: forceRoundRelays calls _setRound
  for:
  - what
- id: setcall
  source: '0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb'
  file: contracts/bridge/Bridge.sol
  line: 320
  has: _setRound(round, _relays, roundEnd);
  says: setRoundRelays calls _setRound
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xfe8dd8c0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Relays are matched by ECDSA recovery; a relay moving to real code would
    need replacing first.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 415 (in _countRelaySignatures, 401) counts a signer that isRelay and not banned; forceRoundRelays (273) and setRoundRelays (320) call _setRound; the relay read is backed."
  claims: "d95cb4bc3fe1b7bd362ded80276c8f8ffedd219372946a3cf019546d9897925f"
related: []
---

## What happens

A signature counts when the recovered signer is a relay of the round and not banned. forceRoundRelays needs sender roundSubmitter, setRoundRelays verified signatures; both call _setRound, which sets relays. One relay read here, 0xcb0a24ad4f840f09cda4b36a1d2d84e58c749e5b: code empty, nonce reads 0.

## Evidence

- [_countRelaySignatures](https://etherscan.io/address/0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb#code) checks each recovered signer with isRelay.

## Reviewer notes

### Mechanism

recover shows the ECDSA recovery; count shows the isRelay and not-banned test; map the relay mapping; forcefn, setfn and setround the installers. granted, relay, code and nonce read one relay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Only one relay of round 2 was read; the others were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
