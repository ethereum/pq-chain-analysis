---
id: subsidypayer-6e369754-rotate-signer-before-migrating
format: 2
title: Swap subsidy payer stops paying if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Subsidies stop only if the signer key's account takes real code, and setSigner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e369754595662379611e0dfb405950e33756e2a'
  name: SubsidyPayer
  code: verified
  code_url: https://etherscan.io/address/0x6e369754595662379611e0dfb405950e33756e2a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 130
  whose: operator
  basis: held
activity:
  txs_90d: 177
impact: liveness
action: Have the signer-setter Safe replace the signer with setSigner before the signer key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  line: 285
  has: ECDSA.tryRecoverCalldata(_hashTypedDataV4(structHash), signature);
  says: the subsidy signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  line: 286
  has: return err == ECDSA.RecoverError.NoError && recovered == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  lines:
  - 245
  - 247
  has: return SkipReason.InvalidSignature;
  says: a signature that does not recover to the signer makes pay skip the subsidy
  for:
  - evidence-1
  - what
- id: routeronly
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  line: 128
  has: if (msg.sender != router) revert SubsidyPayer__NotRouter();
  says: only the router can call pay
  for:
  - what
- id: budget
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  line: 21
  has: Holds the subsidy budget and pays one signed subsidy per nonce.
  says: the contract holds the operator's subsidy budget
  for:
  - what
  - whose
- id: withdraw
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  lines:
  - 174
  - 176
  has: onlyRole(BUDGET_ROLE)
  says: the budget role withdraws the budget without any signature
  for:
  - whose
- id: setter
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  lines:
  - 161
  - 170
  has: signer = newSigner;
  says: setSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterrole
  source: '0x6e369754595662379611e0dfb405950e33756e2a'
  file: src/SubsidyPayer.sol
  line: 163
  has: onlyRole(SIGNER_SETTER_ROLE)
  says: setSigner is gated by the signer-setter role
  for:
  - action
  - evidence-2
- id: signer
  call: '0x6e369754595662379611e0dfb405950e33756e2a'
  fn: signer()(address)
  is: '0x6980462cf6df2acfe9426e0c88be513a00f69c8b'
  says: the stored signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0x6980462cf6df2acfe9426e0c88be513a00f69c8b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x6e369754595662379611e0dfb405950e33756e2a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-2
- id: setterholder
  call: '0x6e369754595662379611e0dfb405950e33756e2a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x14d28372571b41a35916dec648e4534784630313f63056bcd0cca23cf08708ba'
  - '0x613112acd43d95d4be257dae562fb8ea4d7ed455'
  is: true
  says: the signer-setter role is held by 0x6131...d455, the address the deployment named as signerSetter
  for:
  - action
  - evidence-2
  - justification
- id: setterdeploy
  tx: '0xe596c5734ceed05e35ac02cfa79013de40dd5675ab1d0cb7bdd9690892f47af0'
  to: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  ok: true
  says: the deployment, whose constructor arguments name 0x6131...d455 as signerSetter
  for:
  - notes
- id: settersafe
  call: '0x613112acd43d95d4be257dae562fb8ea4d7ed455'
  fn: getThreshold()(uint256)
  is: '3'
  says: the signer-setter is a Safe needing 3 of its owners
  for:
  - action
  - evidence-2
- id: settersafecode
  code: '0x613112acd43d95d4be257dae562fb8ea4d7ed455'
  is: contract
  says: the signer-setter is a contract (a Safe proxy), not a lone key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e369754, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SubsidyPayer (verified): pay, callable only by the router, recovers a subsidy signature with
    ECDSA and skips the subsidy unless it matches the one stored signer; no ERC-1271 path. setSigner, gated on SIGNER_SETTER_ROLE,
    replaces it. A signer whose account takes real code stops every subsidy until rotated: PQ-17, INFORMATIONAL
    (was LOW), liveness, operator''s budget. Fix: the signer-setter Safe rotates the key first. My correction before
    the refuter read it: the author left open who holds SIGNER_SETTER_ROLE (not enumerable). I answered it from
    the deployment''s constructor arguments (CREATE2 deployment tx 0xe596...7af0 names 0x6131...d455 as signerSetter,
    creation tx found through Etherscan), confirmed with hasRole at the block; it is a Safe with threshold 3 of
    6. Added those checks, removed the question, named the Safe in the action and evidence. Refuter agreed with
    the corrected card, no objection.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isSignedBySigner (src/SubsidyPayer.sol:285-286) requires ECDSA recovery to equal the stored signer, and setSigner (lines 161-170) lets the setter-role Safe replace it"
  claims: "38ff05ce060fb35b441c2a35fbe6923897a8c2ef37b7bea62131f0a481d453ae"
related: []
---

## What happens

This contract pays swap subsidies from its own budget when the router passes a subsidy signed by one stored signer key. If that key's account moves to real code, every subsidy is skipped until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [pay](https://etherscan.io/address/0x6e369754595662379611e0dfb405950e33756e2a#code) recovers the subsidy signature with ECDSA and skips the subsidy unless it matches the stored signer.
- The contract is not paused; its [signer](https://etherscan.io/address/0x6980462cf6df2acfe9426e0c88be513a00f69c8b) has no code, and a [Safe](https://etherscan.io/address/0x613112acd43d95d4be257dae562fb8ea4d7ed455) holding the setter role can replace it.

## Reviewer notes

### Mechanism

The router (immutable, the only allowed caller) calls pay with a Subsidy struct and an EIP-712 signature. _skipReason checks the pause flag and the deadline, then _isSignedBySigner hashes the struct, recovers it with ECDSA.tryRecoverCalldata and requires the recovered address to equal the stored signer. On a mismatch pay emits SubsidySkipped(InvalidSignature) and returns false without reverting. Under EIP-8151 a signer account with real code recovers nothing, so every subsidy is skipped. setSigner, gated by SIGNER_SETTER_ROLE (a role that administers itself), replaces the stored signer; invalidateNonces cancels signed subsidies. The budget belongs to the operator: BUDGET_ROLE withdraws it with withdraw, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isSignedBySigner only calls ECDSA.tryRecoverCalldata and compares with signer (lines 284-286).
- Ruled out: a signature checked later after another party relied on it: the subsidy is checked in the same swap call that pays it, and invalidateNonces lets the signer-setter cancel it, so this is a migration notice, not a voided signature.
- Ruled out: a failure with nobody migrating: the dossier's replay of 0xd5cfbd2ebeabb8518b55a3a6aa9177b1acca56ed63026f83405ee3c490884599 succeeds under EIP-8151 alone; the recovery runs with the gas the call forwards, no fixed gas amount.
- Ruled out: an unused or retired address: the scan saw 173 recoveries here in its two-week window, all of the stored signer 0x6980462cf6df2acfe9426e0c88be513a00f69c8b, and the contract is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
