---
id: cdkdatacommittee-26dbad29-rotate-signer-before-migrating
format: 2
title: Data committee members must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a member moves to real code; the owner can replace members first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26dbad29188d5127f31f5a313b00f8faec1dcc30'
  name: CDKDataCommittee
  code: verified
  code_url: https://etherscan.io/address/0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d#code
  proxy_of: '0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d'
  copies: 15
  family: 5f3e654480fc8131ae5f117b78ceec2d
  upgradeable: 'yes'
  admin: '0x2101245fde1760ebaaa27d2b4e918fc081bc1b01'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a committee member with setupCommittee before that member moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d'
  file: CDKDataCommittee.sol
  line: 1333
  has: address currentSigner = ECDSA.recover(
  says: each committee signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d'
  file: CDKDataCommittee.sol
  lines:
  - 1344
  - 1351
  has: if (committeeAddr == currentSigner) {
  says: the recovered address must be one of the committee addresses, else it reverts
  for:
  - evidence-1
  - what
- id: setup
  source: '0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d'
  file: CDKDataCommittee.sol
  lines:
  - 1259
  - 1263
  has: ) external onlyOwner {
  says: setupCommittee, callable by the owner, replaces the committee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x26dbad29188d5127f31f5a313b00f8faec1dcc30'
  fn: owner()(address)
  is: '0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700'
  says: the owner that can set the committee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700'
  is: 40
  says: the owner has sent 40 transactions
  for:
  - action
  - evidence-2
  - justification
- id: members
  call: '0x26dbad29188d5127f31f5a313b00f8faec1dcc30'
  fn: getAmountOfMembers()(uint256)
  is: '0'
  says: the committee has no members at the block
  for:
  - what
- id: required
  call: '0x26dbad29188d5127f31f5a313b00f8faec1dcc30'
  fn: requiredAmountOfSignatures()(uint256)
  is: '0'
  says: no signatures are required at the block
  for:
  - what
- id: hash
  call: '0x26dbad29188d5127f31f5a313b00f8faec1dcc30'
  fn: committeeHash()(bytes32)
  is: '0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470'
  says: the committee hash is the hash of an empty address list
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
- who: r-26dbad29, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: CDK data committee proxy, ECDSA-only member signatures, live owner can set members
    with setupCommittee; committee empty at the block, so dormant. Correction: the author''s open question (who
    calls verifySignatures) answered by reading all 31 rollups of Polygon''s rollup manager: none names this committee
    as its data availability protocol at the block; the card claims nothing about use, so the question was dropped
    and the card confirmed. INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers each signature with ECDSA and matches it to the stored committee (CDKDataCommittee.sol:1333-1351); setupCommittee (onlyOwner, 1259) lets the live owner replace members."
  claims: "0e1fec9a6b5650b0f87a77f9f7f6a169e60807ac9b9981a62e8ee6115ef7d906"
related: []
---

## What happens

This data committee accepts a hash when the required number of stored members sign it with ECDSA. At this block no committee is set: it has no members and needs no signatures. The owner can set members. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d#code) recovers each signature with ECDSA and requires it to be a committee member.
- [setupCommittee](https://etherscan.io/address/0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d#code) lets the owner replace the whole committee; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

The address is a transparent proxy for CDKDataCommittee. verifySignatures (lines 1308-1354) checks that the trailing address list hashes to the stored committeeHash, then recovers each of requiredAmountOfSignatures signatures with OpenZeppelin ECDSA.recover (ecrecover, line 574) and requires each recovered address to appear, in order, in that list. setupCommittee (lines 1259-1295, onlyOwner) replaces the members, the hash and the required count. At the block the owner is 0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700, an account without code and with nonce 40; the committee has 0 members, requires 0 signatures, and committeeHash is the hash of empty bytes, so no member key is in use today. The owner can install a committee at any time, after which the notice applies.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 path for members with code: verifySignatures has none (lines 1308-1354).
- Ruled out: a closed path: the committee is empty, but the owner is a live account and setupCommittee can install members again.
- Ruled out: proxies running this code elsewhere: neither address appears as a code address in the copies table.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
