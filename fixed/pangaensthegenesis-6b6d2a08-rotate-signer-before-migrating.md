---
id: pangaensthegenesis-6b6d2a08-rotate-signer-before-migrating
format: 2
title: 'PangaensTheGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPresale is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  name: PangaensTheGenesis
  code: verified
  code_url: https://etherscan.io/address/0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x631aa1cd3e17fd1df5f6e5f412e24f48235c60c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 67
impact: liveness
action: Replace the signer with setPresaleSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  file: contracts/6_PangaensTheGenesis.sol
  line: 1614
  has: return _hashMessage.recover(_signature) == presaleSigner;
  says: _verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  file: contracts/6_PangaensTheGenesis.sol
  line: 1748
  has: function setPresaleSigner
  says: setPresaleSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x72cfd809082518e0db8d40b8ff5452726e02ccea'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  file: '6_PangaensTheGenesis.sol'
  line: 1590
  has: 'require(isPresaleActive, "Presale not active");'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: mintPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  file: '6_PangaensTheGenesis.sol'
  lines: [1692, 1693]
  has: 'function togglePresaleState() external onlyOwner { isPresaleActive = !isPresaleActive;'
  says: 'the owner can turn it on with togglePresaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5'
  fn: 'owner()(address)'
  is: '0x631aa1cd3e17fd1df5f6e5f412e24f48235c60c8'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (isPresaleActive() read; 6_PangaensTheGenesis.sol:1590); the owner can reopen it with togglePresaleState (line 1692); recovery against the signer, no 1271 selector."
  claims: "b3cfdfcb6637cc14b467f9110a5d9339c614e2034ac131b9e17b354e0369eacf"
related: []
---

## What happens

PangaensTheGenesis's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: isPresaleActive is off. The owner can turn it on; then a signer that takes real code breaks mintPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySigner](https://etherscan.io/address/0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPresaleSigner and togglePresaleState](https://etherscan.io/address/0x6b6d2a08c61ce400cad6ebd711a0fe65519412c5#code) change the signer and reopen mintPresale, which is shut at the block.
- The address recovered in its latest signature check on record is [0x72cf…ccea](https://etherscan.io/address/0x72cfd809082518e0db8d40b8ff5452726e02ccea), an account without code.

## Reviewer notes

### Mechanism

_verifySigner (contracts/6_PangaensTheGenesis.sol, line 1613) recovers a signer on line 1614 and tests it on line 1614 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setPresaleSigner (contracts/6_PangaensTheGenesis.sol, line 1748) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false at the block, so mintPresale reverts (line 1590). The owner, an account without code that has sent transactions, can turn it on with togglePresaleState (line 1692); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
