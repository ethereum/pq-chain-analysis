---
id: authregistry-7363ffc0-rotate-signer-before-migrating
format: 2
title: Brava auth settings need a Safe owner whose account has no real code
status: confirmed
severity: INFORMATIONAL
justification: Any one Safe owner signs; an owner that moves to real code stops counting until another owner signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  name: AuthRegistry
  project: brava-finance
  code: verified
  code_url: https://etherscan.io/address/0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Safe owners to keep one owner account without real code to sign auth bundles before all owners move
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  file: project/contracts/auth/AuthRegistry.sol
  line: 118
  has: address signer = ECDSA.recover(digest, _signature);
  says: the bundle's signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: siglen
  source: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  file: project/contracts/auth/AuthRegistry.sol
  line: 113
  has: if (_signature.length != SIGNATURE_LENGTH) {
  says: only a 65-byte ECDSA signature is accepted, so no ERC-1271 signature fits
  for:
  - evidence-1
  - what
- id: owner
  source: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  file: project/contracts/auth/AuthRegistry.sol
  line: 140
  has: if (!IOwnerManager(_safe).isOwner(_signer)) {
  says: the recovered signer must be a current owner of the deployed Safe
  for:
  - action
  - evidence-1
  - justification
  - what
- id: author
  source: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  file: project/contracts/auth/AuthRegistry.sol
  line: 15
  has: '@author Brava Finance'
  says: the verified source names Brava Finance as its author
  for:
  - project
  - what
- id: tx1
  tx: '0xc1dd721d09b21fc766ad1bf20e098b5f2a5480d1e20b04b8a1f8723976ddac3f'
  to: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  ok: false
  says: a call to applyAuthBundle that failed as sent
  for:
  - notes
- id: tx2
  tx: '0x61623f13bfe21195df69beed6bf00f2e2bd90cb9b30a29e286acf9dadc51a45b'
  to: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  ok: false
  says: a later call to applyAuthBundle that failed as sent
  for:
  - notes
- id: ver
  call: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  fn: getVersion(address)(uint256)
  args:
  - '0x5f27b85a2af0496796c4a50834d3b3d3e9d88db9'
  is: '0'
  says: the Safe the first call targeted has no configuration here
  for:
  - notes
- id: modreg
  call: '0xec876aa56cf199b32d9507b6a7a86305a91b49b5'
  fn: authRegistry()(address)
  is: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  says: the Brava module listed by that Safe's getModulesPaginated reads another registry
  for:
  - notes
- id: tx6
  tx: '0x13308618430d5efb45774f372a23a677b994c24f39108c6ca803d6f6749cea9a'
  to: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  ok: true
  says: an applyAuthBundle call for Safe 0x36be1879… succeeded
  for:
  - evidence-2
- id: ver6
  call: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  fn: getVersion(address)(uint256)
  args:
  - '0x36be187939fe903c06d28fa9740fd3f246e76033'
  is: '1'
  says: that Safe's settings stand at version 1
  for:
  - evidence-2
- id: mgr6
  call: '0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb'
  fn: isManager(address,address)(bool)
  args:
  - '0x36be187939fe903c06d28fa9740fd3f246e76033'
  - '0x9eedcbc62c60c3a9bc32305bfc3810985e91298d'
  is: 'true'
  says: a manager is stored for that Safe
  for:
  - evidence-2
- id: safe6
  code: '0x36be187939fe903c06d28fa9740fd3f246e76033'
  is: contract
  says: that Safe is deployed
  for:
  - evidence-2
- id: mod6
  call: '0x36be187939fe903c06d28fa9740fd3f246e76033'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x9596477b46f6503e4a72822445e402983ba87966'
  is: 'true'
  says: the Safe enables Brava module 0x9596477b…
  for:
  - notes
- id: nosel0
  selector: '0x9596477b46f6503e4a72822445e402983ba87966'
  fn: isManager(address,address)
  absent: true
  says: module 0x9596477b… has no isManager call to a registry
  for:
  - notes
- id: nosel1
  selector: '0x9596477b46f6503e4a72822445e402983ba87966'
  fn: isCoSigner(address,address)
  absent: true
  says: module 0x9596477b… has no isCoSigner call to a registry
  for:
  - notes
- id: nosel2
  selector: '0x9596477b46f6503e4a72822445e402983ba87966'
  fn: getManagerCoSignThreshold(address)
  absent: true
  says: module 0x9596477b… has no getManagerCoSignThreshold call to a registry
  for:
  - notes
- id: nosel3
  selector: '0x9596477b46f6503e4a72822445e402983ba87966'
  fn: isActionTypeAllowed(address,address,uint8)
  absent: true
  says: module 0x9596477b… has no isActionTypeAllowed call to a registry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7363ffc0, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Brava AuthRegistry changes a Safe''s settings on one Safe owner''s ECDSA signature; anyone may send
    it, so the owner can vouch in its own transaction. PQ-17, INFORMATIONAL. The author first left open whether
    anything reads it. Full call data showed six successful uses for four Safes, and the card now says so. The refuter
    agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: applyAuthBundle takes one 65-byte ECDSA signature of a Safe owner; the successful bundle and the stored version are read: PQ-17, INFORMATIONAL."
  claims: "d69732e6afc8403ea952f7bba081499b3607e19c60eeada7e865adc73c2f7e09"
related: []
---

## What happens

Brava's AuthRegistry records a Safe's managers and co-signers from a bundle that an owner of that Safe signs with ECDSA. An owner whose account moves to real code can no longer sign one; an EIP-7702 delegation keeps working.

## Evidence

- [applyAuthBundle](https://etherscan.io/address/0x7363ffc0c3e993cb4f8d2e9df9c8c9ad6bb54feb#code) recovers one 65-byte ECDSA signature and requires the signer to be an owner of the Safe.
- [A signed bundle](https://etherscan.io/tx/0x13308618430d5efb45774f372a23a677b994c24f39108c6ca803d6f6749cea9a) set a manager for a deployed Safe here; that Safe's settings stand at version 1.

## Reviewer notes

### Mechanism

applyAuthBundle (AuthRegistry.sol, lines 105-130) is permissionless: it checks expiry and a 65-byte signature, hashes the EIP-712 AuthBundle with the Safe as verifyingContract, and recovers the signer with OpenZeppelin ECDSA.recover, which reverts on a zero address. _assertSignerIsOwner (lines 138-148) then requires Safe.isOwner(signer) for a deployed Safe, or, for a Safe not yet deployed, that SAFE_DEPLOYMENT.predictSafeAddress(signer) equals the Safe. _apply (lines 166-209) snapshot-replaces managers, co-signers, threshold and restrictions at a higher version and logs through the shared Logger. Under EIP-8151 a Safe owner whose account has real code recovers to nothing, so its bundles revert; the Safe's other owners, or an owner the Safe adds by its own owner functions, can still sign. Under the amended text the owner's wallet can vouch in the transaction that applies the bundle, which the owner can send itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or direct-call path: applyAuthBundle takes exactly 65 bytes (line 113) and never reads msg.sender; _apply is reached only from line 122.
- Ruled out: breaks with nobody migrating: the recovery goes through ECDSA.recover with all gas forwarded; no gas amount is fixed in this contract.
- Ruled out: two of the calls to this address before the block failed for reasons unrelated to EIP-8151: tx 0xc1dd721d… reverted with Unauthorized() from the Logger at that time, and tx 0x61623f13… with AuthRegistry_SignerNotOwner; both reverted as sent.
- Ruled out: whether anything acts on these settings: six calls to applyAuthBundle succeeded, for four Safes (0xdf30f0ba… version 3, 0xc50a2be0… and 0x8fc99f02… version 1, all three without code at the block; 0x36be1879… version 1). The one deployed Safe, 0x36be1879…, enables module 0x9596477b…, whose code has none of the registry's read selectors (isManager, isCoSigner, getManagerCoSignThreshold, isActionTypeAllowed); the module on Safe 0x5f27b85a… reads another registry, 0x2f75ba58…. No reader of this registry was found; the card states only what this contract does, which does not change its rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
