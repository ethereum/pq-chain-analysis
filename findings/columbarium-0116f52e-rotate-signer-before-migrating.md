---
id: columbarium-0116f52e-rotate-signer-before-migrating
format: 2
title: Urn certifiers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a certifier moves its account to real code; the urn's owner can replace the certifier
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  name: Columbarium
  code: verified
  code_url: https://etherscan.io/address/0x0116f52edc9efb0dcaa573d25220a43eb5939b9c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 438
impact: liveness
action: Replace an urn's certifier with setCertifier before that certifier's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  line: 197
  has: if (ECDSA.recover(permitDigest(id, ash_, msg.sender), permit) != u.certifier) revert NotPermitted();
  says: a permit counts only if its ECDSA signer is the urn's stored certifier
  for:
  - evidence-1
  - justification
  - what
- id: operator
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  line: 168
  has: if (msg.sender != u.operator) revert NotOperator();
  says: record lets the urn's operator add entries by a direct call
  for:
  - what
- id: setcert
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  lines:
  - 158
  - 163
  has: function setCertifier(uint256 id, address next) external onlyOwnerOf(id) {
  says: the urn's owner replaces its certifier while the urn is open
  for:
  - action
  - evidence-1
  - justification
- id: open
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  lines:
  - 104
  - 106
  has: function openUrn(string calldata subject, string calldata venue, address operator, address certifier) external
    onlyMourner returns (uint256 id) {
  says: the mourner opens a new urn with a certifier of its choice, unless closed forever or another urn is open
  for:
  - what
- id: mint
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  line: 118
  has: _mint(mourner, id);
  says: each new urn is minted to the mourner
  for:
  - action
- id: locked
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  line: 221
  has: if (sealedAt == 0 || block.timestamp < sealedAt + INTERIM) revert TransferLocked();
  says: an open urn cannot be transferred, so the mourner owns it while it is open
  for:
  - action
- id: seal-clears
  source: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  file: src/Columbarium.sol
  lines:
  - 204
  - 208
  has: u.certifier = address(0);
  says: sealing an urn clears its certifier
  for:
  - evidence-2
- id: count
  call: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  fn: urnCount()(uint256)
  is: 1
  says: one urn has been opened
  for:
  - what
- id: current
  call: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  fn: currentUrn()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: no urn is open
  for:
  - evidence-2
  - what
- id: closed
  call: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  fn: closedForever()(bool)
  is: false
  says: the contract is not closed for good
  for:
  - what
- id: mourner
  call: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  fn: mourner()(address)
  is: '0xdb5c70d55d427ac1063330129499e1806c50cb0a'
  says: the founder that opens urns
  for:
  - action
- id: mourner-code
  code: '0xdb5c70d55d427ac1063330129499e1806c50cb0a'
  is: empty
  says: the founder's account has no code and can still sign transactions
  for:
  - action
  - what
- id: seal-tx
  tx: '0x8aa60ea2de88e36fc4a53e947bd2a5c3478b3ba3b79aa0e19a3cd31f08955ea1'
  to: '0x0116f52edc9efb0dcaa573d25220a43eb5939b9c'
  ok: true
  says: the founder's call of seal(0) succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0116f52e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Columbarium: recordByPermit accepts a permit only from the urn''s stored certifier via plain ecrecover;
    the founder, a codeless account, can replace it with setCertifier or open a new urn. Dormant (urn 0 sealed,
    certifier cleared) but not closed for good. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recordByPermit compares ECDSA.recover to the stored certifier (Columbarium.sol:197), setCertifier replaces it (158-163); node: no urn open, not closed, live mourner can reopen"
  claims: "bef218c6a36f320d39a5caef31e205593ee096d9f08fd1f8d04ef3cb158bcc16"
related: []
---

## What happens

Columbarium adds entries to an open urn when its certifier signs a permit with ECDSA, or when its operator calls directly. A certifier whose account moves to real code stops counting; an EIP-7702 delegation keeps working. No urn is open: the only one is sealed, and the founder can open another.

## Evidence

- [recordByPermit](https://etherscan.io/address/0x0116f52edc9efb0dcaa573d25220a43eb5939b9c#code) accepts an entry only if the ECDSA signer is the urn's certifier, which the urn's owner can replace.
- The only urn was [sealed](https://etherscan.io/tx/0x8aa60ea2de88e36fc4a53e947bd2a5c3478b3ba3b79aa0e19a3cd31f08955ea1), which clears its certifier; no urn is open.

## Reviewer notes

### Mechanism

recordByPermit (Columbarium.sol line 197) recovers the permit with OpenZeppelin ECDSA.recover over an EIP-712 digest of (urnId, ash, msg.sender) and requires the result to equal the urn's stored certifier; ECDSA.recover reverts on a zero result (ECDSA.sol lines 190-192), so a cleared certifier matches nothing. The certifier is set by openUrn (onlyMourner, line 104) and replaced by setCertifier (lines 158-163, only the urn's NFT owner, only while open). openUrn mints the urn to the immutable mourner (line 118) and transfers are locked until the urn is sealed plus 49 days (line 221), so the mourner owns every open urn. seal (lines 204-208) clears operator and certifier. At the block urnCount is 1, currentUrn is max (none open), closedForever is false, and the mourner is an account without code (nonce 294) that sealed urn 0 in tx 0x8aa60ea2 and can still call openUrn. record (line 168) lets the urn's operator add entries without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a certifier with code: recordByPermit calls only ECDSA.recover (line 197), no isValidSignature.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the path being closed for good: closedForever is false and the mourner, a live account without code, can open a new urn with any certifier.
- Ruled out: a direct path for the certifier itself: record requires msg.sender to be the urn's operator (line 168), a separate role; the certifier can act directly only if it is also the operator.
- Ruled out: a signature held and acted on by another party: the permit is checked in the same call that records the entry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
