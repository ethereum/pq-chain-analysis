---
id: linkdropmastercopy-020bceb6-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign links stop paying if their signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key moves to real code; the campaign master can add another signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xf15d2936a639e4237969795cfa9f4358dc90d6e7#code
  proxy_of: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  copies: 7
  family: 2d1b25d0cbb7c8b7627662f43c4fedb1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addSigner and reissue open links before any signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  file: LinkdropMastercopy.sol
  lines:
  - 842
  - 843
  has: return isLinkdropSigner[signer];
  says: the link signature is recovered with ECDSA and accepted if the signer is in the stored set
  for:
  - evidence-1
  - justification
  - what
- id: claim-req
  source: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  file: LinkdropMastercopy.sol
  lines:
  - 906
  - 918
  has: INVALID_LINKDROP_SIGNER_SIGNATURE
  says: checkClaimParams, which claim requires, rejects a link not signed by a stored signer
  for:
  - evidence-1
  - what
- id: init-signer
  source: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  file: LinkdropMastercopy.sol
  line: 593
  has: isLinkdropSigner[linkdropMaster] = true;
  says: initialize makes the master a signer
  for:
  - what
- id: is-signer
  call: '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  is: true
  says: the master is a signer at the block
  for:
  - what
- id: master
  call: '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  fn: linkdropMaster()(address)
  is: '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  says: the campaign master
  for:
  - what
- id: master-code
  code: '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  is: empty
  says: the master is an account without code
  for:
  - justification
  - what
- id: add-src
  source: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  file: LinkdropMastercopy.sol
  lines:
  - 703
  - 705
  has: isLinkdropSigner[_linkdropSigner] = true;
  says: addSigner, open to the master or the factory, adds a signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-call
  call: '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  fn: addSigner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  is: true
  says: the master can add a signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel-src
  source: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  file: LinkdropMastercopy.sol
  lines:
  - 661
  - 663
  has: _canceled[_linkId] = true;
  says: the master can cancel an unclaimed link
  for:
  - evidence-2
- id: pull-src
  source: '0xf15d2936a639e4237969795cfa9f4358dc90d6e7'
  file: LinkdropMastercopy.sol
  lines:
  - 1002
  - 1008
  has: linkdropMaster,
  says: with claim pattern 0, tokens move by transferFrom from the master
  for:
  - what
  - whose
- id: pattern
  call: '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  fn: claimPattern()(uint256)
  is: 0
  says: the campaign uses the transfer pattern
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  is: 0
  says: the campaign holds no ETH
  for:
  - what
  - whose
- id: paused
  call: '0x020bceb6928cd8d986c7fe99d0ba99d09abfecbc'
  fn: paused()(bool)
  is: false
  says: the campaign is not paused
  for:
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
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Linkdrop campaign (clone of LinkdropMastercopy): claim links pay only when a key in the stored
    signer set signed them with ECDSA; the campaign master (no code) is a signer and can add others with addSigner
    and cancel unclaimed links without migrating. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed; whose = operator.
    Refuter''s wording point fixed (the master is one signer in the set, which can''t be listed).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyLinkdropSignerSignature (LinkdropMastercopy.sol:842-843) accepts only ECDSA.recover in isLinkdropSigner; master is a codeless signer and addSigner (703-705) succeeds from it"
  claims: "2f3064a3233abc07cb8ff87a51e2dae04f5e19c18da1d5bf0f7a75d65a7c7021"
related: []
---

## What happens

This Linkdrop campaign pays a claim link only if a key in its stored signer set signed it. One such key is the master, an account without code whose tokens links pay. A key whose account takes real code stops counting; replace each first. An EIP-7702 delegation still works. Holds no ETH; not paused.

## Evidence

- [verifyLinkdropSignerSignature](https://etherscan.io/address/0xf15d2936a639e4237969795cfa9f4358dc90d6e7#code) recovers the link signature with ECDSA and accepts it if the signer is in the stored set.
- [addSigner](https://etherscan.io/address/0xf15d2936a639e4237969795cfa9f4358dc90d6e7#code) lets the master or the factory add a signer key; the master can also cancel unclaimed links.

## Reviewer notes

### Mechanism

EIP-1167 clone of LinkdropMastercopy 0xf15d2936. claim (ERC20, and the ERC721/ERC1155 siblings) requires checkClaimParams, which requires verifyLinkdropSignerSignature: ECDSA.recover of the prefixed hash of the link parameters, then isLinkdropSigner[signer]. initialize set the master 0x1fa0fb3a as a signer. addSigner (master or factory 0x50dadaf6) and removeSigner (master) change the set by msg.sender, so a master with real code can still add an EOA signer, but links it already signed stop verifying. cancel (master) voids unclaimed links without a signature, so the signer can already take back links; this is a notice, not a rated finding. claimPattern is 0: tokens move by transferFrom from the master's balance under its allowance; ETH comes from the clone's balance, which is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verifyLinkdropSignerSignature compares only the stored flag of the recovered address.
- Ruled out: a closed path: paused() is false and the master, an account without code, can still call addSigner (simulated, returns true).
- Ruled out: a rated signature-rechecked finding: the master can cancel any unclaimed link without migrating (cancel simulated, returns true).
- Ruled out: the receiver signature: it must recover to the link id, an ephemeral link key, not a party that migrates.
- Ruled out: withdraw and destroy send ETH to the master with transfer or selfdestruct; the clone holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
