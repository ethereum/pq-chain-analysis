---
id: niftynuggetsofficial-d8ffb954-rotate-signer-before-migrating
format: 2
title: NiftyNuggetsOfficial migration signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  name: NiftyNuggetsOfficial
  code: verified
  code_url: https://etherscan.io/address/0xd8ffb954189e2a2de8a98f64caf4234785a2e11a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Have the owner call setSignerAddress with a new key before the signer's account takes real code.
evidence_level: source
checks:
- id: match
  source: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  file: contracts/NiftyNuggetsOfficial.sol
  line: 82
  has: return signerAddress == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the stored signer is compared with the ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: migrate
  source: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  file: contracts/NiftyNuggetsOfficial.sol
  line: 52
  has: require(_matchSigner(hash, _sig), "INVALID_SIGNER");
  says: migrate requires the signer match
  for:
  - what
  - whose
- id: 'on'
  call: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  fn: migrationIsOn()(bool)
  is: true
  says: migration is switched on at the block
  for:
  - what
- id: mint-off
  call: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  fn: mintIsOn()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: mint-on-setter
  source: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  file: contracts/NiftyNuggetsOfficial.sol
  line: 89
  has: function setMintIsOn(bool _mintIsOn) external onlyOwner {
  says: the owner can switch minting on
  for:
  - notes
- id: setter
  source: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  file: contracts/NiftyNuggetsOfficial.sol
  line: 122
  has: function setSignerAddress(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  fn: owner()(address)
  is: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer-slot
  storage: '0xd8ffb954189e2a2de8a98f64caf4234785a2e11a'
  slot: '0x11'
  is: '0x0000000000000000000000013c3a015ffe9e38d4da12e6b49cb009ae51ffc09b'
  says: the stored signer is 0x3c3a…c09b (low 20 bytes), with migrationIsOn set above it
  for:
  - justification
  - what
- id: signer-code
  code: '0x3c3a015ffe9e38d4da12e6b49cb009ae51ffc09b'
  is: empty
  says: the signer account has no code
  for:
  - justification
- id: signer-nonce
  nonce: '0x3c3a015ffe9e38d4da12e6b49cb009ae51ffc09b'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8ffb954, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: migrate trusts one stored ECDSA signer the owner replaces
    with setSignerAddress; the migration switch is on (live as read); the signer account has no code.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: migrate (NiftyNuggetsOfficial.sol:52) mints via _matchSigner (line 82, plain ECDSA compare); migrationIsOn true; owner-only setSignerAddress (line 122); signer slot, no code, nonce 0 re-read."
  claims: "b884bf53291a31d163668f0bb668d2541a50ccd27ed4c15c43a6aea72184047a"
related: []
---

## What happens

Migration is switched on and mints tokens to a caller who presents a signature from one stored signer key. If that signer's account takes real code, its signatures stop recovering and migration reverts until the owner replaces the key; minting is switched off.

## Evidence

- [_matchSigner](https://etherscan.io/address/0xd8ffb954189e2a2de8a98f64caf4234785a2e11a#code) compares the recovered ECDSA signer with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xd8ffb954189e2a2de8a98f64caf4234785a2e11a#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

migrate (check migrate) needs migrationIsOn (on) and a signature that match accepts; match compares the stored signer with the ECDSA recovery. setter and owner show the owner replaces the signer. signer-slot, signer-code and signer-nonce show the signer key is an account with no code that has sent nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: match shows a plain comparison with the recovered address, no code-size branch.
- Ruled out: mint path: mint-off shows minting is switched off at the block; the owner can switch it on (mint-on-setter).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
