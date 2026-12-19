---
id: pudgyapes-0f9aba9f-rotate-signer-before-migrating
format: 2
title: 'PudgyApes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  name: PudgyApes
  code: verified
  code_url: https://etherscan.io/address/0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa63163753a6f89ffa1243fe406401d5d0aadd54e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  file: contracts/PudgyApes.sol
  line: 83
  has: return messageHash.recover(_signature) == _signer;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  file: contracts/PudgyApes.sol
  line: 124
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa16ace2a540430e29c2878a55e139df7e643bd3e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  file: 'PudgyApes.sol'
  line: 96
  has: 'require(presale, "PudgyApes: Presale is currently paused!");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  fn: 'presale()(bool)'
  is: false
  says: 'presale at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  file: 'PudgyApes.sol'
  lines: [120, 121]
  has: 'function setPresale(bool _state) external onlyOwner { presale = _state;'
  says: 'the owner can turn it on with setPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225'
  fn: 'owner()(address)'
  is: '0xa63163753a6f89ffa1243fe406401d5d0aadd54e'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presale() read; PudgyApes.sol:96); the owner can reopen it with setPresale (line 120); recovery against the signer, no 1271 selector."
  claims: "96a946b61b1581ffaeb75067a278b3675229b09279793b75aab4de376b8a6394"
related: []
---

## What happens

PudgyApes's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: presale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresale](https://etherscan.io/address/0x0f9aba9fa6abd858a94f9eefe0f9d51ca2c11225#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xa16a…bd3e](https://etherscan.io/address/0xa16ace2a540430e29c2878a55e139df7e643bd3e), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/PudgyApes.sol, line 80) recovers a signer on line 83 and tests it on line 83 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PudgyApes.sol, line 124) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presale() is false at the block, so presaleMint reverts (line 96). The owner, an account without code that has sent transactions, can turn it on with setPresale (line 120); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
