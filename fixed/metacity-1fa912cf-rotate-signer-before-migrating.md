---
id: metacity-1fa912cf-rotate-signer-before-migrating
format: 2
title: 'Metacity: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed rounds are closed. If the owner reopens one, a signer with real code breaks round mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  name: Metacity
  code: verified
  code_url: https://etherscan.io/address/0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0f4ba5c29ce6775cdaa56de08e9dbc446164268f'
value:
  usd: 6749
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use removeSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  file: contracts/Metacity.sol
  line: 192
  has: return signers[keccak256(abi.encodePacked(account)).toEthSignedMessageHash().recover(sig)];
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  file: contracts/Metacity.sol
  line: 233
  has: function removeSigner
  says: removeSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0f4ba5c29ce6775cdaa56de08e9dbc446164268f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  file: '/contracts/Metacity.sol'
  line: 79
  has: 'require(firstRoundOpen, "Round is closed");'
  says: 'mintGen0, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  fn: 'firstRoundOpen()(bool)'
  is: false
  says: 'At the block firstRoundOpen() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  file: '/contracts/Metacity.sol'
  lines:
  - 253
  - 254
  has: 'function setFirstRoundOpen(bool _isOpen) external onlyOwner {'
  says: 'The owner can reopen one with setFirstRoundOpen'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  fn: 'owner()(address)'
  is: '0x0f4ba5c29ce6775cdaa56de08e9dbc446164268f'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: second-state
  call: '0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6'
  fn: 'secondRoundOpen()(bool)'
  is: false
  says: 'mintGen1, the other signed entry, needs the second round, which is closed too'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(firstRoundOpen, \"Round is closed\");') that fails at the block ( fn: 'firstRoundOpen()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setFirstRoundOpen(bool _isOpen) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f91e6abd0fac1f3a06bbc555e6dfb79e069a1f7b5efe52b5ae5884a9472c7a1a"
related: []
---

## What happens

Metacity checks the signer's ECDSA signature for round mints, but both signed rounds are closed. The owner can reopen one; then a signer that takes real code breaks round mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [removeSigner and setFirstRoundOpen](https://etherscan.io/address/0x1fa912cfdc9ad3773550aeaa72727c66a60e01b6#code) change who may sign and reopen a round, which are closed; only the owner can call them.
- The address recovered in its latest signature check on record is [0x0f4b…268f](https://etherscan.io/address/0x0f4ba5c29ce6775cdaa56de08e9dbc446164268f), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/Metacity.sol, line 191) recovers a signer on line 192 and tests it on line 192 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. removeSigner (contracts/Metacity.sol, line 233) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: firstRoundOpen() is false, so mintGen0, the signed entry, reverts at line 79. The owner, an account without code that has sent transactions, can reopen one with setFirstRoundOpen (line 253); the path is not closed for good. mintGen1, the other signed entry, needs secondRoundOpen (line 93), which is false; setSecondRoundOpen (line 257) opens it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
