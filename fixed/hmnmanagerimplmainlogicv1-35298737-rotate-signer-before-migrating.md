---
id: hmnmanagerimplmainlogicv1-35298737-rotate-signer-before-migrating
format: 2
title: Verification registry's signing keys must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signing key's account moves to real code; the owner can replace the admin
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35298737f6c1a1b9cb5d95a0515d635bf9151b53'
  name: HmnManagerImplMainLogicV1
  code: verified
  code_url: https://etherscan.io/address/0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e#code
  proxy_of: '0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e'
  copies: 21
  family: 9927fcf60b798aba814cb9304189c20c
  upgradeable: 'yes'
  admin: '0x3bd68163145cfabf941d85bf9cc3fd46231bbf45'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the admin signing key with setAdmin before its account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e'
  file: src/HmnManagerImplMainLogicV1.sol
  line: 413
  has: address signer = ECDSA.recover(_hash, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e'
  file: src/HmnManagerImplMainLogicV1.sol
  line: 414
  has: if (signer != admin && signer != owner()) revert InvalidSignature(
  says: the recovered address must be the admin or the owner, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setadmin
  source: '0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e'
  file: src/HmnManagerImplBase.sol
  lines:
  - 390
  - 393
  has: function setAdmin(address _admin) external virtual onlyOwner
  says: the owner can replace the admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x35298737f6c1a1b9cb5d95a0515d635bf9151b53'
  fn: owner()(address)
  is: '0x3bd68163145cfabf941d85bf9cc3fd46231bbf45'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x3bd68163145cfabf941d85bf9cc3fd46231bbf45'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - what
- id: adminslot
  storage: '0x35298737f6c1a1b9cb5d95a0515d635bf9151b53'
  slot: '0x36'
  is: '0x000000000000000000000002494fcc4bd8bd40fac10d7173852d36d6a440ec6f'
  says: slot 54 holds the chain id 2 and the admin 0x494fcc4bd8bd40fac10d7173852d36d6a440ec6f
  for:
  - what
- id: admincode
  code: '0x494fcc4bd8bd40fac10d7173852d36d6a440ec6f'
  is: empty
  says: the admin is an account with no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-35298737, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verification registry''s signing keys must be rotated before moving to real code. The registry saves
    a verification only if it carries an ECDSA signature from its admin key or its owner key. A signer whose account
    moves to real code stops counting; an EIP-7702 delegation keeps working. Both keys are ordinary accounts today,
    and the owner can replace the admin. Replace the admin signing key with setAdmin before its account moves to
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The registry saves a verification only if it carries an ECDSA signature from its admin key or its owner key. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Both keys are ordinary accounts today, and the owner can replace the admin.

## Evidence

- [saveSignedVerification](https://etherscan.io/address/0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e#code) recovers the signer with ECDSA and reverts unless it is the admin or the owner.
- [setAdmin](https://etherscan.io/address/0xb74d2e5bc217bf6ca2616999f8d22c3d090e111e#code) lets the [owner](https://etherscan.io/address/0x3bd68163145cfabf941d85bf9cc3fd46231bbf45) replace the admin; the owner has no code.

## Reviewer notes

### Mechanism

saveSignedVerification (HmnManagerImplMainLogicV1.sol, lines 396-424) builds an EIP-712 hash of the level, nullifier, timestamp, sender and nonce, recovers the signer with ECDSA.recover and reverts unless the signer is the stored admin or the owner. There is no ERC-1271 branch. The admin is stored in slot 54 beside the chain id; setAdmin (onlyOwner) replaces it. The owner is an Ownable2Step owner: transferOwnership then acceptOwnership by the new owner. Either key alone is enough, so one of them moving to real code leaves the other signing; signatures stop only if both stop counting, and the owner can still call setAdmin from its own account.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: saveSignedVerification has none (lines 412-414).
- Ruled out: a gas or other failure with nobody migrating: ECDSA.recover is OpenZeppelin's and forwards its gas, so no fixed amount.
- Ruled out: a direct path: registerVerification (line 664) saves a World ID verification at the contract's configured level (1 at the block) and needs no signature, but it is a separate path from the signed one.
- Ruled out: who holds the admin key is not shown by the source or the chain; the card therefore addresses the owner, who can replace it.
- Ruled out: the registry's use since early 2025 is not established: the dossier's table shows signed verifications up to block 21,932,149, and the one call in the last 90 days is not a signed verification.
- Ruled out: 21 addresses run the same proxy code with their own state; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
