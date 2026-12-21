---
id: familyspace-ddf2a664-rotate-signer-before-migrating
format: 2
title: 'FamilySpace: rotate the guardian before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: A guardian with real code blocks every wallet action for the 90-day removal delay; it can be rotated first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  name: FamilySpace
  code: verified
  code_url: https://etherscan.io/address/0x10c66f60adf0e747fa7c043e1a26f5cb32964314#code
  proxy_of: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  copies: 24
  family: ded38fe61e409e489784d2a197bd073a
  upgradeable: 'no'
  admin: '0x7a9e340ef549cfd3ae401e59c8a746d8abb936bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Rotate the guardian with an owner-signed RotateGuardian action before moving its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 438
  has: '(address recovered, , ) = ECDSA.tryRecover(digest, sig.r, sig.vs);'
  says: the guardian check recovers its co-signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 439
  has: 'if (recovered != expected) revert BadGuardianSignature();'
  says: the recovered address must be the guardian
  for:
  - evidence-1
  - justification
  - what
- id: execute-needs-guardian
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 237
  has: 'if (_needsGuardianSig(kind)) _checkGuardianSig(digest, guardianSig, guardian);'
  says: execute checks the guardian's co-signature
  for:
  - evidence-1
  - what
- id: every-action
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [410, 412]
  has: 'bool removal = kind == ActionKind.ProposeGuardianRemoval || kind == ActionKind.CancelGuardianRemoval; return guardian != address(0) && !removal;'
  says: while a guardian is set, every action but proposing or cancelling its removal needs its co-signature
  for:
  - what
  - justification
  - notes
- id: root-needs-guardian
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 258
  has: 'if (guardian != address(0)) _checkGuardianSig(digest, guardianSig, guardian);'
  says: replaceMemberRoot checks the guardian's co-signature too
  for:
  - what
  - notes
- id: setter
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [288, 289]
  has: '} else if (kind == ActionKind.RotateGuardian || kind == ActionKind.SetGuardian) { _setGuardian(a.guardian);'
  says: an owner-signed action rotates the guardian
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-owner-only
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [421, 426]
  has: 'Role guardedRole = hasGuardian ? Role.Owner : Role.Nobody;'
  says: with a guardian set, rotating it is the owner's action
  for:
  - action
  - evidence-2
  - notes
- id: removal-delay
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 128
  has: uint64 private constant REMOVAL_DELAY = 90 days;
  says: removing the guardian without its signature takes 90 days
  for:
  - what
  - justification
  - evidence-2
  - notes
- id: removal
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [268, 272]
  has: function executeGuardianRemoval() external nonReentrant {
  says: after the delay anyone can remove the guardian
  for:
  - evidence-2
  - notes
- id: signer
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  fn: guardian()(address)
  is: '0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0'
  says: The guardian at the block is 0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0'
  is: empty
  says: 'the guardian''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wallet-owner
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  fn: owner()(address)
  is: '0x7a9e340ef549cfd3ae401e59c8a746d8abb936bb'
  says: the wallet's owner, who rotates the guardian, is 0x7a9e…36bb
  for:
  - action
  - notes
- id: signed-tx
  tx: '0x3d2e51f5ded819a493570f666034d9aa07ad538a6d6115e769c421d3b99aac31'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (line 237) and replaceMemberRoot (258) need the guardian co-signature via tryRecover (438-439), no 1271; an owner-signed RotateGuardian (288-289) replaces it; removal takes 90 days (128)."
  claims: "24c85102a7648a1756546eecef796471bc929b6332d8912bfe0f7ee3d4510db3"
related: []
---

## What happens

This family wallet needs its guardian's ECDSA co-signature on every action while a guardian is set. If the guardian's account takes real code, every action fails until the owner removes the guardian, which takes 90 days. EIP-7702 delegations still work. The owner can rotate the guardian first.

## Evidence

- [execute and replaceMemberRoot](https://etherscan.io/address/0x10c66f60adf0e747fa7c043e1a26f5cb32964314#code) recover the guardian's co-signature with ECDSA and accept only the guardian; the code never asks that account.
- An owner-signed [RotateGuardian](https://etherscan.io/address/0x10c66f60adf0e747fa7c043e1a26f5cb32964314#code) action replaces the guardian; removing it without its signature takes 90 days.
- The guardian at the block is [0xacfe…8ef0](https://etherscan.io/address/0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0), an account without code.

## Reviewer notes

### Mechanism

execute (src/FamilySpace.sol, line 221) checks the guardian's co-signature on line 237, and replaceMemberRoot on line 258, through _checkGuardianSig (lines 437-439: tryRecover, then the recovered address must be the guardian). _needsGuardianSig (lines 410-412) requires it for every action but proposing or cancelling its removal. Neither isValidSignature selector is in the code, so the guardian's account is never asked. An owner-signed RotateGuardian action (lines 288-289, 421-426) replaces the guardian with its co-signature; without it, the owner proposes removal, which executeGuardianRemoval (line 268) completes after REMOVAL_DELAY, 90 days (line 128). Under EIP-8151 the recovery returns no address for a guardian with real code, so every guarded action fails for those 90 days; a delegated account still recovers. The creator signature that initialize checks (lines 210-211) is against an address given in the call, and initialize has already run.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The wallet's owner (0x7a9e…36bb) and the guardian (0xacfe…8ef0) are accounts without code that have sent no transaction from their own address; their keys sign the wallet's messages, which relayers submit.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392): the card cited initialize's creator check but named the guardian as the signer; it now cites the guardian's co-signature on every action and the owner's way to rotate it. Migration notice and rating stand.
