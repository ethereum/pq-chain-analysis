---
id: trueprofilelogic-000d2d31-rotate-signer-before-migrating
format: 2
title: Profile proofs stop validating if their issuer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an issuer key moves to real code; the owner can allow a new key and proofs can be
  re-signed first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  name: TrueProfileLogic
  code: verified
  code_url: https://etherscan.io/address/0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19633f9823921102caa597dd72407a2229dd9885'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Allow a new issuer key and re-sign its proofs with addTrueProof before an issuer's account moves to real
  code.
evidence_level: source
checks:
- id: valid
  source: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  file: TrueProfileLogic.sol
  line: 246
  has: if (accessAllowed[ecrecover(_key, v, r, s)]) {
  says: a stored proof is valid only if its recovered signer is on the allowed list
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  file: TrueProfileLogic.sol
  line: 206
  has: require(accessAllowed[ecrecover(_key, _v, _r, _s)]);
  says: a new proof needs a signature from an allowed key
  for:
  - action
  - what
- id: replace
  source: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  file: TrueProfileLogic.sol
  lines:
  - 202
  - 209
  has: // if present the old TrueProof can be replaced with a new TrueProof
  says: addTrueProof overwrites an existing proof with a new signature
  for:
  - action
  - evidence-2
  - justification
- id: allow
  source: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  file: TrueProfileLogic.sol
  lines:
  - 28
  - 32
  has: function allowAccess(address _address) ownership public {
  says: the owner can add a key to the allowed list
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  fn: owner()(address)
  is: '0x19633f9823921102caa597dd72407a2229dd9885'
  says: the owner that can allow keys
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x19633f9823921102caa597dd72407a2229dd9885'
  is: empty
  says: the owner is an account without code, so it can still call allowAccess
  for:
  - action
  - justification
- id: writer
  call: '0xddf251ffd75478892a721e196eacc6e38e8ac4dd'
  fn: accessAllowed(address)(bool)
  args:
  - '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  is: true
  says: the storage contract lets this logic contract write proofs
  for:
  - notes
- id: issuer
  call: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  fn: accessAllowed(address)(bool)
  args:
  - '0x83f4e7b66b79d95a08eb327d3ad52e16a219f7d3'
  is: true
  says: the key 0x83f4...f7d3 is on the allowed list
  for:
  - what
- id: issuer-eoa
  code: '0x83f4e7b66b79d95a08eb327d3ad52e16a219f7d3'
  is: empty
  says: that issuer key has no code
  for:
  - what
- id: issuer-nonce
  nonce: '0x83f4e7b66b79d95a08eb327d3ad52e16a219f7d3'
  is: 162105
  says: the issuer key has sent 162,105 transactions
  for:
  - notes
- id: allow-tx
  tx: '0xc2bb15ed613ef0553fa2b477d08c0c4c744681de7f817e1e14285473cd74a908'
  to: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  ok: true
  says: the owner's allowAccess of that key succeeded
  for:
  - notes
- id: addproof-tx
  tx: '0x2da28498ccf18cdf465b9468aae8c10ab44f380b5a8b3dd1dba6d22bc6b22d64'
  to: '0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b'
  ok: true
  says: the issuer key then wrote a proof with addTrueProof
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TrueProfileLogic: a proof is valid only if its recovered signer is on accessAllowed, which the owner
    (no code) sets with allowAccess/denyAccess. Moved from fixed-signer to rotate-signer-before-migrating, PQ-17,
    re-rated MEDIUM to INFORMATIONAL (a migration notice). The refuter was unsure whether any issuer is listed;
    the reader settled it: XATU''s transactions to the contract show the owner''s allowAccess(0x83f4...f7d3) (tx
    0xc2bb15ed) and that key''s addTrueProof calls; accessAllowed(0x83f4...) is true at the block and the key has
    no code (162,105 txs). Added those checks and dropped the open question; What happens shortened to fit.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TrueProfileLogic: a proof is valid only if its recovered signer is on accessAllowed, which the owner (no code) sets with allowAccess/denyAccess. Moved from fixed-signer to rotate-signer-before-migr..."
  claims: "1780dde4e2d4da114b95a752f48119e42963f094eacb2f4a53fa4e871f9ca78f"
related: []
---

## What happens

This contract reports a stored profile proof valid only if its recovered signer is on an allowed list; one issuer, a plain key that wrote proofs here, is listed. If that account moves to real code, its proofs read invalid and it cannot add new ones.

## Evidence

- [isValidSignatureTrueProof](https://etherscan.io/address/0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b#code) recovers the stored signature and checks the signer against the allowed list.
- [allowAccess](https://etherscan.io/address/0x000d2d31815990fca6f69dfd978c4d4a56b2ed6b#code) lets the owner add a key, and addTrueProof can replace a proof with a new signature.

## Reviewer notes

### Mechanism

addTrueProof (lines 205-210) requires the caller and the address recovered from (key, v, r, s) to be on accessAllowed, then writes the signature to the storage contract at 0xddf251ff..., which allows this logic contract to write. isValidSignatureTrueProof (lines 238-251) reads the stored signature back and returns accessAllowed[ecrecover(...)]; isValidTrueProof also requires no revocation. Under EIP-8151 an issuer with real code recovers as nothing, which allowAccess never lists (line 29), so its proofs read invalid. The owner (an account without code) can allowAccess a new key (lines 28-32), and addTrueProof overwrites a key's proof with a new signature (setSignature, storage line 95). The issuer can already revoke its proofs with revokeTrueProof (lines 214-227) by a direct call, so no party's reliance is lost that the signer could not already take back: a notice. At the block the allowed list holds 0x83f4...f7d3, a key without code (162,105 transactions), which the owner listed with allowAccess (tx 0xc2bb15ed) and which wrote proofs with addTrueProof (from tx 0x2da28498).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for issuers with code: the contract has none (lines 205-251).
- Ruled out: a rated re-check of others' reliance: an allowed issuer can already revoke any proof with revokeTrueProof (lines 214-227) without migrating.
- Ruled out: a fixed key: the recovered address is compared with the accessAllowed mapping, which the owner sets with allowAccess and denyAccess, not with a constant.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover with all gas (lines 206, 246).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: the owner lists a new issuer key with allowAccess, a direct owner call, and the new key signs its proofs: covered, and it returns to fixed/.
