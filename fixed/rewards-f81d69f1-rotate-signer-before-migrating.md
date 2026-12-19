---
id: rewards-f81d69f1-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the Rewards signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A reward claim needs the stored rewards signer's ECDSA signature; the access controller's owner can
  replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf81d69f11e5103ce199ff745295a1e3d7a4cef69'
  name: Rewards
  code: verified
  code_url: https://etherscan.io/address/0xf81d69f11e5103ce199ff745295a1e3d7a4cef69#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the rewards signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf81d69f11e5103ce199ff745295a1e3d7a4cef69'
  file: src/rewarders/Rewards.sol
  line: 113
  has: address signatureSigner = genHash(recipient).recover(v, r, s);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xf81d69f11e5103ce199ff745295a1e3d7a4cef69'
  file: src/rewarders/Rewards.sol
  lines:
  - 112
  - 116
  has: if (signatureSigner != rewardsSigner) {
  says: the claim requires the recovery to equal the stored rewards signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf81d69f11e5103ce199ff745295a1e3d7a4cef69'
  file: src/rewarders/Rewards.sol
  lines:
  - 63
  - 71
  has: function setSigner(
  says: the owner replaces the rewards signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  source: '0xf81d69f11e5103ce199ff745295a1e3d7a4cef69'
  file: src/security/SecurityBase.sol
  lines:
  - 22
  - 25
  has: accessController.verifyOwner(msg.sender);
  says: onlyOwner asks the access controller's owner
  for:
  - action
  - justification
- id: signer-now
  call: '0xf81d69f11e5103ce199ff745295a1e3d7a4cef69'
  fn: rewardsSigner()(address)
  is: '0xbffb726b99eff43f565375b20d15af628c25ff1c'
  says: the rewards signer set at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f81d69f1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rewards verifies each claim with ECDSA against the stored rewards signer, which setSigner replaces
    under the access controller''s owner. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    The refuter agreed.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rewards._claim requires the ECDSA recovery to equal rewardsSigner (lines 113-115), and setSigner replaces it under the access controller's onlyOwner."
  claims: "f2815b98cc24eca8e46df6a742f68f668ab1eca58a5d52222c268e6fa5ad47d2"
related: []
---

## What happens

Rewards verifies each claim with ECDSA and requires the recovered address to equal the stored rewards signer. If that key takes real code the recovery returns nothing and every claim is refused until the access controller's owner sets a new signer.

## Evidence

- [Rewards.sol](https://etherscan.io/address/0xf81d69f11e5103ce199ff745295a1e3d7a4cef69#code) recovers each claim with ECDSA and requires it to equal the stored rewards signer.
- [setSigner](https://etherscan.io/address/0xf81d69f11e5103ce199ff745295a1e3d7a4cef69#code) lets the access controller's owner replace the key; at the block it is 0xBffB….

## Reviewer notes

### Mechanism

Rewards._claim recovers genHash(recipient) with ECDSA at line 113 and reverts unless it equals rewardsSigner (line 115). rewardsSigner is a public storage address (line 24) set in the constructor (line 41) and replaced by setSigner, whose onlyOwner comes from SecurityBase (lines 22-25) and asks accessController.verifyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on it.
- Ruled out: no way to rotate: setSigner (lines 63-71) is onlyOwner through the access controller, whose owner is a live key at the block.
- Ruled out: a closed path: the claim has no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
