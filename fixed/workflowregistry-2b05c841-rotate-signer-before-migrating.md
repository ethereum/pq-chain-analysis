---
id: workflowregistry-2b05c841-rotate-signer-before-migrating
format: 2
title: 'WorkflowRegistry: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Linking is shut at the block (no allowed signer). The owner can add one; then a signer with real code breaks links.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  name: WorkflowRegistry
  code: verified
  code_url: https://etherscan.io/address/0x2b05c841811bcd8204ea44da33649bf79c4fd163#code
  copies: 3
  family: ebc88f775955ba5b08ad52c424820197
  upgradeable: 'no'
  admin: '0x1d653a91f0663eb79e11f3832b8750f8c9959b1a'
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
  source: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 646
  has: address signer = _recoverSigner(uint8(LinkingRequestType.LINK_OWNER), owner, validityTimestamp, proof, signatu
  says: canLinkOwner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 647
  has: if (!s_allowedSigners.contains(signer)) {
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 574
  has: function updateAllowedSigners
  says: updateAllowedSigners changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signers-now
  call: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  fn: totalAllowedSigners()(uint256)
  is: 0
  says: the set of allowed signers is empty at the block, so no recovered address passes
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: signers-count
  source: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  lines:
  - 614
  - 615
  has: function totalAllowedSigners() external view returns (uint256) { return s_allowedSigners.length();
  says: totalAllowedSigners is the size of the set the signature is tested against
  for:
  - what
  - evidence-3
  - notes
- id: unlink-match
  source: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 725
  has: if (!s_allowedSigners.contains(signer)) {
  says: unlinkOwner tests the recovered address against the same set
  for:
  - what
  - evidence-1
  - notes
- id: signers-setter
  source: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  lines:
  - 579
  - 580
  has: if (allowed) { s_allowedSigners.add(signers[i]);
  says: updateAllowedSigners, which only the owner can call, adds signers to the set
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x2b05c841811bcd8204ea44da33649bf79c4fd163'
  fn: owner()(address)
  is: '0x1d653a91f0663eb79e11f3832b8750f8c9959b1a'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x1d653a91f0663eb79e11f3832b8750f8c9959b1a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x1d653a91f0663eb79e11f3832b8750f8c9959b1a'
  min: 1
  says: the owner's account has sent transactions, so it can add a signer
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
  note: "tools/verify_card.py, another model, from --prepare: canLinkOwner/unlinkOwner use ECDSA.tryRecover (line 796) and require s_allowedSigners (647, 725); no 1271 selector; set empty (0) but owner (EOA, nonce 423) can add via updateAllowedSigners"
  claims: "6c78a774160a2a46c6f7b965369c93ecb069045beaa12fd93a10defc294cde94"
related: []
---

## What happens

WorkflowRegistry checks an ECDSA signature to link or unlink a workflow owner and accepts only an address in its signer set, but the set is empty at the block. The owner can add signers with updateAllowedSigners; then a signer that takes real code breaks links. EIP-7702 delegations still work.

## Evidence

- [canLinkOwner](https://etherscan.io/address/0x2b05c841811bcd8204ea44da33649bf79c4fd163#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; unlinkOwner does the same.
- [updateAllowedSigners](https://etherscan.io/address/0x2b05c841811bcd8204ea44da33649bf79c4fd163#code) adds or removes signers; only the owner can call it.
- The signer set is empty at the block; the owner is [0x1d65…b1a](https://etherscan.io/address/0x1d653a91f0663eb79e11f3832b8750f8c9959b1a), an account without code.

## Reviewer notes

### Mechanism

canLinkOwner (src/v0.8/workflow/v2/WorkflowRegistry.sol, line 631) recovers a signer on line 646 and tests it on line 647 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. updateAllowedSigners (src/v0.8/workflow/v2/WorkflowRegistry.sol, line 574) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: canLinkOwner (line 647) and unlinkOwner (line 725) require the recovered address to be in s_allowedSigners, and totalAllowedSigners() is 0 at the block, so every signed call reverts. The owner, an account without code that has sent transactions, can add signers with updateAllowedSigners (line 574, add on line 580); the path is not closed for good. No signature recovery by this address is on record; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the empty signer set and the owner's way to add signers; migration notice and rating stand.
