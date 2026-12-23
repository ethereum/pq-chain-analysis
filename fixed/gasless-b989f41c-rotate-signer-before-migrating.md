---
id: gasless-b989f41c-rotate-signer-before-migrating
format: 2
title: Trusted signer keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a trusted signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb989f41c8868c5d58930d2dde0998120faf1e0bf'
  name: GasLess
  code: verified
  code_url: https://etherscan.io/address/0x597c9c79205192dc73cce026ec1c1b1b90f514de#code
  proxy_of: '0x597c9c79205192dc73cce026ec1c1b1b90f514de'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 51
  basis: held
activity: {}
impact: liveness
action: Add a new signer with setSignerAddress and remove the old one with removeSignerAddress before that signer's
  account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x597c9c79205192dc73cce026ec1c1b1b90f514de'
  file: src/GasLess/GasLess.sol
  line: 290
  has: address signerAddress = ECDSA.recover(ethSignedMessageHash, _signature);
  says: the signature is recovered with ECDSA and the address then looked up in the trusted set
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x597c9c79205192dc73cce026ec1c1b1b90f514de'
  file: src/GasLess/GasLess.sol
  lines:
  - 247
  - 253
  has: function setSignerAddress(address _signerAddress) public onlyOwner
  says: the owner adds signers (and removeSignerAddress removes them) in the same block of lines
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0xb989f41c8868c5d58930d2dde0998120faf1e0bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000597c9c79205192dc73cce026ec1c1b1b90f514de'
  says: this proxy runs the code at 0x597c9c79
  for:
  - what
- id: owner
  call: '0xb989f41c8868c5d58930d2dde0998120faf1e0bf'
  fn: getOwner()(address)
  is: '0x2779584E91214063D9800D45ba42e647f56C11Ee'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x2779584e91214063d9800d45ba42e647f56c11ee'
  min: 28
  says: the owner has sent transactions (28 at the block)
  for:
  - action
  - justification
  - what
- id: onlyopen
  source: '0x597c9c79205192dc73cce026ec1c1b1b90f514de'
  file: src/GasLess/GasLess.sol
  line: 75
  has: if (state != STATE.OPEN) revert GasLess__NotAuthorized();
  says: signed calls (executeData) run only while the state is OPEN
  for:
  - what
- id: open
  storage: '0xb989f41c8868c5d58930d2dde0998120faf1e0bf'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 1 holds ethosToken and, packed after it, the state; all zero means the state is OPEN, so the signed
    path runs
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
- who: r-b989f41c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: signed calls accepted for stored signers the owner replaces
    with owner-only setters; the path''s open state is read; which signers are stored is not read (candidate).'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSignerAddress/removeSignerAddress are onlyOwner (GasLess.sol:247-253), executeData is onlyOpen (75,102), slot 1 zero = STATE.OPEN (enum first), owner is a live account (nonce 28)."
  claims: "cbe8c703c09d4526e53ed1962ca96eac033a85d4d94ea879aedb8c8832026214"
related: []
---

## What happens

This proxy accepts signed calls from ECDSA-recovered trusted signers. The signed path is open at the block (state OPEN). The owner, a live account, can add and remove signers. A signer whose account takes real code stops being recovered.

## Evidence

- [verifySignatureV1](https://etherscan.io/address/0x597c9c79205192dc73cce026ec1c1b1b90f514de#code) recovers the signer with ECDSA and returns whether that address is trusted.
- [setSignerAddress and removeSignerAddress](https://etherscan.io/address/0x597c9c79205192dc73cce026ec1c1b1b90f514de#code) change the trusted set, owner only.

## Reviewer notes

### Mechanism

Checks ecdsa (recovery by ECDSA only), rotate (owner-only signer changes), onlyopen and open (path runs only while OPEN; it is OPEN at the block), owner and ownernonce (the owner is an account with 28 transactions).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Who the trusted signers are is not read (checks above show none).
- Ruled out: open: the signed path is not paused at the block.

### Questions

- Which addresses are trusted signers at the block (setSignerAddress and initialize logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
