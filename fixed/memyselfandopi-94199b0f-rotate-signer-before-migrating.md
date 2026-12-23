---
id: memyselfandopi-94199b0f-rotate-signer-before-migrating
format: 2
title: 'MeMyselfAndOPI: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed presale minting is dormant; the owner can reopen it and replace the signer before migration.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  name: MeMyselfAndOPI
  code: verified
  code_url: https://etherscan.io/address/0x94199b0f2ae26fb95f167f52d53fc96558c320f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x338fe4dee63031e61ac90cc21cc6604f2c306b23'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  file: src/generic/MeMyselfAndOPI.sol
  line: 377
  has: return signer == ECDSA.recover(hash, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  file: src/generic/Signable.sol
  line: 24
  has: function transferSigner
  says: transferSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  fn: signer()(address)
  is: '0x338fe4dee63031e61ac90cc21cc6604f2c306b23'
  says: The signer it keeps in storage is 0x338fe4dee63031e61ac90cc21cc6604f2c306b23 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-closed
  call: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  fn: phase()(uint8)
  is: 2
  says: The active phase is the unsigned main sale, not the signed presale.
  for: [what, justification, notes]
- id: phase-guard
  source: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  file: src/generic/MeMyselfAndOPI.sol
  line: 178
  has: phaseRequired(Phase.PRE_SALE)
  says: Signed presale minting requires the presale phase.
  for: [what, justification, notes]
- id: reopening
  source: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  file: src/generic/MeMyselfAndOPI.sol
  lines: [314, 316]
  has: _phase = phase_;
  says: The owner can select the presale phase again.
  for: [what, justification, evidence-2, notes]
- id: live-owner
  call: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  fn: owner()(address)
  is: '0x338fe4dee63031e61ac90cc21cc6604f2c306b23'
  says: The owner is the checked account without code.
  for: [what, justification, evidence-2, notes]
- id: supply
  call: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  fn: totalSupply()(uint256)
  is: 181
  says: The lifetime minted counter leaves room below the cap.
  for: [notes]
- id: capacity
  call: '0x94199b0f2ae26fb95f167f52d53fc96558c320f7'
  fn: maxSupply()(uint256)
  is: 444
  says: The cap exceeds the lifetime minted counter.
  for: [notes]
- id: signer-code
  code: '0x338fe4dee63031e61ac90cc21cc6604f2c306b23'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (MeMyselfAndOPI.sol:377) compares ECDSA.recover only with the stored signer; transferSigner (Signable.sol:24) replaces it; signer 0x338f\u20266b23 has no code; no 1271 selector."
  claims: "5a0ebb8c4c58e4205dc34b151e8a39e10cc8cbb5c782f0cbbcccdf1e0303c48d"
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source and pinned checks establish a dormant, reopenable ECDSA-only presale, a live owner able to rotate the signer, remaining supply, and no duplicate finding."
  claims: "6c1fb2b2decca819d7faafb54aeb2927d7e408348e69aba04857a4ce28dcf335"
related: []
---

## What happens

MeMyselfAndOPI's signed presale is dormant while the main sale is selected. The owner can reopen it and replace its signer. If reopened after the signing account moves to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0x94199b0f2ae26fb95f167f52d53fc96558c320f7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [Owner controls](https://etherscan.io/address/0x94199b0f2ae26fb95f167f52d53fc96558c320f7#code) can select the presale again with setPhase and replace its signer with transferSigner.
- The signer at the block is [0x338f…6b23](https://etherscan.io/address/0x338fe4dee63031e61ac90cc21cc6604f2c306b23), an account without code.

## Reviewer notes

### Mechanism

_verify (src/generic/MeMyselfAndOPI.sol, line 372) recovers a signer on line 377 and tests it on line 377 against the signer it keeps in storage (signer() returns 0x338fe4dee63031e61ac90cc21cc6604f2c306b23). Neither isValidSignature selector is in the code, so that account is never asked. transferSigner (src/generic/Signable.sol, line 24) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- preSaleMint requires phase PRE_SALE (1), but phase() is MAIN_SALE (2). The nonzero owner has no code and can select phase 1 with setPhase.
- totalSupply reports lifetime minted 181 below maxSupply 444. After reopening, a fresh caller with a signed allocation and sufficient payment can mint. _mintLogic uses sequential IDs and Solmate _safeMint; operator filters apply to transfers and approvals, not minting. No fixed expiry or downstream collection gates this path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds the signed presale dormant under the selected main-sale phase.
