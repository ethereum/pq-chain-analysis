---
id: wheely9000-298b6e21-rotate-signer-before-migrating
format: 2
title: Telemetry signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Batches stop being accepted if the signer's account takes real code; the authority can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  name: Wheely9000
  code: verified
  code_url: https://etherscan.io/address/0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1#code
  copies: 3
  family: 5ffd49b9b228efb9c9bf2f199babba00
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the telemetry signer with rotateTelemetrySigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  file: src/Wheely9000.sol
  line: 256
  has: address recovered = ECDSA.recover(digest, signature);
  says: the batch signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  file: src/Wheely9000.sol
  line: 258
  has: if (recovered != signer) revert InvalidSignature(recovered, signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  file: src/Wheely9000.sol
  lines:
  - 344
  - 349
  has: function rotateTelemetrySigner(address expectedCurrent, address next) external {
  says: a function replaces the stored signer and is guarded by the guardian check
  for:
  - action
  - justification
- id: onlyg
  source: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  file: src/Wheely9000.sol
  lines:
  - 693
  - 697
  has: if (pauseAuthority == address(0)) pauseAuthority = authority;
  says: with no guardian the authority passes the guard
  for:
  - notes
- id: guard0
  call: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  fn: guardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no guardian is set
  for:
  - action
  - justification
- id: auth
  call: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  fn: authority()(address)
  is: '0x2F57A734851D7Ebc9dA5418dEDf4dd2695b8864c'
  says: the authority address
  for:
  - notes
- id: auth-eoa
  code: '0x2f57a734851d7ebc9da5418dedf4dd2695b8864c'
  is: empty
  says: the authority account has no code
  for:
  - action
  - justification
- id: paused
  call: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - what
- id: active
  call: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  fn: isActive()(bool)
  is: 'true'
  says: the contract is the token's mining contract
  for:
  - what
- id: signer
  call: '0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1'
  fn: telemetrySigner()(address)
  is: '0x4c63E6365DF8471f4f45f1A9614b51b633b9B5a7'
  says: the stored signer
  for:
  - notes
- id: signer-code
  code: '0x4c63e6365df8471f4f45f1a9614b51b633b9b5a7'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x4c63e6365df8471f4f45f1a9614b51b633b9b5a7'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x298b6e21, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch (Wheely9000.sol:245-258) recovers via ECDSA and compares to telemetrySigner; not paused, active, signer EOA nonce 0; rotateTelemetrySigner guarded by authority (no guardian)"
  claims: "2f878fe1c6589050435c2320b7a41c3986bc20c4f57dd48686869d5d5f75932e"
related: []
---

## What happens

submitBatch recovers the batch signature with ECDSA and compares it with the stored telemetry signer. At the block it is not paused, is active, and the signer account has no code and has sent nothing. If the signer's account takes real code, its signatures stop being accepted.

## Evidence

- [submitBatch](https://etherscan.io/address/0x298b6e2119ed70288de33c28f9b3c47b2bce3dc1#code) recovers the signature with ECDSA and reverts unless it equals the stored signer.

## Reviewer notes

### Mechanism

recover and compare show submitBatch recovers with ECDSA and compares with the stored signer. rotate shows the replacement function and its guard. guard0 and auth-eoa show who passes that guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: recover and compare show none in submitBatch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
