---
id: tenshiakuma-72d4174a-rotate-signer-before-migrating
format: 2
title: 'TenshiAkuma: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is locked. If the owner opens pre-mint, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72d4174a47218f60f16569823c14682869a13084'
  name: TenshiAkuma
  code: verified
  code_url: https://etherscan.io/address/0x72d4174a47218f60f16569823c14682869a13084#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0df6756d048be2504866f979cc9a2cefe270bb9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x72d4174a47218f60f16569823c14682869a13084'
  file: TenshiAkuma.sol
  line: 1539
  has: require(recoverSigner(signature) == adminSigner, "Not on allowlist");
  says: preMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x72d4174a47218f60f16569823c14682869a13084'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x72d4174a47218f60f16569823c14682869a13084'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x72d4174a47218f60f16569823c14682869a13084'
  file: TenshiAkuma.sol
  line: 1599
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf6ff4dbae2d50f00d84cdeacba3105e2aa4c618b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x72d4174a47218f60f16569823c14682869a13084'
  file: 'TenshiAkuma.sol'
  line: 1538
  has: 'require(phase == SalePhase.PreMint, "Allowlist sale is not active");'
  says: 'preMint runs only in the PreMint phase'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-enum
  source: '0x72d4174a47218f60f16569823c14682869a13084'
  file: 'TenshiAkuma.sol'
  line: 1509
  has: 'Locked,'
  says: 'Phase 0 is Locked'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-phase
  call: '0x72d4174a47218f60f16569823c14682869a13084'
  fn: 'phase()(uint8)'
  is: '0'
  says: 'The phase is 0 (Locked) at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x72d4174a47218f60f16569823c14682869a13084'
  file: 'TenshiAkuma.sol'
  line: 1591
  has: 'function setPhase(SalePhase phase_) external onlyOwner {'
  says: 'The owner can set the phase'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x72d4174a47218f60f16569823c14682869a13084'
  fn: 'owner()(address)'
  is: '0xe0df6756d048be2504866f979cc9a2cefe270bb9'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xe0df6756d048be2504866f979cc9a2cefe270bb9'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xe0df6756d048be2504866f979cc9a2cefe270bb9'
  min: 1
  says: 'The owner has sent transactions by the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: phase Locked; owner setPhase reopens preMint; recoverSigner == adminSigner, setSigner; preMint has no supply cap (TenshiAkuma.sol:1534-1555)"
  claims: "55efe0078a83a40e5c2fccef099f2fbb848d990de0156cd6b737f14975c1dde8"
related: []
---

## What happens

TenshiAkuma's preMint is dormant: the sale phase is Locked. The owner can set the pre-mint phase; mints then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [preMint](https://etherscan.io/address/0x72d4174a47218f60f16569823c14682869a13084#code) runs only in the pre-mint phase, then checks an ECDSA signature against the stored signer.
- [setPhase and setSigner](https://etherscan.io/address/0x72d4174a47218f60f16569823c14682869a13084#code) open the phase and replace the signer; only the owner can call them.
- The phase is Locked; the owner is [0xe0df…0bb9](https://etherscan.io/address/0xe0df6756d048be2504866f979cc9a2cefe270bb9), an account without code.

## Reviewer notes

### Mechanism

preMint (TenshiAkuma.sol, line 1534) recovers a signer on line 1539 and tests it on line 1539 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (TenshiAkuma.sol, line 1599) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase is 0 (Locked, line 1509), so preMint fails at line 1538. The owner, an account without code that has sent transactions, can set the pre-mint phase with setPhase (line 1591); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Locked sale phase and the owner's setPhase that reopens preMint; migration notice and rating stand.
