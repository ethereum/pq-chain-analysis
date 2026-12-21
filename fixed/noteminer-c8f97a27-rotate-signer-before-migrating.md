---
id: noteminer-c8f97a27-rotate-signer-before-migrating
format: 2
title: NoteMiner's signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Batches stop at the stored signer if its account takes real code; the authority account can install
  another.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  name: NoteMiner
  project: fuyu
  code: verified
  code_url: https://etherscan.io/address/0xc8f97a279bf5064349f43117980a33eecaa8474f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the authority account replace the telemetry signer with rotateTelemetrySigner before the signer's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  file: src/NoteMiner.sol
  line: 257
  has: address recovered = ECDSA.recover(digest, signature);
  says: submitBatch recovers the signer of the batch digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  file: src/NoteMiner.sol
  line: 259
  has: if (recovered != signer) revert InvalidSignature(recovered, signer);
  says: the batch is rejected unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  file: src/NoteMiner.sol
  lines:
  - 345
  - 352
  has: function rotateTelemetrySigner(
  says: rotateTelemetrySigner replaces the stored signer and needs no signature from the old one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  file: src/NoteMiner.sol
  lines:
  - 694
  - 698
  has: if (pauseAuthority == address(0)) pauseAuthority = authority;
  says: with no guardian set, the authority is the caller that passes the guardian check
  for:
  - action
  - evidence-2
- id: guardian
  call: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  fn: guardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no guardian is set at the block
  for:
  - action
  - evidence-2
- id: authority
  call: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  fn: authority()(address)
  is: '0x6430c48aeeaf41a346b97262a591fed1162d097b'
  says: the authority is this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authority-empty
  code: '0x6430c48aeeaf41a346b97262a591fed1162d097b'
  is: empty
  says: the authority account has no code
  for:
  - action
  - evidence-2
- id: active
  call: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  fn: isActive()(bool)
  is: true
  says: the token names this contract as its mining contract, which rotation requires
  for:
  - evidence-2
- id: signer
  call: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  fn: telemetrySigner()(address)
  is: '0x6beee4e8d4d13d7e07ad38511fae871d24b10536'
  says: the stored telemetry signer at the block
  for:
  - what
- id: paused
  call: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: round
  call: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  fn: latestRound()(uint64)
  is: 0
  says: no round has been recorded
  for:
  - what
- id: team
  source: '0xc8f97a279bf5064349f43117980a33eecaa8474f'
  file: src/NoteMiner.sol
  line: 15
  has: In Fuyu the telemetry signer is the oracle
  says: the source describes this contract as part of Fuyu
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c8f97a27, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NoteMiner''s signing key must be replaced before its account takes real code. NoteMiner takes a batch
    of mining rounds only if the stored telemetry signer signs it with ECDSA. If that signer''s account takes real
    code, batches stop until a new signer is set; an EIP-7702 delegation keeps working. It is paused and has recorded
    no round yet. Have the authority account replace the telemetry signer with rotateTelemetrySigner before the
    signer''s account INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 15 of src/NoteMiner.sol in the verified source reads \"In Fuyu the telemetry signer is the oracle\"."
  claims: "ed1fa4f755327b03250a2533064395ab213a911bfb3252e003e81bc5d5dd1e63"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fuyu: NoteMiner.sol:15 reads \"In Fuyu the telemetry signer is the oracle\"; all 12 checks and the header facts hold on the node"
  claims: "dc2f22c4082509561f3a3a4339b472a0645f7c22475d8258d3fbda02d601e3ed"
related: []
---

## What happens

NoteMiner takes a batch of mining rounds only if the stored telemetry signer signs it with ECDSA. If that signer's account takes real code, batches stop until a new signer is set; an EIP-7702 delegation keeps working. It is paused and has recorded no round yet.

## Evidence

- [submitBatch](https://etherscan.io/address/0xc8f97a279bf5064349f43117980a33eecaa8474f#code) recovers the signer with ECDSA and rejects any other address.
- [rotateTelemetrySigner](https://etherscan.io/address/0xc8f97a279bf5064349f43117980a33eecaa8474f#code) lets the authority, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

submitBatch (src/NoteMiner.sol, lines 246-259) recovers the signer of the batch digest with OpenZeppelin ECDSA.recover and reverts unless it equals the stored telemetrySigner. There is no ERC-1271 branch and no other signature path. rotateTelemetrySigner (lines 345-352) replaces telemetrySigner; it requires the mining contract to be active and the caller to be the guardian, or the authority when no guardian is set (_onlyGuardian, lines 694-698). At the block the guardian is the zero address, so the authority, an account with no code, is the caller; the signer also has no code and has sent no transaction. Under EIP-8151 ecrecover returns nothing for a signer that took real code, ECDSA.recover then reverts, and submitBatch fails until the authority rotates the signer. Rotation needs no signature from the old signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: submitBatch has none (lines 246-259).
- Ruled out: a fixed gas amount for the recovery: it is OpenZeppelin's ECDSA.recover, which uses the ecrecover builtin.
- Ruled out: a second path that mints without the signature: submitBatch is the only function that calls mint; the setters need the authority or guardian.
- Ruled out: other copies of this code: the dossier lists none.
- Team: line 15 of src/NoteMiner.sol in the verified source reads "In Fuyu the telemetry signer is the oracle".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
