---
id: workflowregistry-f8344cfd-rotate-signer-before-migrating
format: 2
title: 'WorkflowRegistry: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8344cfd5c43616a4366c34e3eee75af79a74482'
  name: WorkflowRegistry
  code: verified
  code_url: https://etherscan.io/address/0xf8344cfd5c43616a4366c34e3eee75af79a74482#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57b40e0005ee9f500c9f261b6e40c33ff1d26fb1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use updateAllowedSigners so that another key can sign in its
  place.
evidence_level: source
checks:
- id: recover
  source: '0xf8344cfd5c43616a4366c34e3eee75af79a74482'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 641
  has: address signer = _recoverSigner(uint8(LinkingRequestType.LINK_OWNER), owner, validityTimestamp, proof, signatu
  says: canLinkOwner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf8344cfd5c43616a4366c34e3eee75af79a74482'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf8344cfd5c43616a4366c34e3eee75af79a74482'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf8344cfd5c43616a4366c34e3eee75af79a74482'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 642
  has: if (!s_allowedSigners.contains(signer)) {
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf8344cfd5c43616a4366c34e3eee75af79a74482'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 569
  has: function updateAllowedSigners
  says: updateAllowedSigners changes who may sign
  for:
  - action
  - evidence-2
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: canLinkOwner checks ECDSA.tryRecover against s_allowedSigners (lines 641-642), no 1271 selector; onlyOwner updateAllowedSigners (569) replaces signers, owner is a live EOA"
  claims: "38391b83e9852e0f410bea043c9dfac2e3b920007b8193b6a23c6dcf774b5694"
related: []
---

## What happens

WorkflowRegistry checks an ECDSA signature in canLinkOwner and accepts only an address in the signer set it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateAllowedSigners changes who may sign.

## Evidence

- [canLinkOwner](https://etherscan.io/address/0xf8344cfd5c43616a4366c34e3eee75af79a74482#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [updateAllowedSigners](https://etherscan.io/address/0xf8344cfd5c43616a4366c34e3eee75af79a74482#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

canLinkOwner (src/v0.8/workflow/v2/WorkflowRegistry.sol, line 626) recovers a signer on line 641 and tests it on line 642 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. updateAllowedSigners (src/v0.8/workflow/v2/WorkflowRegistry.sol, line 569) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
