---
id: inhabitantsstories-501ed8cd-rotate-signer-before-migrating
format: 2
title: 'InhabitantsStories: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both story windows closed at time 1. If an admin reopens one, a signer with real code breaks mint; replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501ed8cddc84242139515172d483435a21723c66'
  name: InhabitantsStories
  code: verified
  code_url: https://etherscan.io/address/0x501ed8cddc84242139515172d483435a21723c66#code
  copies: 2
  family: 32c1f287d96e4cb006a6fccf95f5bb9c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x501ed8cddc84242139515172d483435a21723c66'
  file: contracts/InhabitantsStories.sol
  line: 76
  has: if (hash.toEthSignedMessageHash().recover(_signature) != signer) {
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x501ed8cddc84242139515172d483435a21723c66'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x501ed8cddc84242139515172d483435a21723c66'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x501ed8cddc84242139515172d483435a21723c66'
  file: contracts/InhabitantsStories.sol
  line: 148
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window-condition
  source: '0x501ed8cddc84242139515172d483435a21723c66'
  file: contracts/InhabitantsStories.sol
  line: 69
  has: 'if (block.timestamp < story.windowOpens || block.timestamp > story.windowCloses || story.mintingFinalized) {'
  says: mint reverts outside its story's window, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: story-count
  call: '0x501ed8cddc84242139515172d483435a21723c66'
  fn: storyCounter()(uint256)
  is: '2'
  says: Two stories exist at the block
  for:
  - what
  - evidence-3
  - notes
- id: story-0-window
  storage: '0x501ed8cddc84242139515172d483435a21723c66'
  slot: '0x5eff886ea0ce6ca488a3d6e336d6c0f75f46d19b42c06ce5ee98e42c96d256c7'
  is: '0x0000000000000000000000000000000100000000000000000000000000000000'
  says: Story 0's window opens at 0 and closes at timestamp 1
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: story-1-window
  storage: '0x501ed8cddc84242139515172d483435a21723c66'
  slot: '0xad67d757c34507f157cacfa2e3153e9f260a2244f30428821be7be64587ac55f'
  is: '0x0000000000000000000000000000000100000000000000000000000000000000'
  says: Story 1's window opens at 0 and closes at timestamp 1
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x501ed8cddc84242139515172d483435a21723c66'
  file: contracts/InhabitantsStories.sol
  line: 114
  has: 'function editWindow(uint256 _tokenId, uint128 _windowOpens, uint128 _windowCloses) external onlyRole(ADMIN_ROLE)'
  says: An ADMIN_ROLE holder can set a story's window again
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin-role
  call: '0x501ed8cddc84242139515172d483435a21723c66'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00'
  is: 'true'
  says: This account holds ADMIN_ROLE
  for:
  - what
  - evidence-3
  - notes
- id: admin-code
  code: '0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00'
  is: empty
  says: The ADMIN_ROLE holder has no code
  for:
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00'
  min: 1000
  says: The ADMIN_ROLE holder has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both windows closed at 1 (line 69); mintingFinalized is 0 for both stories at the block, so editWindow by ADMIN_ROLE reopens; setSigner replaces"
  claims: "b8e04ab505d8599160adfac2747732112472abc1fa7a72f384ae299338a15285"
related: []
---

## What happens

InhabitantsStories' mint is dormant: both stories' windows closed at time 1. An admin can set a new window; then mint needs the stored signer's ECDSA signature, and fails if that signer takes real code. EIP-7702 delegations still work. setSigner replaces the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x501ed8cddc84242139515172d483435a21723c66#code) reverts outside the story's window, then checks an ECDSA signature against the stored signer.
- [editWindow and setSigner](https://etherscan.io/address/0x501ed8cddc84242139515172d483435a21723c66#code) reset a window and replace the signer; only an ADMIN_ROLE holder can call them.
- Both stories' windows closed at time 1; [0xfd64…0d00](https://etherscan.io/address/0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00), an account without code, holds ADMIN_ROLE.

## Reviewer notes

### Mechanism

mint (contracts/InhabitantsStories.sol, line 62) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/InhabitantsStories.sol, line 148) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: both stories' windows (storyCounter 2) close at timestamp 1 and mint checks the window first (line 69). The ADMIN_ROLE holder, an account without code that has sent transactions, can reopen one with editWindow (line 114) or add a story; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the story windows closed at time 1 and the admin's editWindow that reopens them; migration notice and rating stand.
