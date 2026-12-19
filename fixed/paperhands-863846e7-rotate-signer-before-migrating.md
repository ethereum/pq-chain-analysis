---
id: paperhands-863846e7-rotate-signer-before-migrating
format: 2
title: 'PaperHands: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x863846e7ed0d21824104b425672af7b9c6097f8f'
  name: PaperHands
  code: verified
  code_url: https://etherscan.io/address/0xd0a6c78c636eaed1aea457410d22947a2b1f6055#code
  proxy_of: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  copies: 2
  family: d05d8b0379dfa2ff05ecf4dbc2f49811
  upgradeable: 'yes'
  admin: '0x64a71ff4dbe54e2abd59731994d9955dea1df9cf'
value:
  usd: 1299
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  file: contracts/PaperHands.sol
  line: 174
  has: return signer == ECDSAUpgradeable.recover(hash, signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  file: contracts/PaperHands.sol
  line: 228
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd6b1d657a9ea9a360f617737ef3fa3b9564851d7'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  file: 'PaperHands.sol'
  line: 50
  has: 'require(presaleActive, "NOT_ACTIVE");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x863846e7ed0d21824104b425672af7b9c6097f8f'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd0a6c78c636eaed1aea457410d22947a2b1f6055'
  file: 'PaperHands.sol'
  lines: [180, 181]
  has: 'function togglePresale(bool presale, bool phPlus) external onlyOwner { presaleActive = presale;'
  says: 'the owner can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x863846e7ed0d21824104b425672af7b9c6097f8f'
  fn: 'owner()(address)'
  is: '0x3cf5ff236aeb83f959313cbd0050af41174c4f5d'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleActive() read; PaperHands.sol:50); the owner can reopen it with togglePresale (line 180); recovery against the signer, no 1271 selector."
  claims: "a305809d351c7e60cc2549ce0310452a077feaade86a183ded787aff6cc70e0c"
related: []
---

## What happens

PaperHands's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchSigner](https://etherscan.io/address/0xd0a6c78c636eaed1aea457410d22947a2b1f6055#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and togglePresale](https://etherscan.io/address/0x863846e7ed0d21824104b425672af7b9c6097f8f#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xd6b1…51d7](https://etherscan.io/address/0xd6b1d657a9ea9a360f617737ef3fa3b9564851d7), an account without code.

## Reviewer notes

### Mechanism

matchSigner (contracts/PaperHands.sol, line 169) recovers a signer on line 174 and tests it on line 174 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PaperHands.sol, line 228) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false, so presaleMint reverts at line 50. The owner, an account without code that has sent transactions, can turn it on with togglePresale (line 180); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
