---
id: rwaoracle-0398da19-rotate-signer-before-migrating
format: 2
title: Price update signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer account that takes real code stops counting; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  name: RwaOracle
  code: verified
  code_url: https://etherscan.io/address/0x0398da19ebb8f5decdc2e78465c2ef4f2412233b#code
  copies: 16
  family: d1f6a1f32cfff66a9283b4538feafb10
  upgradeable: 'no'
  admin: '0x0f0fa89471259433b6955827226f19999d93c568'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one with removeSigner before the signer's account takes
  real code.
evidence_level: source
checks:
- id: name
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 18
  has: contract RwaOracle is Ownable
  says: the contract is declared RwaOracle
  for:
  - name
- id: uphdr
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 159
  has: function updatePrice(
  says: updatePrice header
  for:
  - evidence-1
  - what
- id: g-stale
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 164
  has: if (timestamp <= latestTimestamp) revert StalePrice();
  says: the timestamp must be newer than latestTimestamp
  for:
  - notes
- id: g-future
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 165
  has: if (timestamp > block.timestamp + 1 hours) revert FuturePrice();
  says: the timestamp may not be more than an hour ahead
  for:
  - notes
- id: vcall
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 180
  has: _verifySignatures(digest, signatures);
  says: updatePrice calls the signature check
  for:
  - evidence-1
- id: vbody
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  lines:
  - 200
  - 219
  has: if (signatures.length < threshold) revert NotEnoughSignatures();
  says: the whole signature check body
  for:
  - notes
- id: recover
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 214
  has: address recovered = hash.recover(signatures[i]);
  says: each signature is recovered to an address
  for:
  - what
- id: cmp
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 215
  has: if (!isSigner[recovered]) revert Unauthorized();
  says: the recovered address must be in isSigner
  for:
  - evidence-1
  - justification
  - what
- id: list
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 37
  has: address[] public signersList;
  says: signersList is declared
  for:
  - what
- id: signer0
  call: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  fn: signersList(uint256)(address)
  args:
  - '0'
  is: '0x0f0fA89471259433b6955827226f19999D93c568'
  says: the first entry of signersList
  for:
  - what
- id: owner
  call: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  fn: owner()(address)
  is: '0x0f0fA89471259433b6955827226f19999D93c568'
  says: the owner
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x0f0fa89471259433b6955827226f19999d93c568'
  is: empty
  says: the owner and first signer has no code
  for:
  - what
- id: signernonce
  nonce: '0x0f0fa89471259433b6955827226f19999d93c568'
  min: 1
  says: that account has sent transactions
  for:
  - what
- id: thr
  call: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  fn: threshold()(uint256)
  is: '1'
  says: threshold reads 1
  for:
  - what
- id: round
  call: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  fn: latestRoundId()(uint80)
  is: '8'
  says: latest round id
  for:
  - what
- id: addsig
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 227
  has: function addSigner(address signer) external onlyOwner {
  says: addSigner is owner-only
  for:
  - action
  - justification
  - what
- id: rmsig
  source: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  file: src/RwaOracle.sol
  line: 239
  has: function removeSigner(address signer) external onlyOwner {
  says: removeSigner is owner-only
  for:
  - action
  - justification
  - what
- id: lts
  call: '0x0398da19ebb8f5decdc2e78465c2ef4f2412233b'
  fn: latestTimestamp()(uint256)
  is: '1775772000'
  says: latestTimestamp value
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
- who: r-0x0398da19, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer account that takes real code stops counting; the owner can replace
    the signer first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: cmp (RwaOracle.sol:215) checks isSigner; signer0 and owner read 0x0f0f\u2026c568, no code (signercode), nonce 180; addSigner/removeSigner are onlyOwner (227, 239)."
  claims: "cb5e912d0a2ee37689447cfa6a319cc15518b429cf931273c294ca3635a50d50"
related: []
---

## What happens

updatePrice accepts a price when each recovered address is in isSigner. signersList's first entry is the owner, an account with no code that has sent transactions; threshold reads 1. The owner calls addSigner and removeSigner. The latest round id reads 8 and latestTimestamp reads 1775772000.

## Evidence

- [updatePrice](https://etherscan.io/address/0x0398da19ebb8f5decdc2e78465c2ef4f2412233b#code) verifies signatures against isSigner.

## Reviewer notes

### Mechanism

uphdr is the signed entry; g-stale and g-future are its time guards; vcall passes the digest to the signature check; recover and cmp are the recovery and the isSigner comparison; thr is the threshold read. addsig and rmsig are the owner-only setters; owner reads the owner and signer0 shows the same address is the first listed signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: The guards of updatePrice are g-stale, g-future and the signature check body (vbody); round and lts are read values of the latest round id and timestamp.

### Questions

- Whether a call to updatePrice passes depends on the timestamp and signatures the caller supplies (guards g-stale, g-future, vbody); no value was read that decides it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
