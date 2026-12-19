---
id: acl-063ad95a-rotate-signer-before-migrating
format: 2
title: Owner keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Owner signatures are recovered with ecrecover; owners can be replaced through signed proposals first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  name: ACL
  code: verified
  code_url: https://etherscan.io/address/0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00ad504d2c02e0ddbf660bc35926712d0f0fea9e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner key through proposeOwner and replace before that owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: contract ACL {
  says: the contract declaration line
  line: 50
  for:
  - name
  - what
- id: hdr
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: function mulsigauth(
  says: the signature check function header
  line: 120
  for:
  - evidence-1
  - what
- id: body
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: ecrecover(
  says: mulsigauth recovers each signature with ecrecover
  lines:
  - 120
  - 147
  for:
  - evidence-1
  - what
- id: recover
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: address owner = ecrecover(_hash, v[i], r[i], s[i]);
  says: the recovery line
  line: 134
  for:
  - justification
- id: isowner
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: require(_i != 0, "is not owner");
  says: the recovered address must have a non-zero index in the owner set
  line: 136
  for:
  - evidence-1
  - what
- id: hdr-propose
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: function proposeOwner(
  says: header of proposeOwner
  line: 165
  for:
  - action
  - what
- id: propose-auth
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: mulsigauth(totalHash, v, r, s, msg.sender);
  says: proposeOwner calls mulsigauth
  line: 173
  for:
  - justification
  - what
- id: propose-set
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: pending_owner = who;
  says: proposeOwner stores the proposed owner
  line: 174
  for:
  - action
  - what
- id: hdr-replace
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: function replace(
  says: header of replace
  line: 196
  for:
  - action
  - what
- id: replace-guard
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: require(msg.sender == pending_owner, "sender is not pending_owner");
  says: replace is called by the pending owner
  line: 197
  for:
  - what
- id: replace-rm
  source: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  file: ACL.sol
  has: require(_remove(who), "removed address is not owner");
  says: replace removes an owner
  line: 199
  for:
  - action
  - justification
  - what
- id: owners
  call: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  fn: owners()(address[])
  is:
  - '0x4abe902f0b7CE67cA7897dc5aB2F0b5c15e63F78'
  - '0x00ad986f1F4FbB6cbe1A385248D61C5F989F3713'
  - '0xA05b770842F60Cdf66DcCB06B8931d59AdAf1802'
  says: the owner list the contract reads
  for:
  - what
- id: nonce-read
  call: '0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd'
  fn: nonce()(uint256)
  is: '0'
  says: the contract's nonce reads 0
  for:
  - what
- id: code1
  code: '0x4abe902f0b7ce67ca7897dc5ab2f0b5c15e63f78'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: nonce1
  nonce: '0x4abe902f0b7ce67ca7897dc5ab2f0b5c15e63f78'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - what
- id: code2
  code: '0x00ad986f1f4fbb6cbe1a385248d61c5f989f3713'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: nonce2
  nonce: '0x00ad986f1f4fbb6cbe1a385248d61c5f989f3713'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - what
- id: code3
  code: '0xa05b770842f60cdf66dccb06b8931d59adaf1802'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: nonce3
  nonce: '0xa05b770842f60cdf66dccb06b8931d59adaf1802'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x063ad95a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Owner signatures are recovered with ecrecover; owners can be replaced through
    signed proposals first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mulsigauth header/ecrecover/owner-index lines (120,134,136), proposeOwner (165,173,174), replace (196,197,199) each have a source check; owners() read, nonce 0, and code/nonce of all three owners checked; open question on later signature counts is stated, card stays candidate."
  claims: "9613b0203dce5edc4d969b16023e5bf9a81ecc0d8e6204f84d3a0f035fa1a4e6"
related: []
---

## What happens

ACL recovers signatures in mulsigauth with ecrecover and requires the recovered address to be an owner. The three owners read have no code and sent no transaction; the nonce reads 0. Signed by owners, proposeOwner names a new owner, who calls replace to remove one.

## Evidence

- [mulsigauth](https://etherscan.io/address/0x063ad95a0fdc69269960a257c7e9bfa3629ac4dd#code) recovers each signature with ecrecover and requires the address to be an owner.

## Reviewer notes

### Mechanism

body: mulsigauth recovers each signature; isowner: the recovered address must be in the owner set; propose-auth, propose-set, replace-guard, replace-rm: a new owner is proposed by signature and calls replace.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owners, code1, code2, code3, nonce1, nonce2, nonce3 show the owner accounts read at the block.

### Questions

- Whether the owners' signature counts and weights at a later call are met depends on the call's inputs, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
