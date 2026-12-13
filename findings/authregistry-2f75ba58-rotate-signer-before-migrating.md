---
id: authregistry-2f75ba58-rotate-signer-before-migrating
format: 2
title: Brava Safe owners must add another owner key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: An owner whose account takes real code can no longer sign changes; another owner key on the Safe
  still can.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  name: AuthRegistry
  project: brava-finance
  code: verified
  code_url: https://etherscan.io/address/0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116#code
  copies: 3
  family: 700737b59bd9adf4d29ffe01bdbabcba
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 105
impact: liveness
action: Tell Safe owners to add or swap in another owner key on their deployed Safe before moving their own account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 124
  has: address signer = ECDSA.recover(digest, _signature);
  says: applyAuthBundle recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  lines:
  - 144
  - 154
  has: if (!IOwnerManager(_safe).isOwner(_signer)) {
  says: the recovered signer must be an owner of the deployed Safe, or predict the undeployed Safe's address; no
    ERC-1271 call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: single
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 18
  has: The single write path is `applyAuthBundle`
  says: applyAuthBundle is the only function that changes the config
  for:
  - what
- id: per-safe
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 16
  has: Per-chain registry of authorised managers, co-signers, and co-signing thresholds per Safe
  says: the registry holds the managers and co-signers of each Safe
  for:
  - what
  - whose
- id: predict
  call: '0xbcb65b28a566c20b48795624d8715edc17fbcf34'
  fn: predictSafeAddress(address)(address)
  args:
  - '0x025d4ab26563526e6f13b2d5313da1c2d65b3bde'
  is: '0x10314B951eD3987A608E27625639aE26C480FA98'
  says: each Safe is derived from one user's own address
  for:
  - whose
- id: safever
  call: '0x7087248813570efc481135f438bdd731462e9696'
  fn: VERSION()(string)
  is: 1.4.1
  says: a Safe configured through this registry is a Safe 1.4.1
  for:
  - action
- id: swap
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: swapOwner(address,address,address)
  says: the Safe 1.4.1 code can replace an owner
  for:
  - action
  - justification
- id: add
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: addOwnerWithThreshold(address,uint256)
  says: the Safe 1.4.1 code can add an owner
  for:
  - action
- id: approve
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: approveHash(bytes32)
  says: an owner can approve a Safe transaction on chain
  for:
  - notes
- id: safe-owner
  call: '0x7087248813570efc481135f438bdd731462e9696'
  fn: isOwner(address)(bool)
  args:
  - '0x15610084d8a743b3aa5a32af53a17ca3b9c8424a'
  is: 'true'
  says: an account with no code owns a Safe configured here
  for:
  - notes
- id: used
  tx: '0x4e1a44113acb78ffca27f9720b5ba96fd3a471dfa3c85ee5ed882ac7eba87754'
  to: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  ok: true
  says: an auth bundle was applied here on chain
  for:
  - notes
- id: owner-eoa
  code: '0x15610084d8a743b3aa5a32af53a17ca3b9c8424a'
  is: empty
  says: that Safe's owner has no code at the block
  for:
  - notes
- id: v1
  call: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  fn: getVersion(address)(uint256)
  args:
  - '0x7087248813570efc481135f438bdd731462e9696'
  is: '1'
  says: the deployed Safe's auth config is at version 1
  for:
  - notes
- id: cf-empty
  code: '0x10314b951ed3987a608e27625639ae26c480fa98'
  is: empty
  says: the second Safe is not deployed yet
  for:
  - notes
- id: v2
  call: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  fn: getVersion(address)(uint256)
  args:
  - '0x10314b951ed3987a608e27625639ae26c480fa98'
  is: '2'
  says: the counterfactual Safe's auth config is at version 2
  for:
  - notes
- id: team
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 15
  has: '@author Brava Finance'
  says: the verified source names Brava Finance as its author
  for:
  - project
- id: domain
  call: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  fn: domainName()(string)
  is: Brava
  says: the registry's signing domain is Brava
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f75ba58-r, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the study''s replays show both recorded applyAuthBundle transactions revert under
    EIP-8151 alone with EOA signers (tight relayer gas limits); the card must not say it breaks only on migration,
    and a LOW finding for the relayer''s gas limit is missing; action: a not-yet-deployed Safe has no owner list;
    the card should say to deploy the Safe first (deploySafe is permissionless) and then add another owner key (the
    card was edited after this answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Brava AuthRegistry: config changes need one Safe owner''s ECDSA signature, no ERC-1271; owners add
    or swap keys on the Safe; INFORMATIONAL PQ-17, candidate. Refuter objected that the justification hid the activation-time
    gas failure and that an undeployed Safe has no owner list; reader reworded the justification, scoped the action
    to a deployed Safe and added a question pointing to the gas card. Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: applyAuthBundle accepts one ECDSA signature of a Safe owner (124, 144-154), no ERC-1271; Safe 1.4.1 has swapOwner and addOwnerWithThreshold; owners have no code"
  claims: "41579bcb5154193489dc8d3649fcb982b926242df8177ac5cde3e806af75808a"
related: []
---

## What happens

This registry sets which managers and co-signers may act for each Brava Safe, and changes that list only on an ECDSA signature of one of the Safe's owners. An owner whose account takes real code can no longer sign changes; an EIP-7702 delegation keeps working.

## Evidence

- [applyAuthBundle](https://etherscan.io/address/0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116#code) recovers one ECDSA signature and requires the signer to be an owner of the Safe.

## Reviewer notes

### Mechanism

applyAuthBundle (AuthRegistry.sol, lines 111-136) hashes an EIP-712 AuthBundle, recovers one 65-byte signature with ECDSA.recover (line 124) and calls _assertSignerIsOwner (lines 144-154): for a deployed Safe the recovered address must pass the Safe's isOwner; for a Safe not yet deployed, SafeDeployment.predictSafeAddress(signer) must equal the Safe. It then replaces the Safe's managers, co-signers, threshold and restrictions (_apply). The contract's comment (line 18) and its code have no other write path, and no ERC-1271 call. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so that owner can no longer change the config. The Safe's owner list is the stored key set: a Safe 1.4.1 replaces owners with swapOwner or addOwnerWithThreshold, and an owner can approve that Safe transaction on chain (approveHash) without an ECDSA signature. In use at the block: Safe 0x7087...9696 has one owner (0x1561...424a, no code) and auth version 1; a counterfactual Safe 0x1031...fa98 (no code) is at version 2 through the prediction path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: _assertSignerIsOwner (lines 144-154) only compares the recovered address.
- Ruled out: a direct path without a signature: applyAuthBundle is the only function that writes the config (line 18; every other external function is a view).
- Ruled out: a rated issue that breaks by itself: both replays fail under EIP-8151 alone at their sender's gas limit (tx 0x4e1a...7754 used 173,491 of 173,675; tx 0xff52...611e used 106,914 of 107,016), signers with no code; that is a separate sender-gas-limits issue for the relayer that sets the limit, not folded into this notice.
- Ruled out: the other two addresses running this code are not part of this card.

### Questions

- Both study replays of applyAuthBundle also fail under EIP-8151 with signers that have no code, at the relayer's tight gas limits; that is this address's sender-gas-limits card. The second replay's failure is not explained by its gas numbers alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
