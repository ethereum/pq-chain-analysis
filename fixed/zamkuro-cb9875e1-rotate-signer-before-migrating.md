---
id: zamkuro-cb9875e1-rotate-signer-before-migrating
format: 2
title: 'Zamkuro: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mint phases ended before the block. The owner can schedule them again; then a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  name: Zamkuro
  code: verified
  code_url: https://etherscan.io/address/0xcb9875e15583863cd2c3602a3e4760cc6f050af2#code
  copies: 2
  family: bb9824b558e83aad325957235d967e98
  upgradeable: 'no'
  admin: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  file: contracts/Zamkuro.sol
  line: 208
  has: (address who, ECDSA.RecoverError err, ) = ECDSA.tryRecover(digest, signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  file: contracts/Zamkuro.sol
  line: 209
  has: if (err != ECDSA.RecoverError.NoError || who != signer || who == address(0)) revert NotAllowlisted();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  file: contracts/Zamkuro.sol
  line: 426
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: signer()(address)
  is: '0xe1c0602d1d450064229c3e1903fe88ee790e9300'
  says: The signer it keeps in storage is 0xe1c0602d1d450064229c3e1903fe88ee790e9300 at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0xe1c0602d1d450064229c3e1903fe88ee790e9300'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: phase-gate
  source: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  file: contracts/Zamkuro.sol
  line: 204
  has: if (p != Phase.Public) {
  says: mint recovers a signature only when the phase is not Public
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-public
  source: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  file: contracts/Zamkuro.sol
  line: 396
  has: if (publicDuration == 0 || t < publicDuration) return Phase.Public;
  says: after the private phases the phase is Public, with no end while publicDuration is 0
  for:
  - what
  - evidence-3
  - notes
- id: phase-now
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: phase()(uint8)
  is: 3
  says: the phase is Public (3) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: mint-start
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: mintStart()(uint64)
  is: 1792233780
  says: the schedule started at this time, before the block
  for:
  - notes
- id: vault-duration
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: vaultDuration()(uint32)
  is: 120
  says: the Vault phase lasts this many seconds
  for:
  - notes
- id: zamkurolist-duration
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: zamkurolistDuration()(uint32)
  is: 180
  says: the Zamkurolist phase lasts this many seconds
  for:
  - notes
- id: public-duration
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: publicDuration()(uint32)
  is: 0
  says: the Public phase has no end at the block
  for:
  - evidence-3
  - notes
- id: schedule-setter
  source: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  file: contracts/Zamkuro.sol
  lines:
  - 408
  - 409
  has: 'function setSchedule(uint64 start, uint32 vaultSecs, uint32 zamkurolistSecs, uint32 publicSecs) external onlyOwner { mintStart = start;'
  says: the owner can set a new schedule with private phases
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xcb9875e15583863cd2c3602a3e4760cc6f050af2'
  fn: owner()(address)
  is: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the owner is an account with an EIP-7702 delegation, so its key still acts
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  min: 1
  says: the owner's account has sent transactions, so it can schedule private phases again
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Zamkuro.sol:204-209) checks the stored signer's ECDSA signature outside Public; phase() is 3 at the block, and the owner (nonce 44) holds setSchedule (408) and setSigner (426)"
  claims: "8a3a978075491f7f55eb4a9d82a406445029bd74c3bf20cc866717150185891d"
related: []
---

## What happens

Zamkuro checks the stored signer's ECDSA signature only in its two private mint phases, which ended before the block: mint is public and checks no signature. The owner can schedule private phases again; then a signer with real code breaks them. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xcb9875e15583863cd2c3602a3e4760cc6f050af2#code) checks a signature only outside the Public phase, recovering it with ECDSA against the stored signer.
- [setSchedule and setSigner](https://etherscan.io/address/0xcb9875e15583863cd2c3602a3e4760cc6f050af2#code) set the phase schedule and replace the signer; only the owner can call them.
- The phase is Public at the block and has no end; the owner is [0xa5f4…e024](https://etherscan.io/address/0xa5f4101a75addd5ad622118604aaa09c5743e024), an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

mint (contracts/Zamkuro.sol, line 201) recovers a signer on line 208 and tests it on line 209 against the signer it keeps in storage (signer() returns 0xe1c0602d1d450064229c3e1903fe88ee790e9300). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Zamkuro.sol, line 426) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint checks a signature only when phase() is not Public (line 204), and phase() returns Public once mintStart plus the two private durations has passed, for good while publicDuration is 0 (line 396). At the block mintStart is 1792233780, the private phases last 120 and 180 seconds, publicDuration is 0, and phase() is Public. The owner, an account with an EIP-7702 delegation that has sent transactions, can schedule private phases again with setSchedule (line 408); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#520) states the ended private mint phases and the owner's way to schedule them again; migration notice and rating stand.
