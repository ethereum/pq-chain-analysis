---
id: multisigv1-b203e117-signed-shortcut-lost
format: 2
title: Multisig owners with real code lose signing but still confirm directly
status: confirmed
severity: INFORMATIONAL
justification: 'An owner with real code still confirms and executes by direct call: nothing locks.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb203e1170a30e68dc5b20aac08aa42619842c79e'
  name: MultiSigV1
  code: verified
  code_url: https://etherscan.io/address/0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a#code
  proxy_of: '0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xca30217205742ecdc440b736aa65e0d28bd823c2'
value:
  usd: 150187301
  basis: held
activity: {}
impact: liveness
action: 'Owners moving to real code: approve with confirmTransaction instead of signatures.'
evidence_level: source
checks:
- id: direct
  source: '0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a'
  file: MultiSigV1.sol
  lines:
  - 1002
  - 1010
  has: ownerExists(msg.sender)
  says: an owner, including one with code, confirms and executes by calling directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a'
  file: MultiSigV1.sol
  lines:
  - 1359
  - 1364
  has: address owner = ecrecover(digest, vs[i], rs[i], ss[i]);
  says: each co-owner signature is recovered with ecrecover and must be an owner
  for:
  - evidence-1
  - what
- id: o1
  code: '0x44c341ad187d48eafb7df892f9d4411827bb9527'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0xedf1b98a188b2d496797b14b6b28a0f3afe5bc10'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x967a529baa2dc7cec989a073ca9a81d8a80540ca'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x739463da605ae91de81d2fccd534623320166349'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: owners
  call: '0xb203e1170a30e68dc5b20aac08aa42619842c79e'
  fn: getOwners()(address[])
  is:
  - '0x44c341ad187d48eafb7df892f9d4411827bb9527'
  - '0xedf1b98a188b2d496797b14b6b28a0f3afe5bc10'
  - '0x967a529baa2dc7cec989a073ca9a81d8a80540ca'
  - '0x739463da605ae91de81d2fccd534623320166349'
  says: the wallet has four owners
  for:
  - what
- id: required
  call: '0xb203e1170a30e68dc5b20aac08aa42619842c79e'
  fn: required()(uint256)
  is: 3
  says: three owners must approve
  for:
  - what
- id: sender
  source: '0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a'
  file: MultiSigV1.sol
  line: 1332
  has: require(isOwner[msg.sender], "MS90");
  says: executeTxWithPermits must be sent by an owner
  for:
  - justification
  - what
- id: threshold
  source: '0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a'
  file: MultiSigV1.sol
  line: 1336
  has: require(rs.length + 1 == required, "MS94");
  says: the sender plus required - 1 signatures
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multisig owners with real code lose signing but still confirm directly. This 3-of-4 wallet runs
    a transaction when one owner sends it with two other owners'' ECDSA signatures, or when owners confirm it by
    direct calls. An owner whose account takes real code can no longer sign (an EIP-7702 delegation still can),
    but still confirms directly. ''Owners moving to real code: approve with confirmTransaction instead of signatures.''
    INFORMATIONAL PQ-19 (confirmed), moved from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This 3-of-4 wallet runs a transaction when one owner sends it with two other owners' ECDSA signatures, or when owners confirm it by direct calls. An owner whose account takes real code can no longer sign (an EIP-7702 delegation still can), but still confirms directly.

## Evidence

- [MultiSigV1](https://etherscan.io/address/0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a#code) recovers co-owner signatures with ecrecover; confirmTransaction lets an owner approve by calling.

## Reviewer notes

### Mechanism

executeTxWithPermits requires msg.sender to be an owner and required - 1 co-owner signatures recovered with ecrecover. The Gnosis base also lets owners submit, confirm and execute by msg.sender, which an owner with real code can still do. Owners can be replaced by the wallet (ownersImmutable false).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock: the direct confirm path needs no signature.
- Ruled out: owners already with code: none at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
