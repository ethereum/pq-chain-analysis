---
id: offchainresolver-004c187a-rotate-signer-before-migrating
format: 2
title: OffchainResolver trusts ECDSA-recovered signer accounts
status: candidate
severity: INFORMATIONAL
justification: The signer check compares an ECDSA-recovered address with a stored set of addresses.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x004c187acb63152d6bfa86b1463cc788fb095c7e'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21#code
  proxy_of: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  copies: 83
  family: 0fa3759ffad80e3c001ed4c9d5229f48
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer key free of real code, or deploy a new resolver with another signer before that key
  migrates.
evidence_level: source
checks:
- id: name
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  line: 25
  has: contract OffchainResolver is
  says: the contract is named OffchainResolver
  for:
  - name
- id: evt
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  line: 35
  has: event NewSigners(address[] signers);
  says: the contract declares the event NewSigners
  for:
  - what
- id: hdr
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  line: 120
  has: function resolveWithProof(
  says: resolveWithProof is declared here
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  lines:
  - 120
  - 130
  has: require(signers[signer]
  says: resolveWithProof requires the returned address to be set in signers
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: SignatureVerifier.sol
  lines:
  - 40
  - 61
  has: address signer = ECDSA.recover(
  says: verify recovers the signer with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: SignatureVerifier.sol
  line: 57
  has: expires >= block.timestamp,
  says: verify requires the supplied expires value to be at least the block time
  for:
  - notes
- id: mapping
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  line: 33
  has: mapping(address => bool) public signers;
  says: signers is a mapping of address to bool
  for:
  - justification
- id: setter
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  line: 151
  has: function setSigners(address[] calldata _signers) external onlyOwner
  says: setSigners carries the onlyOwner modifier
  for:
  - what
- id: clone
  bytecode: '0x004c187acb63152d6bfa86b1463cc788fb095c7e'
  has: b5afafd799c7fbe90821cfba7c9250e2bf5aee21
  says: the runtime code embeds the implementation address
  for:
  - notes
- id: owner
  call: '0x004c187acb63152d6bfa86b1463cc788fb095c7e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() returns the zero address
  for:
  - what
- id: init-noop
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: OffchainResolver.sol
  line: 58
  has: Owned(owner);
  says: initialize's only owner-related line is a bare contract-type conversion of the owner parameter, not an
    assignment; it writes nothing
  for:
  - action
  - justification
  - what
- id: no-other-set
  source: '0xb5afafd799c7fbe90821cfba7c9250e2bf5aee21'
  file: lib/solmate/src/auth/Owned.sol
  lines:
  - 30
  - 40
  has: owner = _owner;
  says: the only two owner assignments are Owned's constructor (the implementation's own deploy, not a clone's)
    and transferOwnership (onlyOwner)
  for:
  - action
  - justification
  - what
- id: log
  logs: '0x004c187acb63152d6bfa86b1463cc788fb095c7e'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 22840216
  to: 22840216
  has: d151cf05e7f06e4ba34b5147705ec181d114ba70
  says: a NewSigners event in block 22840216 lists this address
  for:
  - what
- id: isset
  call: '0x004c187acb63152d6bfa86b1463cc788fb095c7e'
  fn: signers(address)(bool)
  args:
  - '0xd151cf05e7f06e4ba34b5147705ec181d114ba70'
  is: true
  says: signers returns true for that address
  for:
  - what
- id: nocode
  code: '0xd151cf05e7f06e4ba34b5147705ec181d114ba70'
  is: empty
  says: that address has no code
  for:
  - what
- id: nonce
  nonce: '0xd151cf05e7f06e4ba34b5147705ec181d114ba70'
  is: 0
  says: that address has sent no transaction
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
- who: r-0x004c187a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer check compares an ECDSA-recovered address with a stored set of
    addresses. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check (hdr/cmp/rec, setter, owner, log, isset, nocode, nonce); live/dormant is left as stated open questions of a candidate."
  claims: "a01b3769474629b901cc07f7fc5e329128d25795c5f4dc7a22721fe256571996"
- who: "parithosh:01a25a43-beea"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "ran setSigners from an unrelated address at the card's block: owner() is zero and no function sets it, so it can never run. Moved out of fixed/ with unfixed: third-party: the ones who lose are the users of a name that points at this resolver, who can't make the gateway key vouch; the key holder's own migration choice does not protect them."
related: []
---

## What happens

resolveWithProof recovers a signer with ECDSA and requires signers[signer], a plain account. owner() reads zero and no function sets it: the signer can never be replaced. Name users who rely on this resolver lose, and can't make the key vouch.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x004c187acb63152d6bfa86b1463cc788fb095c7e#code) requires signers[signer] after the signature is recovered.

## Reviewer notes

### Mechanism

hdr and cmp: resolveWithProof compares the address verify returns with the signers mapping. rec: verify recovers it with ECDSA.recover. setter: setSigners is the onlyOwner writer of the mapping; owner reads zero. clone: the address runs the implementation named by the bytecode check.

### Checks

- Header facts: this address alone, at block 26,438,999; 83 addresses run this code.
- Ruled out: expiry: the verify function requires expires >= block.timestamp (expiry), a value the caller supplies, so it is left under questions.

### Questions

- Whether a signature's expiry value lets the path run is a caller input and was not read.
- Whether any name resolves through this clone was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setSigners cannot be reached on this clone. initialize's `Owned(owner);`
  line is a type conversion, not an assignment (no `owner =` on it); the only two assignments to owner in the
  whole source tree are Owned's constructor (the implementation's own deployment, never a clone's) and
  transferOwnership (onlyOwner, which needs owner already set). This clone's signer can never be replaced.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed: third-party, correcting the above
  (parithosh:01a25a43-beea): the ones who lose are the users of a name that points at this resolver, not the
  signer key holder, so the migration-notice "the holder can rotate first" argument does not clear it for fixed/.
  Action corrected to match the sibling card offchainresolver-31d4bc06-fixed-signer. Likely true of all 83 copies
  of this code, not re-checked here. A reader outside CPerezz confirms it from here (the CPerezz login filed this
  card; it cannot confirm its own discovery).
