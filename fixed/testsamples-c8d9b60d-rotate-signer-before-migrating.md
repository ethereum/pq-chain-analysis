---
id: testsamples-c8d9b60d-rotate-signer-before-migrating
format: 2
title: 'TestSamples: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing can break while no signer is set; one set later can be replaced before its account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  name: TestSamples
  code: verified
  code_url: https://etherscan.io/address/0xc8d9b60d79cad803eb165a95ede37fd0d372920c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: If a signer is set again, replace it with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  file: TestSamples.sol
  line: 139
  has: if (signer != ECDSA.recover(
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  file: TestSamples.sol
  line: 106
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  file: TestSamples.sol
  line: 139
  has: if (signer != ECDSA.recover(
  says: claim reverts unless the recovered address equals the stored signer
  for:
  - what
  - justification
  - notes
- id: guard-recover-zero
  source: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: ECDSA.recover refuses a zero result, so no signature matches a zero signer
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: at the block the signer is zero, so every claim reverts
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  file: TestSamples.sol
  line: 106
  has: function setSigner(address _signer) external lockable onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setSigner sets the signer; only a holder of DEFAULT_ADMIN_ROLE can call it
  for:
  - what
  - evidence-2
  - notes
- id: setter-unlocked
  call: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  fn: functionLocked(bytes4)(bool)
  args:
  - '0x6c19e783'
  is: false
  says: setSigner is not locked at the block
  for:
  - what
  - evidence-2
  - notes
- id: admin
  call: '0xc8d9b60d79cad803eb165a95ede37fd0d372920c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcd8364ddca79d9601a9059c5e677c8f633c107b9'
  is: true
  says: 0xcd8364ddca79d9601a9059c5e677c8f633c107b9 holds DEFAULT_ADMIN_ROLE, so it can call setSigner
  for:
  - what
  - evidence-2
  - notes
- id: admin-code
  code: '0xcd8364ddca79d9601a9059c5e677c8f633c107b9'
  is: contract
  bytes: 171
  says: the admin is a contract
  for:
  - what
  - evidence-2
  - notes
- id: admin-safe
  bytecode: '0xcd8364ddca79d9601a9059c5e677c8f633c107b9'
  has: 'a619486e'
  says: 'the admin''s code is a Safe proxy: it answers masterCopy()'
  for:
  - what
  - evidence-2
  - notes
- id: admin-threshold
  call: '0xcd8364ddca79d9601a9059c5e677c8f633c107b9'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 owner signatures
  for:
  - notes
- id: admin-live
  nonce: '0xcd8364ddca79d9601a9059c5e677c8f633c107b9'
  min: 1
  says: the admin Safe has executed a transaction, so it can act
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer() is zero and OZ 4.5 recover reverts on a zero result (ECDSA.sol 170-171, via _throwError), so claim (line 139) always reverts; setSigner unlocked, role held by a 2-of-n Safe"
  claims: "51ef0c0acc6108d6752cbc87440a3ae050db2bbd7f0a3fc6bc2fc2225c317e22"
related: []
---

## What happens

TestSamples checks the signer's ECDSA signature for claims, but no signer is set, so every claim reverts. Its admin, a Safe, can set one with setSigner; a signer set later is refused once its account takes real code. EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0xc8d9b60d79cad803eb165a95ede37fd0d372920c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xc8d9b60d79cad803eb165a95ede37fd0d372920c#code) sets the signer, which is unset, so claims are off; only a holder of the admin role, a Safe at the block, can call it.
- No signer is set at the block: [signer()](https://etherscan.io/address/0xc8d9b60d79cad803eb165a95ede37fd0d372920c#readContract) returns the zero address.

## Reviewer notes

### Mechanism

claim (TestSamples.sol, line 136) recovers a signer on line 139 and tests it on line 139 against the signer it keeps in storage (signer() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (TestSamples.sol, line 106) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: signer() is zero and ECDSA.recover refuses a zero result (ECDSA.sol, lines 170-171), so claim reverts at line 139 for every signature. setSigner (line 106, onlyRole(DEFAULT_ADMIN_ROLE)) is not locked; DEFAULT_ADMIN_ROLE is held by 0xcd8364ddca79d9601a9059c5e677c8f633c107b9, a Safe that needs 2 owner signatures, with nonce of at least 1, which can set a real signer. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
