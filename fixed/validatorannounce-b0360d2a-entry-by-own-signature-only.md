---
id: validatorannounce-b0360d2a-entry-by-own-signature-only
format: 2
title: Validator announcements need the validator's own signature
status: candidate
severity: INFORMATIONAL
justification: Announcing needs an ECDSA signature by the named validator, and the code has no ERC-1271 selector.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  name: ValidatorAnnounce
  code: verified
  code_url: https://etherscan.io/address/0xb0360d2ab0870789cac91ad5a25312279bba4749#code
  copies: 1
  upgradeable: 'no'
  admin: '0x88999248a629a7db08e6f68991e0a4757402841b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  file: lib/hyperlane-monorepo/solidity/contracts/isms/multisig/ValidatorAnnounce.sol
  line: 17
  has: contract ValidatorAnnounce is MailboxClient, IValidatorAnnounce {
  says: the contract is named ValidatorAnnounce
  for:
  - name
- id: hdr
  source: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  file: lib/hyperlane-monorepo/solidity/contracts/isms/multisig/ValidatorAnnounce.sol
  line: 59
  has: function announce(
  says: announce is declared here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  file: lib/hyperlane-monorepo/solidity/contracts/isms/multisig/ValidatorAnnounce.sol
  line: 74
  has: address _signer = ECDSA.recover(_announcementDigest, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  file: lib/hyperlane-monorepo/solidity/contracts/isms/multisig/ValidatorAnnounce.sol
  line: 75
  has: require(_signer == _validator, "!signature");
  says: the recovered signer must equal the named validator
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  file: lib/hyperlane-monorepo/solidity/contracts/isms/multisig/ValidatorAnnounce.sol
  line: 79
  has: validators.add(_validator);
  says: the named validator is added to the list
  for:
  - what
- id: replay
  source: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  file: lib/hyperlane-monorepo/solidity/contracts/isms/multisig/ValidatorAnnounce.sol
  line: 69
  has: require(replayProtection[_replayId] == false, "replay");
  says: a repeated validator and location pair reverts
  for:
  - notes
- id: erc1271
  bytecode: '0xb0360d2ab0870789cac91ad5a25312279bba4749'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0xb0360d2a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: no whole-contract check shows that no other registering entry exists; the card does not claim it
    beyond the title, so I keep it as a limit, not a refutation'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: Announcing needs an ECDSA signature by the named validator, and the code
    has no ERC-1271 selector. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: no whole-contract check shows that no other registering entry exists; the card does not claim
    it beyond the title, so I keep it as a limit, not a refutation.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing source or bytecode check; the card is a candidate and states its unread parts as open questions."
  claims: "6c3ca835959d1905713b8d42ba866897d895fad9f7b9479c0760146488ccb6fc"
related: []
---

## What happens

The announce function recovers the signer of an announcement with ECDSA and requires it to equal the named validator, then adds that validator to its list. The runtime code has no ERC-1271 selector.

## Evidence

- [announce](https://etherscan.io/address/0xb0360d2ab0870789cac91ad5a25312279bba4749#code) recovers the signer and requires it to equal the named validator.
- [The runtime code](https://etherscan.io/address/0xb0360d2ab0870789cac91ad5a25312279bba4749#code) has no 1626ba7e byte sequence.

## Reviewer notes

### Mechanism

hdr declares announce; recover recovers the signer of the announcement digest; cmp requires it to equal the named validator; add adds the validator to the list; erc1271 shows the code has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replay guard before the signature check: replay (line 69) reverts on a repeated validator and location pair.

### Questions

- Whether any function of the contract, inherited ones included, adds a validator without a signature is not covered by a whole-contract check, so the card stays a candidate.
- Whether a signature by the named validator is accepted was not shown by a differential call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
