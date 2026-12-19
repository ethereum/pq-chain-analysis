---
id: traitmanager-4a1810ec-rotate-signer-before-migrating
format: 2
title: 'TraitManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  name: TraitManager
  code: verified
  code_url: https://etherscan.io/address/0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98b79edfff63baa82db85df61688ada2666ca0c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 154
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  file: src/TraitManager.sol
  line: 647
  has: address recovered = ECDSA.recover(digest, signature);
  says: equipTraitWithAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  file: src/TraitManager.sol
  line: 648
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  file: src/TraitManager.sol
  line: 241
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  fn: signer()(address)
  is: '0x6c6735f90b665a23efbfedb722c3d84905a027b7'
  says: The signer it keeps in storage is 0x6c6735f90b665a23efbfedb722c3d84905a027b7 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6c6735f90b665a23efbfedb722c3d84905a027b7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eligible-condition
  source: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  file: src/TraitManager.sol
  line: 637
  has: if (!_attestationEligible[categoryId][variantId]) revert RequirementDoesNotExist();
  says: equipTraitWithAttestation reverts unless the variant has been enabled for attestations
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: eligible-setter
  source: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  file: src/TraitManager.sol
  lines:
  - 1129
  - 1134
  has: function addAttestationRequirement(uint256 categoryId, uint256 variantId) external onlyOwner { if (variantId >= traitStorage.variantCount(categoryId) || variantId > MAX_VARIANT_ID) { revert VariantDoesNotExist(); } _attestationEligible[categoryId][variantId] = true; emit AttestationRequirementAdded(categoryId, variantId);
  says: the owner alone enables a variant, and each enabling emits AttestationRequirementAdded
  for:
  - what
  - action
  - evidence-2
  - notes
- id: eligible-none
  logs: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  topic: '0x4053952534a4131a4b7bbf753ccd754d7f678083745c5a38bc9da66c2b1bef73'
  from: 26035705
  count: 0
  says: no AttestationRequirementAdded event from its deployment block to the block, so no variant is enabled
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: eligible-sample
  call: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  fn: isAttestationEligible(uint256,uint256)(bool)
  args: [0, 0]
  is: false
  says: the first variant of the first category is not enabled at the block
  for:
  - evidence-3
  - notes
- id: variants-exist
  call: '0xab2311847dfa5e14ecedc589d4196de912ce543f'
  fn: variantCount(uint256)(uint256)
  args: [0]
  is: 11
  says: the trait storage holds 11 variants in category 0, so the owner's call to enable one would not revert
  for:
  - what
  - notes
- id: owner
  call: '0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9'
  fn: owner()(address)
  is: '0x98b79edfff63baa82db85df61688ada2666ca0c6'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x98b79edfff63baa82db85df61688ada2666ca0c6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x98b79edfff63baa82db85df61688ada2666ca0c6'
  min: 1
  says: the owner's account has sent transactions, so it can enable a variant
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
  note: "tools/verify_card.py, another model, from --prepare: equipTraitWithAttestation gates on _attestationEligible (line 637), set only by owner-only addAttestationRequirement (1133); ECDSA vs stored signer (647-648); setSigner (241); 0 enable logs"
  claims: "c0085860a60f360aa1011f92cbbe25b647f62305fd513ff0bdafb293df3486ea"
related: []
---

## What happens

TraitManager checks the stored signer's ECDSA signature in equipTraitWithAttestation, but that path is shut at the block: no trait variant is enabled for attestations. The owner can enable one; then a signer that takes real code breaks it. The signer can be replaced first.

## Evidence

- [equipTraitWithAttestation](https://etherscan.io/address/0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9#code) runs only for a variant enabled for attestations, then recovers the signature with ECDSA and accepts only the stored signer.
- [addAttestationRequirement and setSigner](https://etherscan.io/address/0x4a1810ec2c8f47d62ff290c9d4f46130b8353de9#code) enable a variant and replace the signer; only the owner can call them.
- No variant has been enabled up to the block; the owner is [0x98b7…a0c6](https://etherscan.io/address/0x98b79edfff63baa82db85df61688ada2666ca0c6), an account without code.

## Reviewer notes

### Mechanism

equipTraitWithAttestation (src/TraitManager.sol, line 627) recovers a signer on line 647 and tests it on line 648 against the signer it keeps in storage (signer() returns 0x6c6735f90b665a23efbfedb722c3d84905a027b7). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/TraitManager.sol, line 241) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: equipTraitWithAttestation requires _attestationEligible[categoryId][variantId] (line 637), a private flag set to true only by addAttestationRequirement (line 1129), which emits AttestationRequirementAdded; no such event exists from deployment (block 26,035,705) to the block, and isAttestationEligible(0, 0) is false. The owner, an account without code that has sent transactions, can enable a variant (the trait storage has 11 in category 0); the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; 154 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that no variant is enabled for attestations and the owner's way to enable one; migration notice and rating stand.
