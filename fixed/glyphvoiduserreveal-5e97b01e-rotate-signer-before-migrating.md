---
id: glyphvoiduserreveal-5e97b01e-rotate-signer-before-migrating
format: 2
title: GlyphVoid reveals stop if the reveal signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the reveal signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  name: GlyphVoidUserReveal
  code: verified
  code_url: https://etherscan.io/address/0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x206529715b09f7bb24da16c93f6cf1076ac0732b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new reveal signer with setRevealSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  file: contracts/GlyphVoidUserReveal.sol
  lines:
  - 59
  - 60
  has: if (recovered != revealSigner) revert InvalidRevealSignature();
  says: the signature is recovered with ECDSA and must equal the stored reveal signer
  for:
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  file: contracts/GlyphVoidUserReveal.sol
  line: 56
  has: if (IGlyphVoidRevealToken(token).ownerOf(tokenId) != msg.sender) revert NotTokenOwner();
  says: only the token's holder can call the reveal
  for:
  - what
  - whose
- id: comment
  source: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  file: contracts/GlyphVoidUserReveal.sol
  line: 17
  has: A project signer must approve the exact compressed SVG bytes for each token.
  says: the signer is the project's and approves the exact bytes
  for:
  - what
- id: setter
  source: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  file: contracts/GlyphVoidUserReveal.sol
  lines:
  - 44
  - 48
  has: function setRevealSigner(address revealSigner_) external onlyOwner {
  says: the owner can replace the reveal signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  fn: owner()(address)
  is: '0x206529715b09f7bb24da16c93f6cf1076ac0732b'
  says: the owner that can replace the signer
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x206529715b09f7bb24da16c93f6cf1076ac0732b'
  min: 300
  says: the owner account has sent transactions and is live
  for:
  - notes
- id: ownercode
  code: '0x206529715b09f7bb24da16c93f6cf1076ac0732b'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: signer
  call: '0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  fn: revealSigner()(address)
  is: '0xfdb1c1517c8f2a6a2b60ffc556f3a5cd361684b2'
  says: the reveal signer is set
  for:
  - notes
- id: signercode
  code: '0xfdb1c1517c8f2a6a2b60ffc556f3a5cd361684b2'
  is: empty
  says: the reveal signer has no code yet
  for:
  - notes
- id: storer
  call: '0x6d464e6698d67954e8f4ff88eb3e7ffb7d985d90'
  data: '0x513133f0'
  is: '0x0000000000000000000000005e97b01e786d2dee385127cae6b2e1cb93d2ecd8'
  says: the storage contract's storer() returns this address
  for:
  - evidence-2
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
- who: r-5e97b01e, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: the reveal signer gates every reveal, and the owner can replace it by a direct
    call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every reveal needs the stored signer's ECDSA signature; the live owner replaces it by a direct call: PQ-17, INFORMATIONAL."
  claims: "89fdcd14f773860e237c437798c253da76921fd6520b0fd51f4c81dded5ee7d9"
related: []
---

## What happens

GlyphVoid token holders store their revealed art through this contract once the project's reveal signer approves the exact bytes with an ECDSA signature. If that signer's account takes real code, reveals fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x5e97b01e786d2dee385127cae6b2e1cb93d2ecd8#code) recovers the signature with ECDSA, compares it with the stored reveal signer, and lets the owner replace it.
- The [art storage contract](https://etherscan.io/address/0x6d464e6698d67954e8f4ff88eb3e7ffb7d985d90) names this address as the one that stores revealed art.

## Reviewer notes

### Mechanism

revealCompressed (GlyphVoidUserReveal.sol, lines 50-64) checks the deadline, that the art is not stored yet and that the caller owns the token, then recovers an EIP-191 signature over revealHash with solady ECDSA.recoverCalldata, which forwards all gas to the precompile, and reverts unless the result equals revealSigner. It then calls storeSVGCompressed on the storage contract, whose storer() returns this address. setRevealSigner (lines 44-48, onlyOwner) replaces the signer with any non-zero address. At the block revealSigner is 0xfdb1c1517c8f2a6a2b60ffc556f3a5cd361684b2, an account with no code, and owner() is 0x206529715b09f7bb24da16c93f6cf1076ac0732b, an account with no code that has sent 300 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: revealCompressed only recovers and compares (lines 58-60).
- Ruled out: a fixed gas amount: solady's recover passes gas() to the precompile (ECDSA.sol line 111), so nothing fails under the change with nobody migrating.
- Ruled out: an unset or contract signer: revealSigner is set and has no code at the block.
- Ruled out: a dead owner: owner() is a live account with no code and nonce 300, so setRevealSigner can be called.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
