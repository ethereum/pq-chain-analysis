---
id: squeekcore-e09d1225-rotate-signer-before-migrating
format: 2
title: SqueekCore reporter key must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Settlement stops accepting the reporter once its account takes real code; the guardian can then replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe09d1225ccded955234cfbae6c681a8cf3dee2dc'
  name: SqueekCore
  code: verified
  code_url: https://etherscan.io/address/0xef27a471a3e5e118b4079e4123a2a07d4f250d2a#code
  proxy_of: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  copies: 2
  family: 7ea27ae64450842055652bb2365c14f4
  upgradeable: 'yes'
  admin: '0x98ba8f84d5c299d24e9d6e1aae80c24e87547c26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Pause, then replace the reporter key with setReporter before moving the reporter's account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  file: src/SqueekCore.sol
  line: 204
  has: signer != s.reporter
  says: the recovered signer must equal the stored reporter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  file: src/SqueekCore.sol
  line: 282
  has: function setReporter(address newReporter) external onlyGuardian whenPaused {
  says: the guardian replaces the reporter, only while paused
  for:
  - action
  - justification
  - what
- id: nocode
  source: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  file: src/SqueekCore.sol
  line: 284
  has: newReporter.code.length != 0
  says: a new reporter with code is refused
  for:
  - action
  - what
- id: pausedonly
  source: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  file: src/SqueekCore.sol
  line: 282
  has: onlyGuardian whenPaused
  says: setReporter needs the guardian and a paused core
  for:
  - action
  - justification
  - what
- id: gate
  source: '0xef27a471a3e5e118b4079e4123a2a07d4f250d2a'
  file: src/SqueekCore.sol
  line: 177
  has: ) external whenNotPaused {
  says: submitRounds needs a core that is not paused
  for:
  - what
- id: paused
  call: '0xe09d1225ccded955234cfbae6c681a8cf3dee2dc'
  fn: paused()(bool)
  is: false
  says: settlement is not paused
  for:
  - what
- id: cfg
  call: '0xe09d1225ccded955234cfbae6c681a8cf3dee2dc'
  data: '0x6c70bee9'
  is: '0xe22d5183ba5f81514c9d385f07396e670d56f3654b99caa46fd60df8bfc9f295000000000000000000000000000000000000000000000000000000006ad4f67700000000000000000000000000000000000000000000000000000000000002580000000000000000000000000000000000000000000000000000000000002710000000000000000000000000000000000000000000000000000000000000001000000000000000000000000059df566d1338cd136462375a1175087c7524a8ca0000000000000000000000005e500fa1c7519fc82ff85abd5383ec6e39a7a6900000000000000000000000000000000000000000000000000000000000002a7b0000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000003b9aca00'
  says: the configuration lists the guardian and the reporter
  for:
  - notes
- id: rcode
  code: '0x5e500fa1c7519fc82ff85abd5383ec6e39a7a690'
  is: empty
  says: the reporter has no code
  for:
  - what
- id: rnonce
  nonce: '0x5e500fa1c7519fc82ff85abd5383ec6e39a7a690'
  is: 0
  says: the reporter has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe09d1225, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the stored reporter is checked with plain ecrecover, no ERC-1271 path; the
    guardian can replace it only while paused and only with an account that has no code; the card does not say who
    controls the guardian; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitRounds (SqueekCore.sol:171-204) needs ecrecover signer == s.reporter; setReporter (282-284) is guardian+paused, refuses code; reporter 0x5e50 has no code, nonce 0; paused false."
  claims: "b86de020d1d1857840b20377bbc1d54e6b0cdddabdaa373d31f995f55151c150"
related: []
---

## What happens

SqueekCore settles a batch only when the stored reporter signed it with ECDSA. If the reporter's account takes real code, settlement reverts. The reporter has no code and sent no transaction; settlement is not paused. Only while paused can the guardian replace it, with an account that has no code.

## Evidence

- [submitRounds](https://etherscan.io/address/0xe09d1225ccded955234cfbae6c681a8cf3dee2dc#code) recovers the signature and compares it with the stored reporter.

## Reviewer notes

### Mechanism

cmp: the recovered address is compared with the stored reporter. ecdsa: the recovery is the ecrecover precompile with no ERC-1271 branch. setter, nocode, pausedonly: the guardian replaces the reporter while paused with a code-free account. gate: submitRounds runs only when not paused; paused shows it is not.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: cmp and ecdsa show no ERC-1271 path for a reporter with real code.
- Ruled out: cfg shows the stored reporter; rcode and rnonce show it has no code and no transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
