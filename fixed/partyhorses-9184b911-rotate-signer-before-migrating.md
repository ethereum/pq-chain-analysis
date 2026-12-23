---
id: partyhorses-9184b911-rotate-signer-before-migrating
format: 2
title: 'PartyHorses: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MakersMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  name: PartyHorses
  code: verified
  code_url: https://etherscan.io/address/0x9184b91159c8912eb57f73b737cddd24ba521581#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0537c1e5f6d97ecccf6ffe3204fc2d9d56293fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  file: contracts/PartyHorses.sol
  line: 144
  has: hash.toEthSignedMessageHash().recover(signature) == signingAddress;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  file: contracts/PartyHorses.sol
  line: 134
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  fn: signingAddress()(address)
  is: '0xcd361e59de72572f2918882c82904756150bdb15'
  says: The signer it keeps in storage is 0xcd361e59de72572f2918882c82904756150bdb15 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcd361e59de72572f2918882c82904756150bdb15'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  file: 'PartyHorses.sol'
  line: 72
  has: 'require(privateSaleActive, "Private sale not currently active");'
  says: 'makersMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  fn: 'privateSaleActive()(bool)'
  is: false
  says: 'privateSaleActive at the block: makersMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  file: 'PartyHorses.sol'
  lines: [44, 45]
  has: 'function togglePrivateSaleActive() external onlyOwner { privateSaleActive = !privateSaleActive;'
  says: 'the owner can turn it on with togglePrivateSaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9184b91159c8912eb57f73b737cddd24ba521581'
  fn: 'owner()(address)'
  is: '0xf0537c1e5f6d97ecccf6ffe3204fc2d9d56293fd'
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
  note: "tools/verify_card.py, another model, from --prepare: makersMint is shut at the block (privateSaleActive() read; PartyHorses.sol:72); the owner can reopen it with togglePrivateSaleActive (line 44); recovery against the signer, no 1271 selector."
  claims: "9917f022cf1e0f166c5265be77f075f8663f0d8337e9b06f671f89ffcba11483"
related: []
---

## What happens

PartyHorses's makersMint checks the stored signer's ECDSA signature, and at the block makersMint is shut: privateSaleActive is off. The owner can turn it on; then a signer that takes real code breaks makersMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x9184b91159c8912eb57f73b737cddd24ba521581#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningAddress and togglePrivateSaleActive](https://etherscan.io/address/0x9184b91159c8912eb57f73b737cddd24ba521581#code) change the signer and reopen makersMint, which is shut at the block.
- The signer at the block is [0xcd36…db15](https://etherscan.io/address/0xcd361e59de72572f2918882c82904756150bdb15), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/PartyHorses.sol, line 138) recovers a signer on line 144 and tests it on line 144 against the signer it keeps in storage (signingAddress() returns 0xcd361e59de72572f2918882c82904756150bdb15). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/PartyHorses.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateSaleActive() is false at the block, so makersMint reverts (line 72). The owner, an account without code that has sent transactions, can turn it on with togglePrivateSaleActive (line 44); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
